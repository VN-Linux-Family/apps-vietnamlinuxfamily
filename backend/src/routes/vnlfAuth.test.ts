// Run: cd backend && npm test
// The sign-in routes and the bearer middleware end to end, with VNLF ID played by a stubbed fetch.
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { Hono } from 'hono'
import { SignJWT, exportJWK, generateKeyPair } from 'jose'
import { fakeD1 } from '../test-utils/fakeD1.ts'
import vnlf from './vnlfAuth.ts'
import auth from './auth.ts'
import { requireAuth } from '../middleware/auth.ts'

const H = 'b'.repeat(22)
let worlds = 0

async function world() {
  const issuer = `https://id${++worlds}.test` // a fresh issuer each time: no key set cached from another test
  const { publicKey, privateKey } = await generateKeyPair('ES256', { extractable: true })
  const jwk = { ...(await exportJWK(publicKey)), kid: 'k1', alg: 'ES256', use: 'sig' }
  const db = fakeD1()
  const env = { DB: db, JWT_SECRET: 'j'.repeat(32), VNLF_ISSUER: issuer, VNLF_CLIENT_ID: 'apps-site', VNLF_CLIENT_SECRET: 'sec', SITE_URL: 'https://site.test', API_URL: 'https://api.test' }
  const vnlfId = { down: false, codes: new Map<string, Record<string, unknown>>() }
  const sign = (claims: Record<string, unknown>, typ = 'JWT') =>
    new SignJWT(claims).setProtectedHeader({ alg: 'ES256', kid: 'k1', typ }).setIssuer(issuer).setIssuedAt().setExpirationTime('15m').sign(privateKey)
  globalThis.fetch = (async (input: RequestInfo | URL, init?: RequestInit) => {
    const url = String(input instanceof Request ? input.url : input)
    if (vnlfId.down) throw new TypeError('fetch failed')
    if (url === `${issuer}/jwks.json`) return Response.json({ keys: [jwk] })
    if (url === `${issuer}/token`) {
      const headers = new Headers(init?.headers)
      if (headers.get('authorization') !== `Basic ${btoa('apps-site:sec')}`) return Response.json({ error: 'invalid_client' }, { status: 401 })
      const code = new URLSearchParams(String(init?.body)).get('code') ?? ''
      const claims = vnlfId.codes.get(code)
      vnlfId.codes.delete(code)
      if (!claims) return Response.json({ error: 'invalid_grant' }, { status: 400 })
      return Response.json({ id_token: await sign({ ...claims, aud: 'apps-site' }) })
    }
    throw new Error(`unexpected fetch ${url}`)
  }) as typeof fetch
  const app = new Hono()
  app.route('/api/auth/vnlf', vnlf)
  app.route('/api/auth', auth)
  app.get('/api/who', requireAuth, (c) => c.json(c.get('user')))
  const req = (path: string, init?: RequestInit) => app.request(path, init, env)
  return { db, vnlfId, sign, req, issuer }
}

type World = Awaited<ReturnType<typeof world>>

async function signIn(w: World, claims: Record<string, unknown>, next = '/browse') {
  const start = await w.req(`/api/auth/vnlf/start?next=${encodeURIComponent(next)}&h=${H}`)
  assert.equal(start.status, 302)
  const cookie = (start.headers.get('set-cookie') ?? '').split(';')[0]
  assert.ok(cookie.startsWith('__Host-vnlf_auth='), cookie)
  const pending = JSON.parse(decodeURIComponent(cookie.slice(cookie.indexOf('=') + 1)))
  const code = `code-${Math.random()}`
  w.vnlfId.codes.set(code, { nonce: pending.nonce, ...claims })
  const callback = `/api/auth/vnlf/callback?code=${encodeURIComponent(code)}&state=${pending.state}`
  const res = await w.req(callback, { headers: { cookie } })
  const location = res.headers.get('location') ?? ''
  const fragment = new URLSearchParams(location.split('#')[1] ?? '')
  return { res, location, fragment, cookie, callback }
}

const bearer = (token: string) => ({ headers: { authorization: `Bearer ${token}` } })

test('sign-in hands the site token, next and the browser binding to /login/done', async () => {
  const w = await world()
  const { res, location, fragment } = await signIn(w, { sub: 's1', email: 'lan@example.com', email_verified: true, name: 'Lan' })
  assert.equal(res.status, 302)
  assert.ok(location.startsWith('https://site.test/login/done#'), location)
  assert.equal(fragment.get('next'), '/browse')
  assert.equal(fragment.get('h'), H)
  assert.match(res.headers.get('set-cookie') ?? '', /__Host-vnlf_auth=; Max-Age=0/)
  const who = await w.req('/api/who', bearer(fragment.get('token')!))
  assert.equal(who.status, 200)
  assert.equal(((await who.json()) as { role: string }).role, 'user')
})

test('sign-in does not start without a browser binding', async () => {
  const w = await world()
  for (const h of ['', 'short', 'x'.repeat(200), 'bad*chars-here-1234567']) {
    const res = await w.req(`/api/auth/vnlf/start?next=/&h=${encodeURIComponent(h)}`)
    assert.equal(res.headers.get('location'), 'https://site.test/login?error=vnlf', h)
  }
})

test('the callback works once', async () => {
  const w = await world()
  const first = await signIn(w, { sub: 's1', email: 'lan@example.com', email_verified: true })
  assert.ok(first.location.includes('/login/done#'))
  const replay = await w.req(first.callback, { headers: { cookie: first.cookie } })
  assert.equal(replay.headers.get('location'), 'https://site.test/login?error=vnlf')
  const noCookie = await w.req(first.callback)
  assert.equal(noCookie.headers.get('location'), 'https://site.test/login?error=vnlf')
})

test('the two email cases get their own message', async () => {
  const w = await world()
  await w.db.prepare("INSERT INTO users (id, email, password_hash, salt, display_name, email_verified) VALUES ('a1', 'lan@example.com', 'h', 's', 'Lan', 0)").run()
  await w.db.prepare("INSERT INTO users (id, email, password_hash, salt, display_name, email_verified) VALUES ('a2', 'binh@example.com', 'h', 's', 'Binh', 1)").run()
  const apps = await signIn(w, { sub: 's1', email: 'lan@example.com', email_verified: true })
  assert.equal(apps.location, 'https://site.test/login?error=apps_unconfirmed')
  const mine = await signIn(w, { sub: 's2', email: 'binh@example.com', email_verified: false })
  assert.equal(mine.location, 'https://site.test/login?error=vnlf_unconfirmed')
})

test('the API takes App Center access tokens and the site token, nothing else', async () => {
  const w = await world()
  await w.db.prepare("INSERT INTO users (id, email, password_hash, salt, display_name, role, email_verified) VALUES ('a1', 'mod@example.com', 'h', 's', 'Mod', 'moderator', 1)").run()
  const claims = { sub: 's1', email: 'mod@example.com', email_verified: true, legacy_id: 'a1' }
  const access = await w.sign({ ...claims, aud: 'caramos-app-center' }, 'at+jwt')
  const who = await w.req('/api/who', bearer(access))
  assert.equal(who.status, 200)
  assert.deepEqual(((await who.json()) as { sub: string; role: string }).role, 'moderator')
  assert.equal((await w.req('/api/who', bearer(await w.sign({ ...claims, aud: 'caramos-app-center', nonce: 'n' })))).status, 401)
  assert.equal((await w.req('/api/who', bearer(await w.sign({ ...claims, aud: 'apps-site' }, 'at+jwt')))).status, 401)
  const site = await signIn(w, claims)
  assert.equal((await w.req('/api/who', bearer(site.fragment.get('token')!))).status, 200)
})

test('VNLF ID unreachable: App Center calls get 401 JSON', async () => {
  const w = await world()
  const access = await w.sign({ sub: 's1', email: 'a@example.com', email_verified: true, aud: 'caramos-app-center' }, 'at+jwt')
  w.vnlfId.down = true
  const res = await w.req('/api/who', bearer(access))
  assert.equal(res.status, 401)
  assert.equal(((await res.json()) as { error: string }).error, 'Invalid or expired token')
})

test('/refresh does not turn a VNLF ID token into a site token', async () => {
  const w = await world()
  const claims = { sub: 's1', email: 'a@example.com', email_verified: true }
  const access = await w.sign({ ...claims, aud: 'caramos-app-center' }, 'at+jwt')
  const res = await w.req('/api/auth/refresh', { method: 'POST', ...bearer(access) })
  assert.equal(res.status, 401)
  const site = await signIn(w, claims)
  assert.equal((await w.req('/api/auth/refresh', { method: 'POST', ...bearer(site.fragment.get('token')!) })).status, 200)
})

test('site tokens from before the email was confirmed stop working', async () => {
  const w = await world()
  const before = await signIn(w, { sub: 's1', email: 'lan@example.com', email_verified: false })
  const old = before.fragment.get('token')!
  assert.equal((await w.req('/api/who', bearer(old))).status, 200)
  const after = await signIn(w, { sub: 's1', email: 'lan@example.com', email_verified: true })
  assert.equal((await w.req('/api/who', bearer(old))).status, 401)
  assert.equal((await w.req('/api/who', bearer(after.fragment.get('token')!))).status, 200)
})

test('start passes screen=register and provider=google|discord on to VNLF ID authorize, nothing else', async () => {
  const w = await world()
  const go = async (extra: string) => {
    const res = await w.req(`/api/auth/vnlf/start?next=/&h=${H}${extra}`)
    assert.equal(res.status, 302)
    return new URL(res.headers.get('location') ?? '')
  }
  // Always /authorize: a browser already signed in on VNLF ID comes straight back, even from "Đăng ký".
  const plain = await go('')
  assert.equal(plain.origin + plain.pathname, `${w.issuer}/authorize`)
  assert.equal(plain.searchParams.get('screen'), null)
  assert.equal(plain.searchParams.get('provider'), null)
  const register = await go('&screen=register')
  assert.equal(register.origin + register.pathname, `${w.issuer}/authorize`)
  assert.equal(register.searchParams.get('screen'), 'register')
  assert.equal(register.searchParams.get('client_id'), 'apps-site')
  for (const provider of ['google', 'discord']) {
    const url = await go(`&provider=${provider}`)
    assert.equal(url.origin + url.pathname, `${w.issuer}/authorize`)
    assert.equal(url.searchParams.get('provider'), provider)
  }
  for (const extra of ['&screen=login', '&screen=REGISTER', '&provider=github', '&provider=google%20', '&provider=', '&screen=register%26x%3D1']) {
    const url = await go(extra)
    assert.equal(url.origin + url.pathname, `${w.issuer}/authorize`, extra)
    assert.equal(url.searchParams.get('screen'), null, extra)
    assert.equal(url.searchParams.get('provider'), null, extra)
    assert.equal(url.searchParams.get('x'), null, extra)
  }
})
