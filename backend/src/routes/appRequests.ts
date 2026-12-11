// "Nhờ tìm app": apps a CaramOS computer looked for in its App Center and did not find.
//   POST /api/app-requests                 from the App Center, when its user pressed "Nhờ tìm app":
//                                          { name, note? } -> { request: { id, state, app } }
//   GET  /api/app-requests/status?ids=…    the App Center asks how its own requests are going
//   GET  /api/app-requests                 the public list: being looked for (with the apps members
//                                          suggested, POST /api/installers/requests/:id/suggest), and
//                                          recently answered
//
// The requests are rows of help_requests with kind 'app' (migrations/0005), moderated on the
// Moderation page like the Windows installers: a new name stays private until a moderator approves
// it (open, "being looked for"), then it is answered with an app of this site (resolved, outcome
// found) or as having no Linux version (resolved, outcome no_linux).
//
// What a computer sends: the name the user typed and, if they wrote one, a note. Nothing about
// the computer or person; no IP address is stored (report_limits keeps a daily hash).
import { Hono } from 'hono'
import { z } from 'zod'
import { cachedJson, cleanText, newId, sha256Hex } from '../lib/http'
import { nameKey } from '../lib/names'
import { countReport } from './installers'
import { installId, stateOf } from '../lib/appRequests'
import type { Env } from '../types'

const appRequests = new Hono<{ Bindings: Env }>()
type Row = Record<string, any>

const SITE = 'https://apps.vietnamlinuxfamily.net'
const ID = /^[0-9a-f]{32}$/
const MAX_IDS = 50

const sendSchema = z.object({
  name: z.string().min(1).max(200),
  note: z.string().max(400).optional().nullable(),
})

// --- Send ---
appRequests.post('/', async (c) => {
  const parsed = sendSchema.safeParse(await c.req.json().catch(() => null))
  if (!parsed.success) return c.json({ error: 'Invalid input' }, 400)
  const name = cleanText(parsed.data.name, 120)
  const key = nameKey(name)
  if (key.length < 2) return c.json({ error: 'Name too short' }, 400)
  const group = `app:${key}`
  const db = c.env.DB

  const who = await sha256Hex(`${c.env.JWT_SECRET}|${new Date().toISOString().slice(0, 10)}|${c.req.header('CF-Connecting-IP') || 'local'}`)
  const limit = await countReport(db, who, group)
  if (limit === 'too_many') return c.json({ error: 'Too many requests, try later', code: 'rate_limited' }, 429)
  const counted = limit === 'new'

  let request = await db.prepare(`SELECT r.id, r.status, r.outcome, r.app_id, a.slug, a.name, a.flatpak_id, a.app_center_id
      FROM help_requests r LEFT JOIN apps a ON a.id = r.app_id WHERE r.group_key = ?`).bind(group).first<Row>()
  const statements = []
  if (!request) {
    request = { id: newId(), status: 'pending', outcome: null, app_id: null }
    statements.push(db.prepare(`INSERT INTO help_requests (id, group_key, kind, product_name, file_name, ask_count) VALUES (?, ?, 'app', ?, ?, 1)`)
      .bind(request.id, group, name, name))
  } else if (counted) {
    statements.push(db.prepare(`UPDATE help_requests SET ask_count = ask_count + 1, last_asked_at = datetime('now') WHERE id = ?`).bind(request.id))
  }
  const note = cleanText(parsed.data.note, 200)
  if (note.length >= 3) {
    statements.push(db.prepare(`INSERT INTO help_request_uses (id, request_id, content) VALUES (?, ?, ?)`).bind(newId(), request.id, note))
  }
  if (statements.length) await db.batch(statements)
  return c.json({ request: answer(request), counted }, 201)
})

// A request as the App Center sees it: its state and, once found, the app and the id that installs it.
function answer(r: Row) {
  const state = stateOf(r)
  return {
    id: r.id,
    state,
    app: state === 'found' && r.slug
      ? { slug: r.slug, name: r.name, install_id: installId(r), url: `${SITE}/app/${r.slug}` }
      : null,
  }
}

// --- Status, for the App Center ---
appRequests.get('/status', (c) => cachedJson(c, 60, async () => {
  const ids = [...new Set((c.req.query('ids') || '').split(',').map(id => id.trim()).filter(id => ID.test(id)))].slice(0, MAX_IDS)
  if (!ids.length) return { requests: [] }
  const rows = await c.env.DB.prepare(`SELECT r.id, r.status, r.outcome, r.app_id, a.slug, a.name, a.flatpak_id, a.app_center_id
      FROM help_requests r LEFT JOIN apps a ON a.id = r.app_id
      WHERE r.kind = 'app' AND r.id IN (${ids.map(() => '?').join(',')})`).bind(...ids).all<Row>()
  return { requests: rows.results.map(answer) }
}))

// --- The public list ---
// Names nobody has checked yet stay private (pending); hidden ones are never shown.
appRequests.get('/', (c) => cachedJson(c, 60, async () => {
  const db = c.env.DB
  const [open, answered, uses, suggested] = await Promise.all([
    db.prepare(`SELECT r.id, r.product_name, r.ask_count, r.first_asked_at, r.last_asked_at, s.slug AS software_slug
      FROM help_requests r LEFT JOIN software s ON s.id = r.software_id AND s.status = 'approved'
      WHERE r.kind = 'app' AND r.status = 'open' ORDER BY r.ask_count DESC, r.last_asked_at DESC LIMIT 100`).all<Row>(),
    db.prepare(`SELECT r.id, r.product_name, r.ask_count, r.last_asked_at, r.outcome, a.slug, a.name
      FROM help_requests r LEFT JOIN apps a ON a.id = r.app_id
      WHERE r.kind = 'app' AND r.status = 'resolved' ORDER BY r.last_asked_at DESC LIMIT 20`).all<Row>(),
    db.prepare(`SELECT u.request_id, u.content FROM help_request_uses u JOIN help_requests r ON r.id = u.request_id
      WHERE u.status = 'approved' AND r.kind = 'app' AND r.status = 'open' ORDER BY u.created_at DESC`).all<Row>(),
    suggestionsOf(db),
  ])
  const notesOf: Record<string, string[]> = {}
  for (const u of uses.results) {
    const list = (notesOf[u.request_id] ||= [])
    if (list.length < 3) list.push(u.content)
  }
  return {
    searching: open.results.map(r => ({ id: r.id, name: r.product_name, ask_count: r.ask_count,
      first_asked_at: r.first_asked_at, last_asked_at: r.last_asked_at, notes: notesOf[r.id] || [],
      software: r.software_slug ? { slug: r.software_slug } : null, suggested: suggested[r.id] || [] })),
    answered: answered.results.map(r => ({
      id: r.id, name: r.product_name, ask_count: r.ask_count, last_asked_at: r.last_asked_at,
      state: r.outcome === 'no_linux' ? 'no_linux' : 'found',
      app: r.outcome === 'found' && r.slug ? { slug: r.slug, name: r.name } : null,
    })),
  }
}))

// The apps members suggested for the open app requests, best first (votes on the request's page):
// { request id: [{ slug, name, votes }] }, at most 5 each. Moderation shows them as one-click answers.
export async function suggestionsOf(db: D1Database): Promise<Record<string, { slug: string, name: string, votes: number }[]>> {
  const rows = await db.prepare(`SELECT r.id AS request_id, p.slug, p.name, a.up_count - a.down_count AS votes
      FROM help_requests r
      JOIN alternatives a ON a.software_id = r.software_id AND a.status = 'visible'
      JOIN apps p ON p.id = a.app_id
      WHERE r.kind = 'app' AND r.status IN ('pending', 'open')
      ORDER BY r.id, a.is_same DESC, votes DESC, a.created_at`).all<Row>()
  const out: Record<string, { slug: string, name: string, votes: number }[]> = {}
  for (const row of rows.results) {
    const list = (out[row.request_id] ||= [])
    if (list.length < 5) list.push({ slug: row.slug, name: row.name, votes: row.votes })
  }
  return out
}

export default appRequests
