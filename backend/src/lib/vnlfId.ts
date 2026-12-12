// Sign-in through VNLF ID (id.vietnamlinuxfamily.net), the one account for VNLF Social, this site and the
// App Center. This site is the confidential OIDC client `apps-site`; its API also accepts VNLF ID access
// tokens made for `caramos-app-center`.
import { createRemoteJWKSet, jwtVerify, type JWTVerifyGetKey } from 'jose'

export type VnlfClaims = { sub: string; email?: string; email_verified?: boolean; name?: string; legacy_id?: string }
export type Row = { id: string; email_verified: number; vnlf_sub: string | null }
export type Found = { bySub: Row | null; byLegacy: Row | null; byEmail: Row | null }
export type Refusal = 'apps_unconfirmed' | 'vnlf_unconfirmed' | 'conflict'
export type LinkPlan = { use: string } | { link: string } | { create: true } | { refuse: Refusal }

// Which apps row a VNLF ID account is. VNLF ID says which old apps id it came from (legacy_id, from the
// import); otherwise the same email links only when both sides proved it, so nobody gets a row someone
// else registered with their address.
export function planUserLink(claims: VnlfClaims, found: Found): LinkPlan {
  if (found.bySub) return { use: found.bySub.id }
  const free = (r: Row) => r.vnlf_sub === null || r.vnlf_sub === claims.sub
  if (claims.legacy_id && found.byLegacy) return free(found.byLegacy) ? { link: found.byLegacy.id } : { refuse: 'conflict' }
  if (found.byEmail) {
    if (!free(found.byEmail)) return { refuse: 'conflict' }
    // The apps row never proved its email: only we can join them (someone may have typed this address).
    if (found.byEmail.email_verified !== 1) return { refuse: 'apps_unconfirmed' }
    // The apps row did; the VNLF ID account must too before it gets that row.
    if (claims.email_verified !== true) return { refuse: 'vnlf_unconfirmed' }
    return { link: found.byEmail.id }
  }
  return { create: true }
}

// Checks a VNLF ID token (ES256 from its JWKS). Any problem, including VNLF ID being unreachable, is null.
export async function verifyVnlfToken(
  token: string,
  opts: { issuer: string; audience: string; typ?: 'at+jwt'; nonce?: string; jwks: JWTVerifyGetKey },
): Promise<VnlfClaims | null> {
  try {
    const { payload } = await jwtVerify(token, opts.jwks, {
      issuer: opts.issuer,
      audience: opts.audience,
      algorithms: ['ES256'],
      ...(opts.typ ? { typ: opts.typ } : {}),
    })
    if (opts.typ !== 'at+jwt' && opts.nonce !== undefined && payload.nonce !== opts.nonce) return null
    if (typeof payload.sub !== 'string' || !payload.sub) return null
    const str = (v: unknown) => (typeof v === 'string' ? v : undefined)
    return {
      sub: payload.sub,
      email: str(payload.email),
      email_verified: payload.email_verified === true,
      name: str(payload.name),
      ...(str(payload.legacy_id) ? { legacy_id: str(payload.legacy_id) } : {}),
    }
  } catch {
    return null
  }
}

const keySets = new Map<string, JWTVerifyGetKey>()

// One remote key set per issuer for the life of the isolate (jose caches the keys and refetches on an
// unknown kid, at most every 30 s).
export function jwksFor(issuer: string): JWTVerifyGetKey {
  let set = keySets.get(issuer)
  if (!set) {
    set = createRemoteJWKSet(new URL(`${issuer}/jwks.json`), { timeoutDuration: 5000 })
    keySets.set(issuer, set)
  }
  return set
}

const b64url = (bytes: Uint8Array) => btoa(String.fromCharCode(...bytes)).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '')

export function randomString(): string {
  return b64url(crypto.getRandomValues(new Uint8Array(32)))
}

export async function pkcePair(): Promise<{ verifier: string; challenge: string }> {
  const verifier = randomString()
  const challenge = b64url(new Uint8Array(await crypto.subtle.digest('SHA-256', new TextEncoder().encode(verifier))))
  return { verifier, challenge }
}

// What a sign-in link may ask VNLF ID for, besides signing in: its "create an account" screen, or one provider
// straight away. VNLF ID drops both for a browser that is already signed in there and answers at once.
export const SCREENS = ['register'] as const
export const PROVIDERS = ['google', 'discord'] as const
export type Hints = { screen?: (typeof SCREENS)[number]; provider?: (typeof PROVIDERS)[number] }

export function authorizeUrl(o: { issuer: string; clientId: string; apiUrl: string; state: string; nonce: string; challenge: string } & Hints): string {
  const params = new URLSearchParams({
    response_type: 'code',
    client_id: o.clientId,
    redirect_uri: callbackUrl(o.apiUrl),
    scope: 'openid email profile',
    state: o.state,
    nonce: o.nonce,
    code_challenge: o.challenge,
    code_challenge_method: 'S256',
    ui_locales: 'vi',
  })
  if (o.screen) params.set('screen', o.screen)
  if (o.provider) params.set('provider', o.provider)
  return `${o.issuer}/authorize?${params}`
}

// The hints from a sign-in link's query (?screen=, ?provider=): only the values VNLF ID knows pass.
export function hintsFrom(screen: string | undefined, provider: string | undefined): Hints {
  const hints: Hints = {}
  const s = SCREENS.find((known) => known === screen)
  if (s) hints.screen = s
  const p = PROVIDERS.find((known) => known === provider)
  if (p) hints.provider = p
  return hints
}

export function callbackUrl(apiUrl: string): string {
  return `${apiUrl}/api/auth/vnlf/callback`
}

// Where to go after sign-in: a path on this site only (same rule as the frontend's safeNext).
export function safeNext(next: string | undefined | null): string {
  if (!next || !next.startsWith('/') || next.startsWith('//') || next.startsWith('/\\') || /[\u0000-\u001f]/.test(next)) return '/'
  return next.slice(0, 1024)
}

// Which kind of bearer token this is, from its header only (the signature is checked afterwards):
// the site's own HS256 session token, or an ES256 token from VNLF ID.
export function tokenKind(token: string): 'apps' | 'vnlf' | null {
  const head = token.split('.')
  if (head.length !== 3) return null
  try {
    const { alg } = JSON.parse(atob(head[0].replace(/-/g, '+').replace(/_/g, '/'))) as { alg?: unknown }
    return alg === 'HS256' ? 'apps' : alg === 'ES256' ? 'vnlf' : null
  } catch {
    return null
  }
}
