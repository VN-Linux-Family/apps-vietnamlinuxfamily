// Run: cd backend && npm test
// Reviews (routes/reviews.ts): the list a page at a time (newest or most helpful first) with what the signed-in member
// wrote and found helpful, writing one review per app, changing it (PUT), replying, the helpful vote, deleting.
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { Hono } from 'hono'
import { fakeD1 } from '../test-utils/fakeD1.ts'
import { signJWT } from '../lib/crypto.ts'
import reviews, { MAX_PAGE_SIZE, REPLIES_PER_DAY, REPLIES_PER_HOUR } from './reviews.ts'

type Reply = { id: string, content: string, user_display_name: string, mine: boolean }
type Review = { id: string, rating: number, title: string | null, content: string, helpful_count: number,
  created_at: string, user_display_name: string, mine: boolean, helpful: boolean, replies: Reply[], user_id?: string }
type Page = { app: { id: string, slug: string, avg_rating: number, review_count: number }, reviews: Review[],
  mine: Review | null, sort: string, page: number, limit: number, total: number, total_pages: number }

async function world() {
  const db = fakeD1()
  const env = { DB: db, JWT_SECRET: 'j'.repeat(32) }
  const app = new Hono()
  app.route('/api', reviews)
  await db.prepare("INSERT INTO categories (id, slug, name_vi, name_en) VALUES (1, 'graphics', 'Đồ họa', 'Graphics')").run()
  await db.prepare("INSERT INTO users (id, email, password_hash, salt, display_name) VALUES ('owner', 'o@example.com', '', '', 'Owner')").run()
  await db.prepare(`INSERT INTO apps (id, slug, name, short_desc, category_id, user_id)
    VALUES ('a1', 'org.gimp.GIMP', 'GIMP', 'Sửa ảnh', 1, 'owner')`).run()
  const member = async (sub: string, role = 'user') => {
    await db.prepare("INSERT OR IGNORE INTO users (id, email, password_hash, salt, display_name, role) VALUES (?, ?, '', '', ?, ?)")
      .bind(sub, `${sub}@example.com`, `Tên ${sub}`, role).run()
    return signJWT({ sub, email: `${sub}@example.com`, role, display_name: sub, tv: 0 }, env.JWT_SECRET)
  }
  const call = (path: string, init: RequestInit & { token?: string } = {}) => {
    const headers: Record<string, string> = { 'content-type': 'application/json', 'user-agent': 'CaramOS-App-Center/1.4.2' }
    if (init.token) headers.authorization = `Bearer ${init.token}`
    return app.request(path, { ...init, headers }, env)
  }
  const write = async (token: string, rating: number, content: string, appKey = 'a1') => {
    const res = await call(`/api/apps/${appKey}/reviews`, { method: 'POST', token, body: JSON.stringify({ rating, content }) })
    assert.equal(res.status, 201, await res.clone().text())
    return ((await res.json()) as { id: string }).id
  }
  const list = async (query = '', token = '', key = 'org.gimp.GIMP') => {
    const res = await call(`/api/apps/${key}/reviews${query}`, { token })
    assert.equal(res.status, 200, await res.clone().text())
    return (await res.json()) as Page
  }
  // created_at has a one-second grain: spread the reviews out so "newest" has one answer.
  const age = (id: string, minutes: number) =>
    db.prepare(`UPDATE reviews SET created_at = datetime('now', ?) WHERE id = ?`).bind(`-${minutes} minutes`, id).run()
  return { db, call, member, write, list, age }
}

test('the list: a page at a time, newest first, by slug or id; the average and the count', async () => {
  const w = await world()
  const ids: string[] = []
  for (let i = 1; i <= 12; i++) {
    const id = await w.write(await w.member(`m${i}`), (i % 5) + 1, `Đánh giá ${i}`)
    await w.age(id, 100 - i)   // m12 is the newest
    ids.push(id)
  }
  const first = await w.list()
  assert.equal(first.total, 12)
  assert.equal(first.total_pages, 2)
  assert.equal(first.reviews.length, 10)
  assert.equal(first.reviews[0].content, 'Đánh giá 12')
  assert.equal(first.reviews[0].user_display_name, 'Tên m12')
  assert.equal(first.app.id, 'a1')
  assert.equal(first.app.slug, 'org.gimp.GIMP')
  assert.equal(first.app.review_count, 12)
  assert.equal(first.mine, null)
  assert.equal(first.reviews[0].mine, false)
  assert.equal('user_id' in first.reviews[0], false, 'no user ids in the list')
  const second = await w.list('?page=2', '', 'a1')
  assert.deepEqual(second.reviews.map((r) => r.content), ['Đánh giá 2', 'Đánh giá 1'])
  const beyond = await w.list('?page=9')
  assert.deepEqual(beyond.reviews, [])
  const small = await w.list(`?limit=999`)
  assert.equal(small.limit, MAX_PAGE_SIZE)
  const odd = await w.list('?page=abc&limit=-3&sort=weird')
  assert.equal(odd.page, 1)
  assert.equal(odd.limit, 1)
  assert.equal(odd.sort, 'newest')
})

test('an app the site does not have: 404', async () => {
  const w = await world()
  const res = await w.call('/api/apps/nope/reviews')
  assert.equal(res.status, 404)
})

test('most helpful first, and what the member wrote and found helpful', async () => {
  const w = await world()
  const a = await w.member('alice')
  const b = await w.member('bob')
  const c = await w.member('carol')
  const ra = await w.write(a, 5, 'Rất tốt')
  const rb = await w.write(b, 2, 'Hay bị treo')
  await w.age(ra, 10)
  for (const token of [a, c]) {
    const res = await w.call(`/api/reviews/${rb}/helpful`, { method: 'POST', token })
    assert.equal(res.status, 200)
  }
  const helpful = await w.list('?sort=helpful', a)
  assert.deepEqual(helpful.reviews.map((r) => r.id), [rb, ra])
  assert.equal(helpful.reviews[0].helpful_count, 2)
  assert.equal(helpful.reviews[0].helpful, true, 'alice found bob\'s helpful')
  assert.equal(helpful.reviews[1].mine, true)
  assert.equal(helpful.mine?.id, ra)
  // The member's own review comes at the top even when it is on another page.
  const one = await w.list('?limit=1', a)
  assert.equal(one.reviews[0].id, rb)
  assert.equal(one.mine?.id, ra)
  // Anonymous: nobody's, nothing voted.
  const anon = await w.list('?sort=helpful')
  assert.equal(anon.reviews[0].helpful, false)
  assert.equal(anon.reviews.some((r) => r.mine), false)
  // A token that does not check out reads like a visitor.
  const bad = await w.list('', 'not-a-token')
  assert.equal(bad.mine, null)
})

test('replies come with their review, oldest first, and say which are the member\'s', async () => {
  const w = await world()
  const a = await w.member('alice')
  const b = await w.member('bob')
  const r = await w.write(a, 4, 'Ổn')
  for (const [token, content] of [[b, 'Bạn dùng bản nào?'], [a, 'Bản 2.10']] as const) {
    const res = await w.call(`/api/reviews/${r}/reply`, { method: 'POST', token, body: JSON.stringify({ content }) })
    assert.equal(res.status, 201)
    await w.db.prepare("UPDATE review_replies SET created_at = datetime('now', ?) WHERE content = ?")
      .bind(content === 'Bạn dùng bản nào?' ? '-2 minutes' : '-1 minutes', content).run()
  }
  const page = await w.list('', b)
  assert.deepEqual(page.reviews[0].replies.map((x) => [x.content, x.user_display_name, x.mine]),
    [['Bạn dùng bản nào?', 'Tên bob', true], ['Bản 2.10', 'Tên alice', false]])
})

test('editing: own review only, the same limits as writing, the average follows', async () => {
  const w = await world()
  const a = await w.member('alice')
  const b = await w.member('bob')
  const ra = await w.write(a, 5, 'Rất tốt')
  await w.write(b, 3, 'Tạm')
  assert.equal((await w.list()).app.avg_rating, 4)

  const again = await w.call('/api/apps/a1/reviews', { method: 'POST', token: a, body: JSON.stringify({ rating: 1, content: 'x' }) })
  assert.equal(again.status, 409, 'one review per member and app')

  const put = (token: string, body: unknown, id = ra) =>
    w.call(`/api/reviews/${id}`, { method: 'PUT', token, body: JSON.stringify(body) })
  assert.equal((await put(a, { rating: 1, content: 'Bản mới hỏng rồi' })).status, 200)
  const after = await w.list('', a)
  assert.equal(after.mine?.rating, 1)
  assert.equal(after.mine?.content, 'Bản mới hỏng rồi')
  assert.equal(after.app.avg_rating, 2)
  assert.equal(after.app.review_count, 2)

  assert.equal((await put(b, { rating: 5, content: 'Không phải của tôi' })).status, 403)
  assert.equal((await put('', { rating: 5, content: 'x' })).status, 401)
  assert.equal((await put(a, { rating: 6, content: 'x' })).status, 400)
  assert.equal((await put(a, { rating: 3, content: '' })).status, 400)
  assert.equal((await put(a, { rating: 3, content: 'x'.repeat(2001) })).status, 400)
  assert.equal((await put(a, { rating: 3, content: 'ok' }, 'missing')).status, 404)
  assert.equal((await w.list()).reviews.find((r) => r.id === ra)?.rating, 1, 'refused edits changed nothing')
})

test('deleting the own review takes it out of the list and the average', async () => {
  const w = await world()
  const a = await w.member('alice')
  const b = await w.member('bob')
  const ra = await w.write(a, 1, 'Tệ')
  await w.write(b, 5, 'Tốt')
  assert.equal((await w.call(`/api/reviews/${ra}`, { method: 'DELETE', token: b })).status, 403)
  assert.equal((await w.call(`/api/reviews/${ra}`, { method: 'DELETE', token: a })).status, 200)
  const page = await w.list('', a)
  assert.equal(page.total, 1)
  assert.equal(page.mine, null)
  assert.equal(page.app.avg_rating, 5)
  assert.equal(page.app.review_count, 1)
})

test('signed out, writing, replying and voting are refused', async () => {
  const w = await world()
  const a = await w.member('alice')
  const r = await w.write(a, 4, 'Ổn')
  const anon = [
    w.call('/api/apps/a1/reviews', { method: 'POST', body: JSON.stringify({ rating: 5, content: 'x' }) }),
    w.call(`/api/reviews/${r}/reply`, { method: 'POST', body: JSON.stringify({ content: 'x' }) }),
    w.call(`/api/reviews/${r}/helpful`, { method: 'POST' }),
    w.call(`/api/reviews/${r}`, { method: 'DELETE' }),
  ]
  for (const res of await Promise.all(anon)) assert.equal(res.status, 401)
})

test('replies: at most REPLIES_PER_HOUR an hour and REPLIES_PER_DAY a day per member; refused ones do not count', async () => {
  const w = await world()
  const a = await w.member('alice')
  const b = await w.member('bob')
  const r = await w.write(a, 4, 'Ổn')
  const reply = (token: string, content = 'Cảm ơn') =>
    w.call(`/api/reviews/${r}/reply`, { method: 'POST', token, body: JSON.stringify({ content }) })

  for (let i = 0; i < REPLIES_PER_HOUR; i++) assert.equal((await reply(b, `Trả lời ${i}`)).status, 201)
  const refused = await reply(b)
  assert.equal(refused.status, 429)
  assert.equal(((await refused.json()) as { code: string }).code, 'rate_limited')
  assert.equal((await reply(b, '')).status, 400, 'a bad reply is still a 400')
  assert.equal((await reply(a)).status, 201, 'another member is not held back')
  const listed = await w.list()
  assert.equal(listed.reviews[0].replies.length, REPLIES_PER_HOUR + 1, 'the refused replies are not stored')

  // An hour later the hourly limit is free again, up to the daily one.
  await w.db.prepare(`UPDATE review_replies SET created_at = datetime('now', '-61 minutes') WHERE user_id = 'bob'`).run()
  let more = 0
  while ((await reply(b)).status === 201) more++
  assert.equal(more, Math.min(REPLIES_PER_HOUR, REPLIES_PER_DAY - REPLIES_PER_HOUR))
  // A day later everything is free again.
  await w.db.prepare(`UPDATE review_replies SET created_at = datetime('now', '-25 hours') WHERE user_id = 'bob'`).run()
  assert.equal((await reply(b)).status, 201)
})

test('replies: the daily limit holds when they are spread over the day', async () => {
  const w = await world()
  const a = await w.member('alice')
  const b = await w.member('bob')
  const r = await w.write(a, 4, 'Ổn')
  for (let i = 0; i < REPLIES_PER_DAY; i++) {
    await w.db.prepare(`INSERT INTO review_replies (id, review_id, user_id, content, created_at)
      VALUES (?, ?, 'bob', 'cũ', datetime('now', '-2 hours'))`).bind(`old${i}`, r).run()
  }
  const res = await w.call(`/api/reviews/${r}/reply`, { method: 'POST', token: b, body: JSON.stringify({ content: 'x' }) })
  assert.equal(res.status, 429)
})

test('replies: admins and moderators have no limit', async () => {
  const w = await world()
  const a = await w.member('alice')
  const r = await w.write(a, 4, 'Ổn')
  for (const role of ['moderator', 'admin']) {
    const token = await w.member(role, role)
    for (let i = 0; i <= REPLIES_PER_HOUR; i++) {
      const res = await w.call(`/api/reviews/${r}/reply`, { method: 'POST', token, body: JSON.stringify({ content: `${role} ${i}` }) })
      assert.equal(res.status, 201, role)
    }
  }
})
