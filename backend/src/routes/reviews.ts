// Reviews routes: list, create, edit, reply, helpful, delete
//   GET    /api/apps/:id/reviews?sort=newest|helpful&page=1&limit=10
//          :id is the app's id or its slug. A page of reviews with their replies, newest first or most helpful first,
//          and the app's average and count. Signed in (optional), each review and reply says whether it is the
//          member's own (mine) and whether the member found it helpful (helpful), and `mine` at the top is the
//          member's own review of the app wherever it is in the list (the CaramOS App Center's "Sửa đánh giá").
//   POST   /api/apps/:id/reviews       { rating, title?, content }   one review per member and app (409 after that)
//   PUT    /api/reviews/:id            { rating, title?, content }   the member's own review, changed
//   POST   /api/reviews/:id/reply      { content }   at most REPLIES_PER_HOUR an hour and REPLIES_PER_DAY a day per
//                                       member (429 rate_limited); admins and moderators have no limit
//   POST   /api/reviews/:id/helpful    toggles the member's vote
//   DELETE /api/reviews/:id            the member's own review (admins: any)
import { Hono } from 'hono'
import { z } from 'zod'
import { optionalAuth, requireAuth } from '../middleware/auth.ts'
import type { Env } from '../types.ts'
import { cachedJson, forgetCached, marks } from '../lib/http.ts'

const reviews = new Hono<{ Bindings: Env }>()

export const PAGE_SIZE = 10
export const MAX_PAGE_SIZE = 20
// Replies a member can write: one review per app keeps reviews in check, and these keep replies in check. Like the
// limit on "Báo cáo app", only replies that went in count (the member's rows of the last hour and day, idx_replies_user
// in migrations/0012), so a refused one uses up nothing.
export const REPLIES_PER_HOUR = 10
export const REPLIES_PER_DAY = 30

type Row = Record<string, any>

function wholeNumber(value: string | undefined, fallback: number, low: number, high: number): number {
  const n = Number.parseInt(value ?? '', 10)
  return Number.isFinite(n) ? Math.min(high, Math.max(low, n)) : fallback
}

// A review as the list gives it: no user ids, only whether it is the member's own.
function shown(review: Row, me: string | null, voted: Set<string>, replies: Row[]) {
  return {
    id: review.id,
    rating: review.rating,
    title: review.title,
    content: review.content,
    helpful_count: review.helpful_count,
    created_at: review.created_at,
    user_display_name: review.user_display_name,
    mine: me !== null && review.user_id === me,
    helpful: voted.has(review.id),
    replies: replies.map((reply) => ({
      id: reply.id,
      content: reply.content,
      created_at: reply.created_at,
      user_display_name: reply.user_display_name,
      mine: me !== null && reply.user_id === me,
    })),
  }
}

// --- List Reviews (a page) ---
// Kept in Cloudflare's edge cache for 1 min for visitors who are not signed in (cachedJson); the App Center and members
// always get fresh answers.
reviews.get('/apps/:id/reviews', optionalAuth, (c) => cachedJson(c, 60, async () => {
  const key = c.req.param('id')
  const db = c.env.DB
  const app = await db.prepare('SELECT id, slug, avg_rating, review_count FROM apps WHERE id = ? OR slug = ? LIMIT 1')
    .bind(key, key).first<Row>()
  if (!app) return null
  const me = c.get('user')?.sub ?? null
  const sort = c.req.query('sort') === 'helpful' ? 'helpful' : 'newest'
  const limit = wholeNumber(c.req.query('limit'), PAGE_SIZE, 1, MAX_PAGE_SIZE)
  const page = wholeNumber(c.req.query('page'), 1, 1, 100000)
  const order = sort === 'helpful' ? 'r.helpful_count DESC, r.created_at DESC, r.id' : 'r.created_at DESC, r.id'
  const select = `SELECT r.id, r.user_id, r.rating, r.title, r.content, r.helpful_count, r.created_at,
      u.display_name AS user_display_name
    FROM reviews r JOIN users u ON r.user_id = u.id`

  const [counted, listed, own] = await Promise.all([
    db.prepare('SELECT COUNT(*) AS n FROM reviews WHERE app_id = ?').bind(app.id).first<{ n: number }>(),
    db.prepare(`${select} WHERE r.app_id = ? ORDER BY ${order} LIMIT ? OFFSET ?`)
      .bind(app.id, limit, (page - 1) * limit).all<Row>(),
    me ? db.prepare(`${select} WHERE r.app_id = ? AND r.user_id = ?`).bind(app.id, me).first<Row>() : null,
  ])
  const rows = listed.results || []
  const ids = [...new Set([...rows.map((r) => r.id), ...(own ? [own.id] : [])])]
  const [replies, votes] = ids.length ? await Promise.all([
    db.prepare(`SELECT rr.id, rr.review_id, rr.user_id, rr.content, rr.created_at, u.display_name AS user_display_name
      FROM review_replies rr JOIN users u ON rr.user_id = u.id
      WHERE rr.review_id IN (${marks(ids)}) ORDER BY rr.created_at ASC, rr.id`).bind(...ids).all<Row>(),
    me ? db.prepare(`SELECT review_id FROM review_helpful WHERE user_id = ? AND review_id IN (${marks(ids)})`)
      .bind(me, ...ids).all<Row>() : { results: [] as Row[] },
  ]) : [{ results: [] as Row[] }, { results: [] as Row[] }]
  const byReview = new Map<string, Row[]>()
  for (const reply of replies.results || []) {
    const list = byReview.get(reply.review_id) ?? []
    list.push(reply)
    byReview.set(reply.review_id, list)
  }
  const voted = new Set((votes.results || []).map((v) => v.review_id as string))
  const total = counted?.n || 0
  return {
    app: { id: app.id, slug: app.slug, avg_rating: app.avg_rating, review_count: app.review_count },
    reviews: rows.map((r) => shown(r, me, voted, byReview.get(r.id) ?? [])),
    mine: own ? shown(own, me, voted, byReview.get(own.id) ?? []) : null,
    sort,
    page,
    limit,
    total,
    total_pages: Math.ceil(total / limit),
  }
}))

// --- Create Review ---
const createReviewSchema = z.object({
  rating: z.number().int().min(1).max(5),
  title: z.string().max(100).optional(),
  content: z.string().min(1).max(2000),
})

reviews.post('/apps/:id/reviews', requireAuth, async (c) => {
  const appId = c.req.param('id')
  const user = c.get('user')

  const body = await c.req.json().catch(() => null)
  const parsed = createReviewSchema.safeParse(body)
  if (!parsed.success) return c.json({ error: 'Invalid input', details: parsed.error.flatten() }, 400)
  const { rating, title, content } = parsed.data

  // Check app exists
  const app = await c.env.DB.prepare('SELECT id, slug FROM apps WHERE id = ?').bind(appId).first()
  if (!app) return c.json({ error: 'App not found' }, 404)

  // Check unique review per user per app
  const existing = await c.env.DB.prepare(
    'SELECT id FROM reviews WHERE app_id = ? AND user_id = ?'
  ).bind(appId, user.sub).first()
  if (existing) return c.json({ error: 'You already reviewed this app' }, 409)

  const id = crypto.randomUUID().replace(/-/g, '')
  await c.env.DB.prepare(
    'INSERT INTO reviews (id, app_id, user_id, rating, title, content) VALUES (?, ?, ?, ?, ?, ?)'
  ).bind(id, appId, user.sub, rating, title || null, content).run()

  // Update app avg_rating and review_count
  await c.env.DB.prepare(`
    UPDATE apps SET
      review_count = (SELECT COUNT(*) FROM reviews WHERE app_id = ?),
      avg_rating = (SELECT ROUND(AVG(rating), 1) FROM reviews WHERE app_id = ?),
      updated_at = datetime('now')
    WHERE id = ?
  `).bind(appId, appId, appId).run()

  // Invalidate cache
  await forgetCached(c, `/api/apps/${encodeURIComponent((app as any).slug)}`)

  return c.json({ id, message: 'Review created' }, 201)
})

// --- Edit Review ---
// The member's own review only; one review per member and app, so this is how a member changes their mind.
reviews.put('/reviews/:id', requireAuth, async (c) => {
  const reviewId = c.req.param('id')
  const user = c.get('user')

  const body = await c.req.json().catch(() => null)
  const parsed = createReviewSchema.safeParse(body)
  if (!parsed.success) return c.json({ error: 'Invalid input', details: parsed.error.flatten() }, 400)
  const { rating, title, content } = parsed.data

  const review = await c.env.DB.prepare('SELECT id, user_id, app_id FROM reviews WHERE id = ?').bind(reviewId).first<Row>()
  if (!review) return c.json({ error: 'Review not found' }, 404)
  if (review.user_id !== user.sub) return c.json({ error: 'Not authorized' }, 403)

  await c.env.DB.prepare('UPDATE reviews SET rating = ?, title = ?, content = ? WHERE id = ?')
    .bind(rating, title || null, content, reviewId).run()
  const appId = review.app_id
  await c.env.DB.prepare(`
    UPDATE apps SET
      avg_rating = COALESCE((SELECT ROUND(AVG(rating), 1) FROM reviews WHERE app_id = ?), 0),
      updated_at = datetime('now')
    WHERE id = ?
  `).bind(appId, appId).run()

  const app = await c.env.DB.prepare('SELECT slug FROM apps WHERE id = ?').bind(appId).first<Row>()
  if (app) await forgetCached(c, `/api/apps/${encodeURIComponent(app.slug)}`)

  return c.json({ id: reviewId, message: 'Review updated' })
})

// --- Reply to Review ---
const replySchema = z.object({
  content: z.string().min(1).max(1000),
})

reviews.post('/reviews/:id/reply', requireAuth, async (c) => {
  const reviewId = c.req.param('id')
  const user = c.get('user')

  const body = await c.req.json().catch(() => null)
  const parsed = replySchema.safeParse(body)
  if (!parsed.success) return c.json({ error: 'Invalid input' }, 400)

  // Check review exists
  const review = await c.env.DB.prepare('SELECT id, app_id FROM reviews WHERE id = ?').bind(reviewId).first()
  if (!review) return c.json({ error: 'Review not found' }, 404)

  if (user.role !== 'admin' && user.role !== 'moderator') {
    const written = await c.env.DB.prepare(`SELECT COUNT(*) AS day,
        COALESCE(SUM(created_at > datetime('now', '-1 hour')), 0) AS hour
      FROM review_replies WHERE user_id = ? AND created_at > datetime('now', '-1 day')`)
      .bind(user.sub).first<{ day: number, hour: number }>()
    if ((written?.hour || 0) >= REPLIES_PER_HOUR || (written?.day || 0) >= REPLIES_PER_DAY) {
      return c.json({ error: 'Too many replies, try later', code: 'rate_limited' }, 429)
    }
  }

  const id = crypto.randomUUID().replace(/-/g, '')
  await c.env.DB.prepare(
    'INSERT INTO review_replies (id, review_id, user_id, content) VALUES (?, ?, ?, ?)'
  ).bind(id, reviewId, user.sub, parsed.data.content).run()

  // Invalidate cache for the app
  const app = await c.env.DB.prepare('SELECT slug FROM apps WHERE id = ?').bind((review as any).app_id).first()
  if (app) await forgetCached(c, `/api/apps/${encodeURIComponent((app as any).slug)}`)

  return c.json({ id, message: 'Reply created' }, 201)
})

// --- Toggle Helpful ---
reviews.post('/reviews/:id/helpful', requireAuth, async (c) => {
  const reviewId = c.req.param('id')
  const user = c.get('user')

  const review = await c.env.DB.prepare('SELECT id, app_id FROM reviews WHERE id = ?').bind(reviewId).first()
  if (!review) return c.json({ error: 'Review not found' }, 404)

  // Check if already voted
  const existing = await c.env.DB.prepare(
    'SELECT review_id FROM review_helpful WHERE review_id = ? AND user_id = ?'
  ).bind(reviewId, user.sub).first()

  if (existing) {
    // Remove vote
    await c.env.DB.prepare('DELETE FROM review_helpful WHERE review_id = ? AND user_id = ?')
      .bind(reviewId, user.sub).run()
    await c.env.DB.prepare(
      'UPDATE reviews SET helpful_count = MAX(0, helpful_count - 1) WHERE id = ?'
    ).bind(reviewId).run()
    // Invalidate cache
    const app = await c.env.DB.prepare('SELECT slug FROM apps WHERE id = ?').bind((review as any).app_id).first()
    if (app) await forgetCached(c, `/api/apps/${encodeURIComponent((app as any).slug)}`)
    return c.json({ message: 'Helpful removed', helpful: false })
  } else {
    // Add vote
    await c.env.DB.prepare('INSERT INTO review_helpful (review_id, user_id) VALUES (?, ?)')
      .bind(reviewId, user.sub).run()
    await c.env.DB.prepare('UPDATE reviews SET helpful_count = helpful_count + 1 WHERE id = ?')
      .bind(reviewId).run()
    // Invalidate cache
    const app = await c.env.DB.prepare('SELECT slug FROM apps WHERE id = ?').bind((review as any).app_id).first()
    if (app) await forgetCached(c, `/api/apps/${encodeURIComponent((app as any).slug)}`)
    return c.json({ message: 'Helpful added', helpful: true })
  }
})

// --- Delete Review ---
reviews.delete('/reviews/:id', requireAuth, async (c) => {
  const reviewId = c.req.param('id')
  const user = c.get('user')

  const review = await c.env.DB.prepare(
    'SELECT id, user_id, app_id FROM reviews WHERE id = ?'
  ).bind(reviewId).first()
  if (!review) return c.json({ error: 'Review not found' }, 404)

  if ((review as any).user_id !== user.sub && user.role !== 'admin') {
    return c.json({ error: 'Not authorized' }, 403)
  }

  await c.env.DB.prepare('DELETE FROM reviews WHERE id = ?').bind(reviewId).run()

  // Update app stats
  const appId = (review as any).app_id
  await c.env.DB.prepare(`
    UPDATE apps SET
      review_count = (SELECT COUNT(*) FROM reviews WHERE app_id = ?),
      avg_rating = COALESCE((SELECT ROUND(AVG(rating), 1) FROM reviews WHERE app_id = ?), 0),
      updated_at = datetime('now')
    WHERE id = ?
  `).bind(appId, appId, appId).run()

  const app = await c.env.DB.prepare('SELECT slug FROM apps WHERE id = ?').bind(appId).first()
  if (app) await forgetCached(c, `/api/apps/${encodeURIComponent((app as any).slug)}`)

  return c.json({ message: 'Review deleted' })
})

export default reviews
