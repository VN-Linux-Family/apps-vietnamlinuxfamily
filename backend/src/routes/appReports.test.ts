// Run: cd backend && npm test
// "Báo cáo app": the App Center (and the site's app pages, signed in) report an app: it does not install, does not open,
// its information is wrong, it looks like malware or a scam, it breaks copyright, or something else. Anyone's computer
// may send (with daily limits per computer, address and account); only moderators read the reports; the computer (and
// the account, signed in) sees the status and the team's reply. VNLF ID is a stubbed fetch.
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { Hono } from 'hono'
import { SignJWT, exportJWK, generateKeyPair } from 'jose'
import { fakeD1 } from '../test-utils/fakeD1.ts'
import { signJWT } from '../lib/crypto.ts'
import { appReports, appReportsModeration } from './appReports.ts'

let worlds = 0
const DEV_A = 'a'.repeat(32)
const DEV_B = 'b'.repeat(32)

type Mine = { id: string, kind: string, via?: string, app_id: string, app_name: string, action: string | null, status: string, reply: string,
  replied_at: string | null, created_at: string, updated_at: string, here?: boolean, log?: string, note?: string, device?: string }

async function world() {
  const issuer = `https://id-reports${++worlds}.test`
  const { publicKey, privateKey } = await generateKeyPair('ES256', { extractable: true })
  const jwk = { ...(await exportJWK(publicKey)), kid: 'k1', alg: 'ES256', use: 'sig' }
  const db = fakeD1(['0002_alternatives.sql', '0011_app_reports.sql'])
  const env = { DB: db, JWT_SECRET: 'j'.repeat(32), VNLF_ISSUER: issuer }
  globalThis.fetch = (async (input: RequestInfo | URL) => {
    const url = String(input instanceof Request ? input.url : input)
    if (url === `${issuer}/jwks.json`) return Response.json({ keys: [jwk] })
    throw new Error(`unexpected fetch ${url}`)
  }) as typeof fetch
  const app = new Hono()
  app.route('/api/app-reports', appReports)
  app.route('/api/moderation/app-reports', appReportsModeration)
  const token = (sub: string) =>
    new SignJWT({ sub, email: `${sub}@example.com`, email_verified: true, aud: 'caramos-app-center' })
      .setProtectedHeader({ alg: 'ES256', kid: 'k1', typ: 'at+jwt' }).setIssuer(issuer).setIssuedAt()
      .setExpirationTime('15m').sign(privateKey)
  const call = (path: string, init: RequestInit & { token?: string, ip?: string } = {}) => {
    const headers: Record<string, string> = { 'content-type': 'application/json', 'cf-connecting-ip': init.ip ?? '10.0.0.1',
      'user-agent': 'CaramOS-App-Center/1.4.0' }
    if (init.token) headers.authorization = `Bearer ${init.token}`
    return app.request(path, { ...init, headers }, env)
  }
  const send = (body: Record<string, unknown>, opts: { token?: string, ip?: string } = {}) =>
    call('/api/app-reports', { method: 'POST', body: JSON.stringify(report(body)), ...opts })
  // From the site's app page: signed in, no computer, no log.
  const web = (body: Record<string, unknown>, opts: { token?: string, ip?: string } = {}) =>
    call('/api/app-reports', { method: 'POST', body: JSON.stringify({ kind: 'wrong_info', app_id: 'zalo', app_name: 'Zalo',
      note: 'Giấy phép ghi sai', ...body }), ...opts })
  const member = async (sub: string) => {
    await db.prepare("INSERT OR IGNORE INTO users (id, email, password_hash, salt, display_name, role, email_verified) VALUES (?, ?, '', '', ?, 'user', 1)")
      .bind(sub, `${sub}@example.com`, sub).run()
    return signJWT({ sub, email: `${sub}@example.com`, role: 'user', display_name: sub, tv: 0 }, env.JWT_SECRET)
  }
  const mine = async (device: string, token = '') => {
    const res = await call(`/api/app-reports/mine?device=${device}`, { token })
    assert.equal(res.status, 200)
    return { res, reports: ((await res.json()) as { reports: Mine[] }).reports }
  }
  const moderator = async () => {
    await db.prepare("INSERT INTO users (id, email, password_hash, salt, display_name, role, email_verified) VALUES ('mod', 'mod@example.com', '', '', 'Mod', 'moderator', 1)").run()
    return signJWT({ sub: 'mod', email: 'mod@example.com', role: 'moderator', display_name: 'Mod', tv: 0 }, env.JWT_SECRET)
  }
  return { db, env, token, call, send, web, member, mine, moderator }
}

function report(extra: Record<string, unknown> = {}) {
  return {
    kind: 'install', device: DEV_A, app_id: 'zalo', app_name: 'Zalo', source: 'deb', action: 'install', app_center: '1.4.0',
    caramos: '1.5.4.7', edition: 'cinnamon', language: 'vi', free_disk_mb: 51200, error: 'dpkg failed',
    log: 'Unpacking zalo (26.11.20) ...\ndpkg: error processing archive ~/Downloads/zalo.deb', note: 'Cài mãi không được',
    ...extra,
  }
}

const id = async (res: Response) => {
  assert.equal(res.status, 201, await res.clone().text())
  return ((await res.json()) as { report: { id: string, status: string } }).report
}

test('a computer reports a failed install and sees it, with no log in its own list', async () => {
  const w = await world()
  const sent = await id(await w.send({}))
  assert.equal(sent.status, 'new')
  const row = await w.db.prepare('SELECT * FROM app_reports WHERE id = ?').bind(sent.id).first<Record<string, unknown>>()
  assert.deepEqual([row?.kind, row?.via, row?.device, row?.user_id, row?.app_id, row?.source, row?.action, row?.caramos, row?.edition,
    row?.language, row?.free_disk_mb, row?.note],
    ['install', 'app-center', DEV_A, null, 'zalo', 'deb', 'install', '1.5.4.7', 'cinnamon', 'vi', 51200, 'Cài mãi không được'])
  assert.match(String(row?.log), /dpkg: error processing archive/)
  const { res, reports } = await w.mine(DEV_A)
  assert.deepEqual(reports.map(r => [r.id, r.kind, r.app_id, r.app_name, r.action, r.status, r.reply, r.here]),
    [[sent.id, 'install', 'zalo', 'Zalo', 'install', 'new', '', true]])
  assert.equal(reports[0].log, undefined)
  assert.equal(reports[0].device, undefined)
  assert.equal(res.headers.get('cache-control'), 'no-store')
  assert.deepEqual((await w.mine(DEV_B)).reports, [])
})

test('signed in, the account sees its reports on its other computers, and nobody else does', async () => {
  const w = await world()
  const sent = await id(await w.send({ action: 'update' }, { token: await w.token('s1') }))
  assert.deepEqual((await w.mine(DEV_B, await w.token('s1'))).reports.map(r => [r.id, r.here]), [[sent.id, false]])
  assert.deepEqual((await w.mine(DEV_A, await w.token('s1'))).reports.map(r => [r.id, r.here]), [[sent.id, true]])
  assert.deepEqual((await w.mine(DEV_B, await w.token('s2'))).reports, [])
  assert.deepEqual((await w.mine(DEV_B)).reports, [])
  const anonymous = await id(await w.send({ device: DEV_B }, { token: 'not-a-token' })) // a bad token: no account
  const row = await w.db.prepare('SELECT user_id FROM app_reports WHERE id = ?').bind(anonymous.id).first<{ user_id: string | null }>()
  assert.equal(row?.user_id, null)
})

test('every kind of report, with or without what failed', async () => {
  const w = await world()
  for (const [n, kind] of ['install', 'broken', 'wrong_info', 'malware', 'copyright', 'other'].entries()) {
    await id(await w.send({ kind, action: kind === 'broken' ? 'open' : null, log: '', device: 'f'.repeat(31) + n }))
  }
  const kinds = await w.db.prepare('SELECT kind, action FROM app_reports ORDER BY kind').all<{ kind: string, action: string | null }>()
  assert.deepEqual(kinds.results.map(r => [r.kind, r.action]), [['broken', 'open'], ['copyright', null], ['install', null],
    ['malware', null], ['other', null], ['wrong_info', null]])
  for (const bad of [{ kind: 'spam' }, { kind: undefined }]) assert.equal((await w.send(bad)).status, 400, JSON.stringify(bad))
})

test('from the site app page: signed in only, no computer; the account sees it and its reply', async () => {
  const w = await world()
  assert.equal((await w.web({})).status, 401)
  const lan = await w.member('lan')
  const sent = await id(await w.web({}, { token: lan }))
  const row = await w.db.prepare('SELECT * FROM app_reports WHERE id = ?').bind(sent.id).first<Record<string, unknown>>()
  assert.deepEqual([row?.kind, row?.via, row?.device, row?.user_id, row?.log], ['wrong_info', 'web', null, 'lan', ''])
  const own = await w.call('/api/app-reports/mine', { token: lan })
  assert.deepEqual(((await own.json()) as { reports: Mine[] }).reports.map(r => [r.id, r.kind, r.here]), [[sent.id, 'wrong_info', false]])
  assert.equal(own.headers.get('cache-control'), 'private, no-store')
  // Ten a day per account, whatever the computer or the address.
  for (let n = 1; n < 10; n++) await id(await w.web({ app_id: `app${n}` }, { token: lan, ip: `10.1.0.${n}` }))
  assert.equal((await w.web({ app_id: 'app10' }, { token: lan, ip: '10.2.0.1' })).status, 429)
  assert.equal((await w.send({ device: DEV_B, app_id: 'app11' }, { token: await w.token('lan'), ip: '10.3.0.1' })).status, 429)
})

test('five reports a day per computer, twenty per address', async () => {
  const w = await world()
  for (let n = 0; n < 5; n++) await id(await w.send({ app_id: `app${n}` }))
  const sixth = await w.send({ app_id: 'app5' })
  assert.equal(sixth.status, 429)
  assert.equal(((await sixth.json()) as { code: string }).code, 'rate_limited')
  // Other computers behind the same address: twenty in all.
  for (let n = 0; n < 15; n++) await id(await w.send({ device: n.toString(16).padStart(32, 'c') }))
  assert.equal((await w.send({ device: 'e'.repeat(32) })).status, 429)
  assert.equal((await w.send({ device: 'e'.repeat(32) }, { ip: '10.0.0.2' })).status, 201)
})

test('sizes and shapes are checked', async () => {
  const w = await world()
  const big = await w.send({ log: 'x'.repeat(32 * 1024 + 1) })
  assert.equal(big.status, 413)
  assert.equal((await w.send({ log: 'ổ'.repeat(11000) })).status, 413) // 33,000 bytes in UTF-8
  assert.equal((await w.send({ log: 'x'.repeat(32 * 1024) })).status, 201)
  for (const bad of [{ note: 'n'.repeat(1001) }, { device: 'ABC' }, { device: DEV_A.toUpperCase() }, { action: 'explode' },
    { app_id: '../etc/passwd' }, { app_id: '' }, { free_disk_mb: -1 }, { free_disk_mb: 'lots' }]) {
    assert.equal((await w.send(bad)).status, 400, JSON.stringify(bad))
  }
  const mine = await w.call('/api/app-reports/mine?device=nope')
  assert.deepEqual(await mine.json(), { reports: [] })
})

test('control characters leave the log, its lines stay', async () => {
  const w = await world()
  const sent = await id(await w.send({ log: 'one\u0007\r\ntwo\u001b[31m red\tTab' }))
  const row = await w.db.prepare('SELECT log FROM app_reports WHERE id = ?').bind(sent.id).first<{ log: string }>()
  assert.equal(row?.log, 'one\ntwo[31m red\tTab')
})

test('only moderators read reports: list, filter, log, status and reply', async () => {
  const w = await world()
  const zalo = await id(await w.send({}))
  const wps = await id(await w.send({ app_id: 'wps-office', app_name: 'WPS Office', device: DEV_B }))
  const member = await w.token('s1')
  assert.equal((await w.call('/api/moderation/app-reports', { token: member })).status, 403)
  assert.equal((await w.call('/api/moderation/app-reports')).status, 401)
  const mod = await w.moderator()

  const list = await (await w.call('/api/moderation/app-reports', { token: mod })).json() as
    { reports: Mine[], counts: Record<string, number> }
  assert.deepEqual(list.reports.map(r => r.id).sort(), [zalo.id, wps.id].sort())
  assert.equal(list.reports[0].log, undefined)          // the list stays light; the log comes with one report
  assert.deepEqual(list.counts, { new: 2, looking: 0, fixed: 0, wont_fix: 0 })
  // Malware and scams first, whatever their age; then newest first. Filter by kind.
  const scam = await id(await w.send({ kind: 'malware', action: null, app_id: 'fake-zalo', device: 'e'.repeat(32) }))
  await w.db.prepare("UPDATE app_reports SET created_at = datetime('now', '-3 days') WHERE id = ?").bind(scam.id).run()
  const later = await id(await w.send({ kind: 'other', action: null, device: 'd'.repeat(32) }))
  const ordered = await (await w.call('/api/moderation/app-reports', { token: mod })).json() as { reports: Mine[] }
  assert.equal(ordered.reports[0].id, scam.id)
  assert.equal(ordered.reports[1].id, later.id)
  const malware = await (await w.call('/api/moderation/app-reports?kind=malware', { token: mod })).json() as
    { reports: Mine[], kinds: Record<string, number> }
  assert.deepEqual(malware.reports.map(r => [r.id, r.kind]), [[scam.id, 'malware']])
  assert.deepEqual(malware.kinds, { install: 2, broken: 0, wrong_info: 0, malware: 1, copyright: 0, other: 1 })
  const byApp = await (await w.call('/api/moderation/app-reports?app=wps', { token: mod })).json() as { reports: Mine[] }
  assert.deepEqual(byApp.reports.map(r => r.id), [wps.id])

  const one = await (await w.call(`/api/moderation/app-reports/${zalo.id}`, { token: mod })).json() as { report: Mine }
  assert.match(String(one.report.log), /dpkg: error/)
  assert.equal(one.report.note, 'Cài mãi không được')

  const answer = await w.call(`/api/moderation/app-reports/${zalo.id}`, { token: mod, method: 'POST',
    body: JSON.stringify({ status: 'fixed', reply: '  Đã sửa trong App Center 1.4.1, bạn cài lại nhé. ' }) })
  assert.equal(answer.status, 200)
  const seen = (await w.mine(DEV_A)).reports[0]
  assert.deepEqual([seen.status, seen.reply], ['fixed', 'Đã sửa trong App Center 1.4.1, bạn cài lại nhé.'])
  assert.ok(seen.replied_at)
  const fixed = await (await w.call('/api/moderation/app-reports?status=fixed', { token: mod })).json() as { reports: Mine[] }
  assert.deepEqual(fixed.reports.map(r => r.id), [zalo.id])

  assert.equal((await w.call(`/api/moderation/app-reports/${zalo.id}`, { token: mod, method: 'POST',
    body: JSON.stringify({ status: 'done' }) })).status, 400)
  assert.equal((await w.call(`/api/moderation/app-reports/${'f'.repeat(32)}`, { token: mod, method: 'POST',
    body: JSON.stringify({ status: 'looking' }) })).status, 404)
})
