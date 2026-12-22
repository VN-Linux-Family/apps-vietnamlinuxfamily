// "Cộng đồng giúp tìm": the comments on a request, and what a member helped with. The lists and the comments are read
// from static files in R2, never from here (lib/helpFiles.ts); a request's suggestions go through
// POST /api/installers/requests/:id/suggest.
//   GET    /api/help/:id                   one request, for a page opened by its address when the list does not hold it
//   GET    /api/help/mine                  signed in: the requests the member suggested an app for or commented on, with
//                                          what became of them, newest first -> { me, helped }
//   POST   /api/help/:id/comments          { content } -> { id, me, comments }: the request's comments with the new one.
//                                          A verified email; COMMENTS_PER_HOUR and COMMENTS_PER_DAY per member
//   DELETE /api/help/comments/:id          the member's own (moderators: any) -> { me, comments }
//   POST   /api/help/comments/:id/report   one per member; HOLD_AT of them take the comment off until a moderator looks
import { Hono } from 'hono'
import { z } from 'zod'
import { cachedJson, cleanBlock, marks, newId } from '../lib/http.ts'
import { stateOf } from '../lib/appRequests.ts'
import { authorKey, buildRequest, refreshHelpLater, writeThread } from '../lib/helpFiles.ts'
import { requireAuth, requireVerified } from '../middleware/auth.ts'
import type { Env } from '../types.ts'

const help = new Hono<{ Bindings: Env }>()
type Row = Record<string, any>

export const COMMENT_MAX = 2000
export const COMMENTS_PER_HOUR = 10
export const COMMENTS_PER_DAY = 30
export const REPORTS_PER_DAY = 20
export const HOLD_AT = 3
const MAX_HELPED = 50
const ID = /^[0-9a-f]{32}$/

const moderates = (user: { role: string }) => user.role === 'admin' || user.role === 'moderator'

// --- What the member helped with ---
// Each request once: the apps they suggested for it, how many comments they wrote, and its answer. The App Center keeps
// it on the computer and asks again after an hour or a change of its own; never cached here (cachedJson: signed in).
help.get('/mine', requireAuth, (c) => cachedJson(c, 0, async () => {
  const me = c.get('user').sub
  const db = c.env.DB
  const [suggested, commented] = await Promise.all([
    db.prepare(`SELECT r.id, p.name AS app_name, a.created_at AS at FROM alternatives a
        JOIN help_requests r ON r.software_id = a.software_id JOIN apps p ON p.id = a.app_id
        WHERE a.created_by = ? AND a.status = 'visible' ORDER BY a.created_at DESC LIMIT ?`).bind(me, MAX_HELPED).all<Row>(),
    db.prepare(`SELECT request_id AS id, COUNT(*) AS n, MAX(created_at) AS at FROM help_comments
        WHERE user_id = ? AND status = 'visible' GROUP BY request_id ORDER BY at DESC LIMIT ?`).bind(me, MAX_HELPED).all<Row>(),
  ])
  const mine = new Map<string, { at: string, suggested: string[], comments: number }>()
  const of = (id: string, at: string) => {
    const seen = mine.get(id)
    if (seen) {
      if (at > seen.at) seen.at = at
      return seen
    }
    const fresh = { at, suggested: [] as string[], comments: 0 }
    mine.set(id, fresh)
    return fresh
  }
  for (const r of suggested.results) of(r.id, r.at).suggested.push(r.app_name)
  for (const r of commented.results) of(r.id, r.at).comments = r.n
  const ids = [...mine.keys()].sort((a, b) => (mine.get(a)!.at < mine.get(b)!.at ? 1 : -1)).slice(0, MAX_HELPED)
  const rows = ids.length
    ? await db.prepare(`SELECT id, kind, status, outcome, app_id, product_name, file_name FROM help_requests
        WHERE id IN (${marks(ids)}) AND status IN ('open', 'resolved')`).bind(...ids).all<Row>()
    : { results: [] as Row[] }
  const byId = new Map(rows.results.map(r => [r.id as string, r]))
  return {
    me: await authorKey(me),
    helped: ids.filter(id => byId.has(id)).map(id => {
      const r = byId.get(id)!
      return {
        id, kind: r.kind === 'app' ? 'app' : 'windows', name: r.product_name || r.file_name,
        state: r.kind === 'app' ? stateOf(r as any) : r.status === 'resolved' ? 'found' : 'searching',
        ...mine.get(id)!,
      }
    }),
  }
}))

// --- One request ---
help.get('/:id', (c) => cachedJson(c, 60, async () => {
  const id = c.req.param('id')
  return ID.test(id) ? buildRequest(c.env.DB, id) : null
}))

// --- Write a comment ---
help.post('/:id/comments', requireAuth, requireVerified, async (c) => {
  const id = c.req.param('id')
  const user = c.get('user')
  const db = c.env.DB
  const parsed = z.object({ content: z.string().max(COMMENT_MAX * 2) }).safeParse(await c.req.json().catch(() => null))
  const content = parsed.success ? cleanBlock(parsed.data.content, COMMENT_MAX + 1) : ''
  if (content.length < 2 || content.length > COMMENT_MAX) return c.json({ error: 'Invalid input' }, 400)
  const request = ID.test(id)
    ? await db.prepare(`SELECT id FROM help_requests WHERE id = ? AND status IN ('open', 'resolved')`).bind(id).first<Row>()
    : null
  if (!request) return c.json({ error: 'Request not found' }, 404)
  // Deleted comments count too, so deleting does not reset the limit.
  const written = await db.prepare(`SELECT COUNT(*) AS day, COALESCE(SUM(created_at > datetime('now', '-1 hour')), 0) AS hour,
      COALESCE(SUM(request_id = ? AND content = ? AND status = 'visible'), 0) AS same
    FROM help_comments WHERE user_id = ? AND created_at > datetime('now', '-1 day')`)
    .bind(id, content, user.sub).first<{ day: number, hour: number, same: number }>()
  if (written?.same) return c.json({ error: 'Already said', code: 'duplicate' }, 409)
  if (!moderates(user) && ((written?.hour || 0) >= COMMENTS_PER_HOUR || (written?.day || 0) >= COMMENTS_PER_DAY)) {
    return c.json({ error: 'Too many comments, try later', code: 'rate_limited' }, 429)
  }
  const commentId = newId()
  await db.batch([
    db.prepare('INSERT INTO help_comments (id, request_id, user_id, content) VALUES (?, ?, ?, ?)').bind(commentId, id, user.sub, content),
    recount(db, id),
  ])
  return c.json({ id: commentId, ...(await changed(c, id)) }, 201)
})

// --- Delete a comment ---
help.delete('/comments/:id', requireAuth, async (c) => {
  const user = c.get('user')
  const db = c.env.DB
  const comment = await db.prepare(`SELECT id, request_id, user_id FROM help_comments WHERE id = ? AND status <> 'hidden'`)
    .bind(c.req.param('id')).first<Row>()
  if (!comment) return c.json({ error: 'Comment not found' }, 404)
  if (comment.user_id !== user.sub && !moderates(user)) return c.json({ error: 'Not authorized' }, 403)
  await setStatus(db, comment, 'hidden')
  return c.json(await changed(c, comment.request_id))
})

// --- Report a comment ---
help.post('/comments/:id/report', requireAuth, requireVerified, async (c) => {
  const user = c.get('user')
  const db = c.env.DB
  const comment = await db.prepare(`SELECT id, request_id, user_id, report_count FROM help_comments WHERE id = ? AND status = 'visible'`)
    .bind(c.req.param('id')).first<Row>()
  if (!comment) return c.json({ error: 'Comment not found' }, 404)
  if (comment.user_id === user.sub) return c.json({ error: 'Your own comment' }, 400)
  const today = await db.prepare(`SELECT COUNT(*) AS n FROM help_comment_reports WHERE user_id = ? AND created_at > datetime('now', '-1 day')`)
    .bind(user.sub).first<{ n: number }>()
  if ((today?.n || 0) >= REPORTS_PER_DAY) return c.json({ error: 'Too many reports, try later', code: 'rate_limited' }, 429)
  const added = await db.prepare('INSERT OR IGNORE INTO help_comment_reports (comment_id, user_id) VALUES (?, ?)')
    .bind(comment.id, user.sub).run()
  if (added.meta.changes) {
    // Added to, not counted: a moderator who keeps the comment sets it back to 0, and it takes HOLD_AT new members then.
    await db.prepare('UPDATE help_comments SET report_count = report_count + 1 WHERE id = ?').bind(comment.id).run()
    if (comment.report_count + 1 >= HOLD_AT) {
      await setStatus(db, comment, 'held')
      await changed(c, comment.request_id)
    }
  }
  return c.json({ reported: true })
})

function recount(db: D1Database, requestId: string) {
  return db.prepare(`UPDATE help_requests SET comments_changed_at = datetime('now'),
      comment_count = (SELECT COUNT(*) FROM help_comments WHERE request_id = ? AND status = 'visible') WHERE id = ?`)
    .bind(requestId, requestId)
}

// Also for moderation (routes/moderation.ts).
export async function setStatus(db: D1Database, comment: Row, status: 'visible' | 'held' | 'hidden'): Promise<void> {
  await db.batch([
    db.prepare('UPDATE help_comments SET status = ? WHERE id = ?').bind(status, comment.id),
    recount(db, comment.request_id),
  ])
}

// The request's comments changed: its file, then the list's count once the answer is sent.
async function changed(c: any, requestId: string) {
  const thread = await writeThread(c.env, requestId)
  refreshHelpLater(c.env, c.executionCtx)
  return { me: await authorKey(c.get('user').sub), comments: thread.comments }
}

export default help
