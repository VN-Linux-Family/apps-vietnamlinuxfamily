// Run: cd backend && npm test
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { SignJWT, createLocalJWKSet, exportJWK, generateKeyPair } from 'jose'
import { planUserLink, verifyVnlfToken, type Found } from './vnlfId.ts'

const ISSUER = 'https://id.test'
const row = (over: Partial<{ id: string; email_verified: number; vnlf_sub: string | null }> = {}) => ({ id: 'u1', email_verified: 1, vnlf_sub: null, ...over })
const none: Found = { bySub: null, byLegacy: null, byEmail: null }
const claims = { sub: 's1', email: 'lan@example.com', email_verified: true }

test('a row already linked to this sub is used', () => {
  assert.deepEqual(planUserLink(claims, { ...none, bySub: row({ vnlf_sub: 's1' }) }), { use: 'u1' })
})

test('the old apps id links its row', () => {
  assert.deepEqual(planUserLink({ ...claims, legacy_id: 'u1' }, { ...none, byLegacy: row() }), { link: 'u1' })
})

test('an old apps row already linked to another sub is a conflict', () => {
  assert.deepEqual(planUserLink({ ...claims, legacy_id: 'u1' }, { ...none, byLegacy: row({ vnlf_sub: 'other' }) }), { refuse: 'conflict' })
})

test('the same email links only when both sides proved it', () => {
  assert.deepEqual(planUserLink(claims, { ...none, byEmail: row() }), { link: 'u1' })
  assert.deepEqual(planUserLink(claims, { ...none, byEmail: row({ email_verified: 0 }) }), { refuse: 'apps_unconfirmed' })
  assert.deepEqual(planUserLink({ ...claims, email_verified: false }, { ...none, byEmail: row({ email_verified: 0 }) }), { refuse: 'apps_unconfirmed' })
  assert.deepEqual(planUserLink({ ...claims, email_verified: false }, { ...none, byEmail: row() }), { refuse: 'vnlf_unconfirmed' })
  assert.deepEqual(planUserLink(claims, { ...none, byEmail: row({ vnlf_sub: 'other' }) }), { refuse: 'conflict' })
})

test('nobody here yet: a new row', () => {
  assert.deepEqual(planUserLink(claims, none), { create: true })
})

async function keys() {
  const { publicKey, privateKey } = await generateKeyPair('ES256', { extractable: true })
  const jwk = { ...(await exportJWK(publicKey)), kid: 'k1', alg: 'ES256', use: 'sig' }
  return { privateKey, jwks: createLocalJWKSet({ keys: [jwk] }) }
}

async function sign(privateKey: CryptoKey, claims: Record<string, unknown>, typ = 'at+jwt', ttl = 900) {
  const now = Math.floor(Date.now() / 1000)
  return new SignJWT(claims).setProtectedHeader({ alg: 'ES256', kid: 'k1', typ }).setIssuer(ISSUER).setIssuedAt(now).setExpirationTime(now + ttl).sign(privateKey)
}

test('a good App Center access token gives its claims', async () => {
  const { privateKey, jwks } = await keys()
  const token = await sign(privateKey, { sub: 's1', aud: 'caramos-app-center', email: 'lan@example.com', email_verified: true, legacy_id: 'u1' })
  const got = await verifyVnlfToken(token, { issuer: ISSUER, audience: 'caramos-app-center', typ: 'at+jwt', jwks })
  assert.deepEqual(got, { sub: 's1', email: 'lan@example.com', email_verified: true, legacy_id: 'u1', name: undefined })
})

test('wrong token kinds are refused', async () => {
  const { privateKey, jwks } = await keys()
  const opts = { issuer: ISSUER, audience: 'caramos-app-center', typ: 'at+jwt' as const, jwks }
  const idToken = await sign(privateKey, { sub: 's1', aud: 'caramos-app-center' }, 'JWT')
  assert.equal(await verifyVnlfToken(idToken, opts), null)
  const forApps = await sign(privateKey, { sub: 's1', aud: 'apps-site' })
  assert.equal(await verifyVnlfToken(forApps, opts), null)
  const expired = await sign(privateKey, { sub: 's1', aud: 'caramos-app-center' }, 'at+jwt', -60)
  assert.equal(await verifyVnlfToken(expired, opts), null)
  const hs = await new SignJWT({ sub: 's1', aud: 'caramos-app-center' }).setProtectedHeader({ alg: 'HS256', typ: 'at+jwt' }).setIssuer(ISSUER).setExpirationTime('5m').sign(new TextEncoder().encode('x'.repeat(32)))
  assert.equal(await verifyVnlfToken(hs, opts), null)
  assert.equal(await verifyVnlfToken('not-a-token', opts), null)
})

test('an id token must carry the nonce that was sent', async () => {
  const { privateKey, jwks } = await keys()
  const token = await sign(privateKey, { sub: 's1', aud: 'apps-site', nonce: 'n-1', name: 'Lan' }, 'JWT')
  const opts = { issuer: ISSUER, audience: 'apps-site', jwks }
  assert.equal((await verifyVnlfToken(token, { ...opts, nonce: 'n-1' }))?.name, 'Lan')
  assert.equal(await verifyVnlfToken(token, { ...opts, nonce: 'n-2' }), null)
})

test('a key set that cannot be fetched gives null, not a throw', async () => {
  const { privateKey } = await keys()
  const token = await sign(privateKey, { sub: 's1', aud: 'caramos-app-center' })
  const down = async () => {
    throw new Error('VNLF ID is down')
  }
  assert.equal(await verifyVnlfToken(token, { issuer: ISSUER, audience: 'caramos-app-center', typ: 'at+jwt', jwks: down }), null)
})

test('the authorize URL asks for a code with PKCE, state and nonce, back to the API callback', async () => {
  const { authorizeUrl } = await import('./vnlfId.ts')
  const url = new URL(authorizeUrl({ issuer: ISSUER, clientId: 'apps-site', apiUrl: 'https://apps-api.example', state: 'st', nonce: 'no', challenge: 'ch' }))
  assert.equal(url.origin + url.pathname, 'https://id.test/authorize')
  assert.deepEqual(Object.fromEntries(url.searchParams), {
    response_type: 'code',
    client_id: 'apps-site',
    redirect_uri: 'https://apps-api.example/api/auth/vnlf/callback',
    scope: 'openid email profile',
    state: 'st',
    nonce: 'no',
    code_challenge: 'ch',
    code_challenge_method: 'S256',
    ui_locales: 'vi',
  })
})

test('next stays a path on this site', async () => {
  const { safeNext } = await import('./vnlfId.ts')
  assert.equal(safeNext('/app/zalo'), '/app/zalo')
  assert.equal(safeNext('/community-help?id=3'), '/community-help?id=3')
  for (const bad of ['//evil.example', '/\\evil.example', 'https://evil.example', 'app', '', undefined, '/\nx']) assert.equal(safeNext(bad), '/')
})

test('tokenKind tells the site\'s own tokens from VNLF ID tokens by their header', async () => {
  const { tokenKind } = await import('./vnlfId.ts')
  const head = (h: object) => `${Buffer.from(JSON.stringify(h)).toString('base64url')}.e30.sig`
  assert.equal(tokenKind(head({ alg: 'HS256', typ: 'JWT' })), 'apps')
  assert.equal(tokenKind(head({ alg: 'ES256', typ: 'at+jwt', kid: 'k1' })), 'vnlf')
  for (const bad of ['', 'abc', 'a.b', head({ alg: 'none' }), head({ alg: 'RS256' }), '%%%.e30.x']) assert.equal(tokenKind(bad), null)
})

test('the authorize URL can ask VNLF ID for its register screen or one provider', async () => {
  const { authorizeUrl } = await import('./vnlfId.ts')
  const opts = { issuer: ISSUER, clientId: 'apps-site', apiUrl: 'https://apps-api.example', state: 'st', nonce: 'no', challenge: 'ch' }
  const plain = Object.fromEntries(new URL(authorizeUrl(opts)).searchParams)
  const register = new URL(authorizeUrl({ ...opts, screen: 'register' }))
  assert.equal(register.origin + register.pathname, 'https://id.test/authorize')
  assert.deepEqual(Object.fromEntries(register.searchParams), { ...plain, screen: 'register' })
  for (const provider of ['google', 'discord'] as const) {
    assert.deepEqual(Object.fromEntries(new URL(authorizeUrl({ ...opts, provider })).searchParams), { ...plain, provider })
  }
})
