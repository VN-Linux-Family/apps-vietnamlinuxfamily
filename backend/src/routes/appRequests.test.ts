// Run: cd backend && npm test
// "Nhờ tìm app" requests follow the VNLF account: sent signed in, every computer signed in to the same account lists
// them (GET /status with its token); sent signed out, they stay with their computer. VNLF ID is a stubbed fetch.
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { Hono } from 'hono'
import { SignJWT, exportJWK, generateKeyPair } from 'jose'
import { fakeD1 } from '../test-utils/fakeD1.ts'
import { signJWT } from '../lib/crypto.ts'
import appRequests from './appRequests.ts'

let worlds = 0

type Answer = { id: string, state: string, app: { slug: string, install_id: string | null } | null, name?: string, asked_at?: string }

async function world() {
  const issuer = `https://id-requests${++worlds}.test` // a fresh issuer each time: no key set cached from another test
  const { publicKey, privateKey } = await generateKeyPair('ES256', { extractable: true })
  const jwk = { ...(await exportJWK(publicKey)), kid: 'k1', alg: 'ES256', use: 'sig' }
  const db = fakeD1(['0002_alternatives.sql', '0005_app_requests.sql', '0010_app_request_accounts.sql', '0014_help_comments.sql'])
  const env = { DB: db, JWT_SECRET: 'j'.repeat(32), VNLF_ISSUER: issuer }
  globalThis.fetch = (async (input: RequestInfo | URL) => {
    const url = String(input instanceof Request ? input.url : input)
    if (url === `${issuer}/jwks.json`) return Response.json({ keys: [jwk] })
    throw new Error(`unexpected fetch ${url}`)
  }) as typeof fetch
  // Every new name writes the public list (lib/helpFiles.ts).
  const written: string[] = []
  Object.assign(env, { MEDIA: { put: async (_key: string, body: string) => { written.push(body) } } })
  const later: Promise<unknown>[] = []
  const ctx = { waitUntil: (p: Promise<unknown>) => { later.push(p) }, passThroughOnException() {} } as any
  const list = async () => {
    await Promise.all(later.splice(0))
    return (JSON.parse(written.at(-1) ?? '{"searching":[]}').searching as { name: string }[]).map(r => r.name)
  }
  const app = new Hono()
  app.route('/api/app-requests', appRequests)
  // The App Center's access token for a VNLF ID account (sub), as VNLF ID signs it.
  const token = (sub: string, expires: string | number = '15m') =>
    new SignJWT({ sub, email: `${sub}@example.com`, email_verified: true, aud: 'caramos-app-center' })
      .setProtectedHeader({ alg: 'ES256', kid: 'k1', typ: 'at+jwt' }).setIssuer(issuer).setIssuedAt()
      .setExpirationTime(expires).sign(privateKey)
  const ask = async (name: string, token = '', ip = '10.0.0.1') => {
    const headers: Record<string, string> = { 'content-type': 'application/json', 'cf-connecting-ip': ip,
      'user-agent': 'CaramOS-App-Center/1.3.1' }
    if (token) headers.authorization = `Bearer ${token}`
    const res = await app.request('/api/app-requests', { method: 'POST', headers, body: JSON.stringify({ name }) }, env, ctx)
    assert.equal(res.status, 201, await res.clone().text())
    return ((await res.json()) as { request: Answer }).request
  }
  const status = async (ids: string[], token = '') => {
    const headers: Record<string, string> = { 'user-agent': 'CaramOS-App-Center/1.3.1' }
    if (token) headers.authorization = `Bearer ${token}`
    const res = await app.request(`/api/app-requests/status?ids=${ids.join(',')}`, { headers }, env)
    assert.equal(res.status, 200)
    return { res, requests: ((await res.json()) as { requests: Answer[] }).requests }
  }
  const forget = async (id: string, token = '') => {
    const headers: Record<string, string> = { 'user-agent': 'CaramOS-App-Center/1.3.1' }
    if (token) headers.authorization = `Bearer ${token}`
    const res = await app.request(`/api/app-requests/${id}/account`, { method: 'DELETE', headers }, env)
    return { status: res.status, body: (await res.json()) as { removed?: boolean, error?: string } }
  }
  const linked = async (name: string, token: string) => {
    const res = await app.request('/api/app-requests', { method: 'POST', body: JSON.stringify({ name }),
      headers: { 'content-type': 'application/json', 'cf-connecting-ip': '10.0.0.9', authorization: `Bearer ${token}` } }, env, ctx)
    return ((await res.json()) as { linked?: boolean }).linked
  }
  return { list, db, env, token, ask, status, forget, linked }
}

test('a new name is in the public list at once; an advert, and a sixth name in a day, wait for a moderator', async () => {
  const w = await world()
  await w.ask('Roblox')
  assert.deepEqual(await w.list(), ['Roblox'])
  await w.ask('Mua key win 0912 345 678')
  for (const name of ['App hai', 'App ba', 'App bốn', 'App năm', 'App sáu']) await w.ask(name)
  assert.deepEqual((await w.list()).sort(), ['App ba', 'App bốn', 'App hai', 'App năm', 'Roblox'])
  await w.ask('App bảy', '', '10.0.0.77')   // another sender
  assert.ok((await w.list()).includes('App bảy'))
  assert.equal((await w.db.prepare("SELECT COUNT(*) AS n FROM help_requests WHERE status = 'pending'").first<{ n: number }>())?.n, 2)
})

const ids = (requests: Answer[]) => requests.map(r => r.id).sort()

test('signed out, a request stays with its computer, as before', async () => {
  const w = await world()
  const lark = await w.ask('Lark')
  assert.equal(lark.state, 'searching')
  const { requests } = await w.status([lark.id])
  assert.deepEqual(requests, [{ id: lark.id, state: 'searching', listed: true, comments: 0, app: null }])
  assert.deepEqual((await w.status([])).requests, [])
  assert.equal((await w.db.prepare('SELECT COUNT(*) AS n FROM help_request_accounts').first<{ n: number }>())?.n, 0)
})

test('sent signed in on one computer, another computer signed in to the account lists it with its answer', async () => {
  const w = await world()
  const lark = await w.ask('Lark  Suite', await w.token('s1'), '10.0.0.1')
  // Computer B knows no ids: the account brings the request, with the name as it was typed.
  const before = (await w.status([], await w.token('s1'))).requests
  assert.equal(before.length, 1)
  assert.deepEqual([before[0].id, before[0].state, before[0].app, before[0].name], [lark.id, 'searching', null, 'Lark Suite'])
  assert.match(before[0].asked_at ?? '', /^\d{4}-\d\d-\d\d \d\d:\d\d:\d\d$/)
  // A moderator answers it with an app the App Center installs.
  await w.db.prepare("INSERT INTO categories (id, slug, name_vi, name_en) VALUES (1, 'office', 'Văn phòng', 'Office')").run()
  await w.db.prepare("INSERT INTO users (id, email, password_hash, salt, display_name) VALUES ('m1', 'mod@example.com', '', '', 'Mod')").run()
  await w.db.prepare("INSERT INTO apps (id, slug, name, category_id, flatpak_id, user_id) VALUES ('p1', 'lark', 'Lark', 1, 'com.larksuite.Lark', 'm1')").run()
  await w.db.prepare("UPDATE help_requests SET status = 'resolved', outcome = 'found', app_id = 'p1' WHERE id = ?").bind(lark.id).run()
  const after = (await w.status([], await w.token('s1'))).requests
  assert.deepEqual([after[0].state, after[0].app?.slug, after[0].app?.install_id], ['found', 'lark', 'com.larksuite.Lark'])
})

test('never to another account, nor to a computer signed out', async () => {
  const w = await world()
  const lark = await w.ask('Lark', await w.token('s1'))
  assert.deepEqual((await w.status([], await w.token('s2'))).requests, [])
  assert.deepEqual((await w.status([])).requests, [])
  // A computer that asked itself still sees its own request by id, signed out or signed in to another account.
  assert.deepEqual(ids((await w.status([lark.id], await w.token('s2'))).requests), [lark.id])
  assert.equal((await w.status([lark.id], await w.token('s2'))).requests[0].name, undefined)
})

test('signed in, the list is this computer\'s requests and the account\'s, each once', async () => {
  const w = await world()
  const s1 = await w.token('s1')
  const here = await w.ask('Photoshop', '', '10.0.0.2')     // this computer, signed out
  const both = await w.ask('Zalo', s1, '10.0.0.2')          // this computer, signed in
  const there = await w.ask('Canva', s1, '10.0.0.3')        // another computer, same account
  await w.ask('Figma', await w.token('s2'), '10.0.0.4')     // someone else
  const { res, requests } = await w.status([here.id, both.id], s1)
  assert.deepEqual(ids(requests), [here.id, both.id, there.id].sort())
  assert.equal(requests.find(r => r.id === here.id)?.name, undefined)
  assert.equal(requests.find(r => r.id === both.id)?.name, 'Zalo')
  assert.equal(requests.find(r => r.id === there.id)?.name, 'Canva')
  assert.equal(res.headers.get('cache-control'), 'private, no-store')
})

test('two members asking for the same app each have it, with their own words', async () => {
  const w = await world()
  const one = await w.ask('zalo', await w.token('s1'), '10.0.0.1')
  const two = await w.ask('Zalo', await w.token('s2'), '10.0.0.2')
  assert.equal(one.id, two.id) // one request per name, as before
  assert.deepEqual((await w.status([], await w.token('s1'))).requests.map(r => r.name), ['zalo'])
  assert.deepEqual((await w.status([], await w.token('s2'))).requests.map(r => r.name), ['Zalo'])
  // Asking again with the same account keeps one row.
  await w.ask('ZALO', await w.token('s1'), '10.0.0.5')
  assert.deepEqual((await w.status([], await w.token('s1'))).requests.map(r => r.name), ['ZALO'])
  const rows = await w.db.prepare('SELECT COUNT(*) AS n FROM help_request_accounts').first<{ n: number }>()
  assert.equal(rows?.n, 2)
})

test('an invalid or expired token is signed out, not an error', async () => {
  const w = await world()
  const expired = await w.token('s1', Math.floor(Date.now() / 1000) - 60)
  for (const bad of ['not-a-token', expired, 'a.b.c']) {
    const request = await w.ask(`App ${bad.length}`, bad)
    assert.equal(request.state, 'searching')
    assert.deepEqual(ids((await w.status([request.id], bad)).requests), [request.id])
  }
  assert.equal((await w.db.prepare('SELECT COUNT(*) AS n FROM help_request_accounts').first<{ n: number }>())?.n, 0)
  assert.deepEqual((await w.status([], await w.token('s1'))).requests, [])
})

test('the site\'s own session counts as the account too', async () => {
  const w = await world()
  await w.db.prepare("INSERT INTO users (id, email, password_hash, salt, display_name, email_verified) VALUES ('u1', 'lan@example.com', '', '', 'Lan', 1)").run()
  const site = await signJWT({ sub: 'u1', email: 'lan@example.com', role: 'user', display_name: 'Lan', tv: 0 }, w.env.JWT_SECRET)
  const lark = await w.ask('Lark', site)
  assert.deepEqual((await w.status([], site)).requests.map(r => [r.id, r.name]), [[lark.id, 'Lark']])
})

test('the answer to a request says whether the account keeps it', async () => {
  const w = await world()
  assert.equal(await w.linked('Lark', await w.token('s1')), true)
  assert.equal(await w.linked('Zalo', 'not-a-token'), false)
})

test('removed on one computer, the account no longer has it: other computers stop listing it', async () => {
  const w = await world()
  const s1 = await w.token('s1')
  const lark = await w.ask('Lark', s1, '10.0.0.1')
  const zalo = await w.ask('Zalo', s1, '10.0.0.1')
  await w.ask('Lark', await w.token('s2'), '10.0.0.2')   // someone else asked for the same app
  assert.deepEqual(await w.forget(lark.id, s1), { status: 200, body: { removed: true } })
  assert.deepEqual(ids((await w.status([], s1)).requests), [zalo.id])
  // Only this member's link goes: the request and the other member's stay.
  assert.deepEqual(ids((await w.status([], await w.token('s2'))).requests), [lark.id])
  assert.deepEqual(ids((await w.status([lark.id])).requests), [lark.id])
  // Removing it again (Undo came too late on another computer) is not an error.
  assert.deepEqual(await w.forget(lark.id, s1), { status: 200, body: { removed: false } })
})

test('removing needs the account, and a request id', async () => {
  const w = await world()
  const lark = await w.ask('Lark', await w.token('s1'))
  assert.equal((await w.forget(lark.id)).status, 401)
  assert.equal((await w.forget(lark.id, 'not-a-token')).status, 401)
  assert.equal((await w.forget('not-an-id', await w.token('s1'))).status, 400)
  assert.deepEqual(ids((await w.status([], await w.token('s1'))).requests), [lark.id])
})
