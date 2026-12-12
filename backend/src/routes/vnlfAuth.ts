// Sign-in through VNLF ID (OIDC code flow with PKCE; this site is the confidential client apps-site).
// The website gets the site's own token back in the URL fragment of /login/done, which never reaches
// a server log.
import { Hono, type Context } from 'hono'
import { deleteCookie, getCookie, setCookie } from 'hono/cookie'
import { signJWT } from '../lib/crypto.ts'
import { authorizeUrl, callbackUrl, hintsFrom, jwksFor, pkcePair, randomString, safeNext, verifyVnlfToken } from '../lib/vnlfId.ts'
import { userForClaims } from '../lib/vnlfUsers.ts'
import type { Env } from '../types'

const vnlf = new Hono<{ Bindings: Env }>()

// __Host-vnlf_auth: state, nonce, PKCE verifier and where to go after; one sign-in, ten minutes.
const COOKIE = 'vnlf_auth'
// h: a random value the website keeps in sessionStorage; it comes back in the fragment so /login/done only
// takes a token from a sign-in this browser started.
type Pending = { state: string; nonce: string; verifier: string; next: string; h: string }
const BINDING = /^[A-Za-z0-9_-]{16,64}$/

function back(c: Context<{ Bindings: Env }>, error: string) {
  deleteCookie(c, COOKIE, { prefix: 'host', path: '/', secure: true })
  return c.redirect(`${c.env.SITE_URL}/login?error=${error}`, 302)
}

vnlf.get('/start', async (c) => {
  const h = c.req.query('h') ?? ''
  if (!c.env.VNLF_ISSUER || !c.env.VNLF_CLIENT_SECRET || !BINDING.test(h)) return back(c, 'vnlf')
  const { verifier, challenge } = await pkcePair()
  const pending: Pending = { state: randomString(), nonce: randomString(), verifier, next: safeNext(c.req.query('next')), h }
  setCookie(c, COOKIE, JSON.stringify(pending), { prefix: 'host', path: '/', secure: true, httpOnly: true, sameSite: 'Lax', maxAge: 600 })
  // ?screen=register opens VNLF ID's "create an account" page first, ?provider=google|discord that provider; both
  // go through /authorize, so a browser already signed in on VNLF ID comes straight back.
  const hints = hintsFrom(c.req.query('screen'), c.req.query('provider'))
  const request = { issuer: c.env.VNLF_ISSUER, clientId: c.env.VNLF_CLIENT_ID, apiUrl: c.env.API_URL, state: pending.state, nonce: pending.nonce, challenge, ...hints }
  return c.redirect(authorizeUrl(request), 302)
})

vnlf.get('/callback', async (c) => {
  let pending: Pending | null = null
  try {
    pending = JSON.parse(getCookie(c, COOKIE, 'host') ?? 'null')
  } catch {
    pending = null
  }
  const state = c.req.query('state')
  const code = c.req.query('code')
  if (!pending || typeof pending.state !== 'string' || !state || state !== pending.state || !code || !BINDING.test(String(pending.h))) {
    return back(c, 'vnlf')
  }
  // The cookie is spent now, whatever happens next: a second visit to this URL starts over.
  deleteCookie(c, COOKIE, { prefix: 'host', path: '/', secure: true })

  const issuer = c.env.VNLF_ISSUER
  let tokens: { id_token?: unknown } | null = null
  try {
    const res = await fetch(`${issuer}/token`, {
      method: 'POST',
      headers: {
        'content-type': 'application/x-www-form-urlencoded',
        authorization: `Basic ${btoa(`${c.env.VNLF_CLIENT_ID}:${c.env.VNLF_CLIENT_SECRET}`)}`,
      },
      body: new URLSearchParams({
        grant_type: 'authorization_code',
        code,
        redirect_uri: callbackUrl(c.env.API_URL),
        client_id: c.env.VNLF_CLIENT_ID,
        code_verifier: pending.verifier,
      }),
    })
    tokens = res.ok ? await res.json() : null
  } catch {
    tokens = null
  }
  if (!tokens || typeof tokens.id_token !== 'string') return back(c, 'vnlf')
  const claims = await verifyVnlfToken(tokens.id_token, { issuer, audience: c.env.VNLF_CLIENT_ID, nonce: pending.nonce, jwks: jwksFor(issuer) })
  if (!claims) return back(c, 'vnlf')

  const found = await userForClaims(c.env.DB, claims)
  if ('refuse' in found) return back(c, found.refuse === 'conflict' ? 'vnlf_conflict' : found.refuse)
  const u = found.user
  const token = await signJWT({ sub: u.id, email: u.email, role: u.role, display_name: u.display_name, tv: u.token_version }, c.env.JWT_SECRET)
  const fragment = new URLSearchParams({ token, next: safeNext(pending.next), h: pending.h })
  c.header('Cache-Control', 'no-store')
  c.header('Referrer-Policy', 'no-referrer')
  return c.redirect(`${c.env.SITE_URL}/login/done#${fragment}`, 302)
})

export default vnlf
