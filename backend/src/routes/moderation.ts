// Moderation for admins and moderators: free text people sent is checked before it is public.
//   GET  /api/moderation/queue                  everything waiting
//   POST /api/moderation/software/:id           { action: approve | hide, name?, vendor? }
//   POST /api/moderation/notes/:id              { action: approve | hide }
//   POST /api/moderation/requests/:id           { action: approve | hide | link, product_name?, vendor?, software_slug? }
//                                               an app request (kind app): { action: approve | hide | found | no_linux,
//                                               product_name?, app_slug? }
//   POST /api/moderation/uses/:id               { action: approve | hide }
//   POST /api/moderation/alternatives/:id       { action: hide | show | same | not_same }
//   POST /api/moderation/comments/:id           a reported comment on a request: { action: keep | hide }
// Each decision writes the public list of requests again (help.json, lib/helpFiles.ts).
import { Hono } from 'hono'
import { z } from 'zod'
import { requireAuth, requireModerator } from '../middleware/auth.ts'
import { cleanText } from '../lib/http.ts'
import { refreshHelpLater, threadKey, writeThread } from '../lib/helpFiles.ts'
import { groupKey, nameKey } from '../lib/names.ts'
import { suggestionsOf } from './appRequests.ts'
import { setStatus } from './help.ts'
import type { Env } from '../types.ts'

const moderation = new Hono<{ Bindings: Env }>()
type Row = Record<string, any>

moderation.use('*', requireAuth, requireModerator)
moderation.use('*', async (c, next) => {
  await next()
  if (c.req.method === 'POST' && c.res.ok) refreshHelpLater(c.env, c.executionCtx)
})

moderation.get('/queue', async (c) => {
  const db = c.env.DB
  const [software, names, alts, notes, requests, uses] = await Promise.all([
    db.prepare(`SELECT s.id, s.slug, s.name, s.vendor, s.created_at, c.slug AS category_slug, u.display_name AS created_by
      FROM software s LEFT JOIN categories c ON c.id = s.category_id LEFT JOIN users u ON u.id = s.created_by
      WHERE s.status = 'pending' ORDER BY s.created_at`).all<Row>(),
    db.prepare(`SELECT n.software_id, n.name FROM software_names n JOIN software s ON s.id = n.software_id
      WHERE s.status = 'pending' AND n.shown = 1 AND n.name <> s.name`).all<Row>(),
    db.prepare(`SELECT a.software_id, p.name FROM alternatives a JOIN apps p ON p.id = a.app_id JOIN software s ON s.id = a.software_id
      WHERE s.status = 'pending'`).all<Row>(),
    db.prepare(`SELECT n.id, n.content, n.created_at, u.display_name AS written_by, p.name AS app_name, s.name AS software_name, s.slug AS software_slug
      FROM alternative_notes n JOIN users u ON u.id = n.user_id JOIN alternatives a ON a.id = n.alternative_id
      JOIN apps p ON p.id = a.app_id JOIN software s ON s.id = a.software_id
      WHERE n.status = 'pending' ORDER BY n.created_at`).all<Row>(),
    db.prepare(`SELECT id, product_name, vendor, file_name, ask_count, first_asked_at, last_asked_at
      FROM help_requests WHERE kind = 'installer' AND status = 'pending' ORDER BY ask_count DESC, first_asked_at`).all<Row>(),
    db.prepare(`SELECT u.id, u.request_id, u.content, u.created_at, r.status AS request_status,
        COALESCE(r.product_name, r.file_name) AS request_name
      FROM help_request_uses u JOIN help_requests r ON r.id = u.request_id
      WHERE u.status = 'pending' AND r.status <> 'hidden' ORDER BY u.created_at`).all<Row>(),
  ])
  // App requests: a name held back (routes/appRequests.ts) is approved or hidden first; open ones are answered once the
  // app is found, or hidden when they do not belong.
  const apps = await db.prepare(`SELECT r.id, r.product_name AS name, r.status, r.ask_count, r.first_asked_at, r.last_asked_at,
      (SELECT GROUP_CONCAT(u.content, ' | ') FROM help_request_uses u WHERE u.request_id = r.id AND u.status <> 'hidden') AS notes
    FROM help_requests r WHERE r.kind = 'app' AND r.status IN ('pending', 'open')
    ORDER BY r.status = 'pending' DESC, r.ask_count DESC, r.first_asked_at`).all<Row>()
  const suggested = await suggestionsOf(db)
  // Reported comments: held ones (not shown until a decision) first.
  const comments = await db.prepare(`SELECT c.id, c.request_id, c.content, c.status, c.report_count, c.created_at,
      u.display_name AS written_by, COALESCE(r.product_name, r.file_name) AS request_name
    FROM help_comments c JOIN users u ON u.id = c.user_id JOIN help_requests r ON r.id = c.request_id
    WHERE c.report_count > 0 AND c.status IN ('visible', 'held') ORDER BY c.status = 'held' DESC, c.report_count DESC, c.created_at`).all<Row>()
  const namesOf: Record<string, string[]> = {}
  for (const n of names.results) (namesOf[n.software_id] ||= []).push(n.name)
  const appsOf: Record<string, string[]> = {}
  for (const a of alts.results) (appsOf[a.software_id] ||= []).push(a.name)
  return c.json({
    software: software.results.map(s => ({ ...s, names: namesOf[s.id] || [], apps: appsOf[s.id] || [] })),
    notes: notes.results,
    requests: requests.results,
    apps: apps.results.map(r => ({ ...r, suggested: suggested[r.id] || [] })),
    uses: uses.results,
    comments: comments.results,
  })
})

const decision = z.object({ action: z.enum(['approve', 'hide']) })

moderation.post('/software/:id', async (c) => {
  const body = z.object({
    action: z.enum(['approve', 'hide']),
    name: z.string().trim().min(2).max(80).optional(),
    vendor: z.string().trim().max(60).optional(),
  }).safeParse(await c.req.json().catch(() => null))
  if (!body.success) return c.json({ error: 'Invalid input' }, 400)
  const db = c.env.DB
  const software = await db.prepare('SELECT id, name FROM software WHERE id = ?').bind(c.req.param('id')).first<Row>()
  if (!software) return c.json({ error: 'Not found' }, 404)
  const name = body.data.name ? cleanText(body.data.name, 80) : software.name
  const statements = [
    db.prepare(`UPDATE software SET status = ?, name = ?, vendor = COALESCE(?, vendor), updated_at = datetime('now') WHERE id = ?`)
      .bind(body.data.action === 'approve' ? 'approved' : 'hidden', name, body.data.vendor === undefined ? null : cleanText(body.data.vendor, 60) || null, software.id),
  ]
  if (name !== software.name) {
    statements.push(db.prepare(`INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES (?, ?, ?, 1)`)
      .bind(nameKey(name), software.id, name))
  }
  await db.batch(statements)
  return c.json({ ok: true })
})

moderation.post('/notes/:id', async (c) => {
  const body = decision.safeParse(await c.req.json().catch(() => null))
  if (!body.success) return c.json({ error: 'Invalid input' }, 400)
  const result = await c.env.DB.prepare('UPDATE alternative_notes SET status = ? WHERE id = ?')
    .bind(body.data.action === 'approve' ? 'approved' : 'hidden', c.req.param('id')).run()
  return result.meta.changes ? c.json({ ok: true }) : c.json({ error: 'Not found' }, 404)
})

moderation.post('/uses/:id', async (c) => {
  const body = decision.safeParse(await c.req.json().catch(() => null))
  if (!body.success) return c.json({ error: 'Invalid input' }, 400)
  const result = await c.env.DB.prepare('UPDATE help_request_uses SET status = ? WHERE id = ?')
    .bind(body.data.action === 'approve' ? 'approved' : 'hidden', c.req.param('id')).run()
  return result.meta.changes ? c.json({ ok: true }) : c.json({ error: 'Not found' }, 404)
})

// approve: the names are fine to show, the request goes on the help page (the names can be
// corrected first). link: it is a software the site already has under another name; the
// installer's names become names of that software and the request is answered.
moderation.post('/requests/:id', async (c) => {
  const body = z.object({
    action: z.enum(['approve', 'hide', 'link', 'found', 'no_linux']),
    product_name: z.string().trim().max(120).optional(),
    vendor: z.string().trim().max(120).optional(),
    software_slug: z.string().max(80).optional(),
    app_slug: z.string().max(120).optional(),
  }).safeParse(await c.req.json().catch(() => null))
  if (!body.success) return c.json({ error: 'Invalid input' }, 400)
  const db = c.env.DB
  const request = await db.prepare('SELECT * FROM help_requests WHERE id = ?').bind(c.req.param('id')).first<Row>()
  if (!request) return c.json({ error: 'Not found' }, 404)
  // Its comments go with the request: no file for a hidden one, and back once it is shown again.
  if (request.comment_count) {
    c.executionCtx.waitUntil(body.data.action === 'hide' ? c.env.MEDIA.delete(threadKey(request.id)) : writeThread(c.env, request.id))
  }
  if (request.kind === 'app') return answerAppRequest(c, db, request, body.data)
  if (body.data.action === 'found' || body.data.action === 'no_linux') return c.json({ error: 'Not an app request' }, 400)
  const product = body.data.product_name !== undefined ? cleanText(body.data.product_name, 120) || null : request.product_name
  const vendor = body.data.vendor !== undefined ? cleanText(body.data.vendor, 120) || null : request.vendor

  if (body.data.action === 'link') {
    const software = await db.prepare(`SELECT id FROM software WHERE slug = ? AND status = 'approved'`).bind(body.data.software_slug || '').first<Row>()
    if (!software) return c.json({ error: 'Software not found' }, 404)
    const keys = [product ? nameKey(product) : '', groupKey(request.file_name)].filter(k => k.length >= 2)
    await db.batch([
      ...keys.map(key => db.prepare(`INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES (?, ?, ?, 0)`)
        .bind(key, software.id, product || request.file_name)),
      db.prepare(`UPDATE help_requests SET status = 'resolved', software_id = ?, product_name = ?, vendor = ? WHERE id = ?`)
        .bind(software.id, product, vendor, request.id),
      db.prepare('UPDATE installer_events SET software_id = ? WHERE request_id = ?').bind(software.id, request.id),
    ])
    return c.json({ ok: true })
  }
  await db.prepare('UPDATE help_requests SET status = ?, product_name = ?, vendor = ? WHERE id = ?')
    .bind(body.data.action === 'approve' ? (request.software_id ? 'resolved' : 'open') : 'hidden', product, vendor, request.id).run()
  return c.json({ ok: true })
})

// An app request: approve shows the name as "being looked for"; found answers it with an app of
// this site (its page address or slug); no_linux says the app has no Linux version.
async function answerAppRequest(c: any, db: D1Database, request: Row,
  data: { action: string, product_name?: string, app_slug?: string }): Promise<Response> {
  const name = data.product_name !== undefined ? cleanText(data.product_name, 120) || request.product_name : request.product_name
  if (data.action === 'link') return c.json({ error: 'Not a Windows installer' }, 400)
  if (data.action === 'found') {
    const slug = (data.app_slug || '').trim().replace(/^.*\/app\//, '').replace(/[/?#].*$/, '')
    const app = await db.prepare('SELECT id FROM apps WHERE slug = ?').bind(slug).first<Row>()
    if (!app) return c.json({ error: 'App not found' }, 404)
    await db.prepare(`UPDATE help_requests SET status = 'resolved', outcome = 'found', app_id = ?, product_name = ? WHERE id = ?`)
      .bind(app.id, name, request.id).run()
    return c.json({ ok: true })
  }
  if (data.action === 'no_linux') {
    await db.prepare(`UPDATE help_requests SET status = 'resolved', outcome = 'no_linux', app_id = NULL, product_name = ? WHERE id = ?`)
      .bind(name, request.id).run()
    return c.json({ ok: true })
  }
  await db.prepare('UPDATE help_requests SET status = ?, product_name = ?, file_name = ? WHERE id = ?')
    .bind(data.action === 'approve' ? 'open' : 'hidden', name, name, request.id).run()
  return c.json({ ok: true })
}

moderation.post('/alternatives/:id', async (c) => {
  const body = z.object({ action: z.enum(['hide', 'show', 'same', 'not_same']) }).safeParse(await c.req.json().catch(() => null))
  if (!body.success) return c.json({ error: 'Invalid input' }, 400)
  const set = {
    hide: "status = 'hidden'",
    show: "status = 'visible'",
    same: 'is_same = 1',
    not_same: 'is_same = 0',
  }[body.data.action]
  const result = await c.env.DB.prepare(`UPDATE alternatives SET ${set} WHERE id = ?`).bind(c.req.param('id')).run()
  return result.meta.changes ? c.json({ ok: true }) : c.json({ error: 'Not found' }, 404)
})

// keep: shown again, and the reports so far no longer count. hide: off for good.
moderation.post('/comments/:id', async (c) => {
  const body = z.object({ action: z.enum(['keep', 'hide']) }).safeParse(await c.req.json().catch(() => null))
  if (!body.success) return c.json({ error: 'Invalid input' }, 400)
  const db = c.env.DB
  const comment = await db.prepare(`SELECT id, request_id FROM help_comments WHERE id = ? AND status <> 'hidden'`)
    .bind(c.req.param('id')).first<Row>()
  if (!comment) return c.json({ error: 'Not found' }, 404)
  await db.prepare('UPDATE help_comments SET report_count = 0 WHERE id = ?').bind(comment.id).run()
  await setStatus(db, comment, body.data.action === 'keep' ? 'visible' : 'hidden')
  await writeThread(c.env, comment.request_id)
  return c.json({ ok: true })
})

export default moderation
