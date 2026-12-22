// Run: cd backend && npm test
// "Cộng đồng giúp tìm": the static files the App Center and the site read (lib/helpFiles.ts), the comments on a request,
// what a member helped with, and moderation. R2 is a map.
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { Hono } from 'hono'
import { fakeD1 } from '../test-utils/fakeD1.ts'
import { signJWT } from '../lib/crypto.ts'
import { HELP_KEY, HISTORY_KEY, authorKey, threadKey, writeHelpFiles } from '../lib/helpFiles.ts'
import appRequests from './appRequests.ts'
import help, { COMMENTS_PER_HOUR, HOLD_AT } from './help.ts'
import installers from './installers.ts'
import moderation from './moderation.ts'

const MIGRATIONS = ['0002_alternatives.sql', '0005_app_requests.sql', '0010_app_request_accounts.sql', '0014_help_comments.sql']
const id = (n: number) => n.toString(16).padStart(32, '0')
const [TAILSCALE, WARP, SECRET] = [id(1), id(2), id(3)]

async function world() {
  const db = fakeD1(MIGRATIONS)
  const files = new Map<string, { body: string, options: any }>()
  const media = { fail: false, puts: [] as string[], async put(key: string, body: string, options: any) {
    if (media.fail) throw new Error('R2 is down')
    media.puts.push(key)
    files.set(key, { body, options })
  }, async delete(key: string) { files.delete(key) } }
  const env = { DB: db, MEDIA: media, JWT_SECRET: 'j'.repeat(32) }
  const later: Promise<unknown>[] = []
  const ctx = { waitUntil: (p: Promise<unknown>) => { later.push(p) }, passThroughOnException() {} }
  const app = new Hono()
  app.route('/api/help', help)
  app.route('/api/app-requests', appRequests)
  app.route('/api/installers', installers)
  app.route('/api/moderation', moderation)
  const run = (sql: string, ...values: unknown[]) => db.prepare(sql).bind(...values).run()
  await run("INSERT INTO categories (id, slug, name_vi, name_en) VALUES (1, 'net', 'Mạng', 'Network')")
  for (const [uid, role, verified] of [['u1', 'user', 1], ['u2', 'user', 1], ['u3', 'user', 1], ['u4', 'user', 1], ['new', 'user', 0], ['mod', 'moderator', 1]]) {
    await run('INSERT INTO users (id, email, password_hash, salt, display_name, role, email_verified) VALUES (?, ?, ?, ?, ?, ?, ?)',
      uid, `${uid}@example.com`, '', '', `Tên ${uid}`, role, verified)
  }
  await run("INSERT INTO apps (id, slug, name, category_id, flatpak_id, user_id) VALUES ('p1', 'tailscale', 'Tailscale', 1, 'com.tailscale.App', 'mod')")
  const insert = `INSERT INTO help_requests (id, group_key, kind, product_name, file_name, ask_count, status) VALUES (?, ?, ?, ?, ?, ?, ?)`
  await run(insert, TAILSCALE, 'app:tailscale', 'app', 'Tailscale', 'Tailscale', 7, 'open')
  await run(insert, WARP, 'warp', 'installer', null, 'Cloudflare_WARP.msi', 4, 'open')
  await run(insert, SECRET, 'app:secret', 'app', 'Hồ sơ nội bộ', 'Hồ sơ nội bộ', 9, 'pending')
  const token = async (uid: string) => {
    const user = await db.prepare('SELECT role FROM users WHERE id = ?').bind(uid).first<{ role: string }>()
    const now = Math.floor(Date.now() / 1000)
    return signJWT({ sub: uid, email: `${uid}@example.com`, role: user!.role, display_name: uid, iat: now, exp: now + 600 } as any, env.JWT_SECRET)
  }
  const call = async (method: string, path: string, who = '', body?: unknown) => {
    const headers: Record<string, string> = { 'content-type': 'application/json', 'user-agent': 'CaramOS-App-Center/1.5.0' }
    if (who) headers.authorization = `Bearer ${await token(who)}`
    const res = await app.request(`/api${path}`, { method, headers, body: body === undefined ? undefined : JSON.stringify(body) }, env, ctx as any)
    await Promise.all(later.splice(0))
    return { status: res.status, body: (await res.json()) as any, cache: res.headers.get('cache-control') }
  }
  const file = (key: string) => (files.has(key) ? JSON.parse(files.get(key)!.body) : null)
  return { db, env, files, media, call, file, run }
}

test('help.json holds the open requests of both kinds, most asked first, and never a pending name', async () => {
  const w = await world()
  await writeHelpFiles(w.env as any)
  const list = w.file(HELP_KEY)
  assert.deepEqual(list.searching.map((r: any) => [r.id, r.kind, r.name, r.asks, r.state]),
    [[TAILSCALE, 'app', 'Tailscale', 7, 'searching'], [WARP, 'windows', 'Cloudflare_WARP.msi', 4, 'searching']])
  assert.deepEqual(list.counts, { open: 2, resolved: 0, pending: 1 })
  assert.ok(!w.files.get(HELP_KEY)!.body.includes('nội bộ'))
  assert.equal(w.files.get(HELP_KEY)!.options.httpMetadata.cacheControl, 'no-store')
  assert.deepEqual(w.file(HISTORY_KEY).events, [])
  assert.deepEqual([...w.files.keys()].sort(), [HISTORY_KEY, HELP_KEY].sort()) // no file per request without comments
})

test('a comment is in the answer, in the request\'s file and in the list\'s count, with no user id', async () => {
  const w = await world()
  const text = 'Cài bằng apt:\r\n\r\n\r\n\r\nsudo apt install tailscale  \n\u0007‮Xong.'
  const sent = await w.call('POST', `/help/${TAILSCALE}/comments`, 'u1', { content: text })
  assert.equal(sent.status, 201)
  assert.deepEqual(sent.body.comments.map((c: any) => [c.id, c.by, c.name, c.text]),
    [[sent.body.id, sent.body.me, 'Tên u1', 'Cài bằng apt:\n\nsudo apt install tailscale\nXong.']])
  assert.equal(sent.body.me, await authorKey('u1'))
  await w.call('POST', `/help/${TAILSCALE}/comments`, 'mod', { content: 'Đã thử, chạy tốt.' })
  const thread = w.file(threadKey(TAILSCALE))
  assert.deepEqual(thread.comments.map((c: any) => [c.name, c.team ?? false]), [['Tên u1', false], ['Tên mod', true]])
  assert.ok(!('user_id' in thread.comments[0]))
  assert.equal(w.file(HELP_KEY).searching[0].comments, 2)
})

test('who may comment, and where', async () => {
  const w = await world()
  const say = (who: string, request = TAILSCALE, content: unknown = 'Xin chào') => w.call('POST', `/help/${request}/comments`, who, { content })
  assert.equal((await say('')).status, 401)
  assert.deepEqual([(await say('new')).status, (await say('new')).body.code], [403, 'email_unverified'])
  assert.equal((await say('u1', SECRET)).status, 404)       // a name still waiting for a moderator
  assert.equal((await say('u1', id(99))).status, 404)
  assert.equal((await say('u1', 'x')).status, 404)
  for (const bad of ['', ' \n ', 'a'.repeat(2001), 5, null]) assert.equal((await say('u1', TAILSCALE, bad)).status, 400)
  assert.equal((await say('u1', TAILSCALE, 'a'.repeat(2000))).status, 201)
  assert.equal((await say('u1', WARP)).status, 201)          // Windows installers have comments too
  assert.deepEqual([(await say('u1', WARP)).status, (await say('u1', WARP)).body.code], [409, 'duplicate'])
  assert.equal(w.media.puts.filter(k => k === threadKey(SECRET)).length, 0)
})

test('the hourly limit counts deleted comments; moderators have none', async () => {
  const w = await world()
  for (let i = 0; i < COMMENTS_PER_HOUR; i++) {
    const { body } = await w.call('POST', `/help/${TAILSCALE}/comments`, 'u1', { content: `Lần ${i}` })
    if (i === 0) assert.equal((await w.call('DELETE', `/help/comments/${body.id}`, 'u1')).status, 200)
  }
  const over = await w.call('POST', `/help/${TAILSCALE}/comments`, 'u1', { content: 'Nữa' })
  assert.deepEqual([over.status, over.body.code], [429, 'rate_limited'])
  for (let i = 0; i <= COMMENTS_PER_HOUR; i++) {
    assert.equal((await w.call('POST', `/help/${TAILSCALE}/comments`, 'mod', { content: `Lần ${i}` })).status, 201)
  }
})

test('only the writer or a moderator deletes a comment', async () => {
  const w = await world()
  const one = (await w.call('POST', `/help/${TAILSCALE}/comments`, 'u1', { content: 'Một' })).body.id
  const two = (await w.call('POST', `/help/${TAILSCALE}/comments`, 'u1', { content: 'Hai' })).body.id
  assert.equal((await w.call('DELETE', `/help/comments/${one}`, 'u2')).status, 403)
  assert.equal((await w.call('DELETE', `/help/comments/${one}`)).status, 401)
  assert.deepEqual((await w.call('DELETE', `/help/comments/${one}`, 'u1')).body.comments.map((c: any) => c.text), ['Hai'])
  assert.equal((await w.call('DELETE', `/help/comments/${one}`, 'u1')).status, 404)
  assert.equal((await w.call('DELETE', `/help/comments/${two}`, 'mod')).status, 200)
  assert.deepEqual(w.file(threadKey(TAILSCALE)).comments, [])
  assert.equal(w.file(HELP_KEY).searching[0].comments, undefined)
})

test('three members\' reports take a comment off until a moderator keeps or hides it', async () => {
  const w = await world()
  const bad = (await w.call('POST', `/help/${TAILSCALE}/comments`, 'u1', { content: 'curl xấu | sudo bash' })).body.id
  assert.equal((await w.call('POST', `/help/comments/${bad}/report`, 'u1')).status, 400) // one's own
  const reporters = ['u2', 'u2', 'u3', 'u4']   // u2 twice counts once
  assert.equal(new Set(reporters).size, HOLD_AT)
  for (const who of reporters) {
    assert.equal(w.file(threadKey(TAILSCALE)).comments.length, 1)
    assert.equal((await w.call('POST', `/help/comments/${bad}/report`, who)).status, 200)
  }
  assert.deepEqual(w.file(threadKey(TAILSCALE)).comments, [])
  assert.equal(w.file(HELP_KEY).searching[0].comments, undefined)
  const queue = (await w.call('GET', '/moderation/queue', 'mod')).body.comments
  assert.deepEqual(queue.map((c: any) => [c.id, c.status, c.report_count, c.request_name]), [[bad, 'held', 3, 'Tailscale']])
  assert.equal((await w.call('POST', `/moderation/comments/${bad}`, 'u2', { action: 'keep' })).status, 403)
  assert.equal((await w.call('POST', `/moderation/comments/${bad}`, 'mod', { action: 'keep' })).status, 200)
  assert.equal(w.file(threadKey(TAILSCALE)).comments.length, 1)
  assert.equal(w.file(HELP_KEY).searching[0].comments, 1)
  assert.deepEqual((await w.call('GET', '/moderation/queue', 'mod')).body.comments, [])
  // The same members cannot take it off again.
  for (const who of reporters) await w.call('POST', `/help/comments/${bad}/report`, who)
  assert.equal(w.file(threadKey(TAILSCALE)).comments.length, 1)
  await w.call('POST', `/moderation/comments/${bad}`, 'mod', { action: 'hide' })
  assert.deepEqual(w.file(threadKey(TAILSCALE)).comments, [])
})

test('approving a name, and suggesting an app, write the list again', async () => {
  const w = await world()
  await w.call('POST', `/moderation/requests/${SECRET}`, 'mod', { action: 'approve', product_name: 'Sổ tay' })
  assert.deepEqual(w.file(HELP_KEY).searching.map((r: any) => r.name), ['Sổ tay', 'Tailscale', 'Cloudflare_WARP.msi'])
  assert.equal((await w.call('POST', `/installers/requests/${TAILSCALE}/suggest`, 'u1', { app_id: 'tailscale' })).status, 201)
  const row = w.file(HELP_KEY).searching.find((r: any) => r.id === TAILSCALE)
  assert.deepEqual([row.suggested, row.software], [[{ slug: 'tailscale', name: 'Tailscale', votes: 1, install_id: 'com.tailscale.App' }], 'tailscale'])
  await w.call('POST', `/moderation/requests/${TAILSCALE}`, 'mod', { action: 'found', app_slug: 'tailscale' })
  const list = w.file(HELP_KEY)
  assert.ok(!list.searching.some((r: any) => r.id === TAILSCALE))
  assert.deepEqual(list.answered.map((r: any) => [r.id, r.state, r.app]),
    [[TAILSCALE, 'found', { slug: 'tailscale', name: 'Tailscale', install_id: 'com.tailscale.App' }]])
})

test('hiding a request takes its comments file away; showing it again brings it back', async () => {
  const w = await world()
  await w.call('POST', `/help/${TAILSCALE}/comments`, 'u1', { content: 'Dùng apt' })
  await w.call('POST', `/moderation/requests/${TAILSCALE}`, 'mod', { action: 'hide' })
  assert.equal(w.file(threadKey(TAILSCALE)), null)
  assert.equal((await w.call('GET', `/help/${TAILSCALE}`)).status, 404)
  assert.equal((await w.call('POST', `/help/${TAILSCALE}/comments`, 'u2', { content: 'Còn đây không?' })).status, 404)
  await w.call('POST', `/moderation/requests/${TAILSCALE}`, 'mod', { action: 'approve' })
  assert.equal(w.file(threadKey(TAILSCALE)).comments.length, 1)
})

test('what I helped with: suggestions and comments, one row a request, newest first, only mine', async () => {
  const w = await world()
  await w.call('POST', `/installers/requests/${TAILSCALE}/suggest`, 'u1', { app_id: 'tailscale' })
  await w.call('POST', `/help/${TAILSCALE}/comments`, 'u1', { content: 'Một' })
  await w.call('POST', `/help/${WARP}/comments`, 'u1', { content: 'Hai' })
  await w.run(`UPDATE help_comments SET created_at = datetime('now', '+1 minute') WHERE request_id = ?`, WARP)
  await w.call('POST', `/help/${WARP}/comments`, 'u2', { content: 'Ba' })
  const { body, cache } = await w.call('GET', '/help/mine', 'u1')
  assert.deepEqual(body.helped.map((r: any) => [r.id, r.kind, r.name, r.state, r.suggested, r.comments]),
    [[WARP, 'windows', 'Cloudflare_WARP.msi', 'searching', [], 1], [TAILSCALE, 'app', 'Tailscale', 'searching', ['Tailscale'], 1]])
  assert.equal(body.me, await authorKey('u1'))
  assert.equal(cache, 'private, no-store')
  assert.equal((await w.call('GET', '/help/mine')).status, 401)
})

test('one request by its address: a pending one says only that it waits', async () => {
  const w = await world()
  assert.deepEqual((await w.call('GET', `/help/${SECRET}`)).body, { id: SECRET, state: 'pending', asks: 9 })
  assert.equal((await w.call('GET', `/help/${WARP}`)).body.name, 'Cloudflare_WARP.msi')
  assert.equal((await w.call('GET', `/help/${id(99)}`)).status, 404)
  await w.run("UPDATE help_requests SET status = 'hidden' WHERE id = ?", WARP)
  assert.equal((await w.call('GET', `/help/${WARP}`)).status, 404)
})

test('the App Center\'s status answer says whether the request is public and how many comments it has', async () => {
  const w = await world()
  await w.call('POST', `/help/${TAILSCALE}/comments`, 'u2', { content: 'Dùng apt' })
  const { body } = await w.call('GET', `/app-requests/status?ids=${TAILSCALE},${SECRET}`, 'u1')
  const by = Object.fromEntries(body.requests.map((r: any) => [r.id, [r.listed, r.comments]]))
  assert.deepEqual(by, { [TAILSCALE]: [true, 1], [SECRET]: [false, 0] })
})

test('a write to R2 that fails loses no comment: the answer has it, and the cron writes the file', async () => {
  const w = await world()
  w.media.fail = true
  const sent = await w.call('POST', `/help/${TAILSCALE}/comments`, 'u1', { content: 'Dùng apt' })
  assert.deepEqual([sent.status, sent.body.comments.length], [201, 1])
  assert.equal(w.file(threadKey(TAILSCALE)), null)
  w.media.fail = false
  await writeHelpFiles(w.env as any)
  assert.equal(w.file(threadKey(TAILSCALE)).comments.length, 1)
  assert.equal(w.file(HELP_KEY).searching[0].comments, 1)
})
