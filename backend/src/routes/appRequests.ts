// "Nhờ tìm app": apps a CaramOS computer looked for in its App Center and did not find.
//   POST /api/app-requests                 from the App Center, when its user pressed "Nhờ tìm app":
//                                          { name, note? } -> { request: { id, state, app } }
//   GET  /api/app-requests/status?ids=…    the App Center asks how its own requests are going; signed in, the
//                                          account's requests come too, with the name and when it was asked
//   GET  /api/app-requests                 the public list as App Center 1.3 to 1.4 read it: being looked for (with the
//                                          apps members suggested, POST /api/installers/requests/:id/suggest), and
//                                          recently answered. Newer ones and this site read help.json (lib/helpFiles.ts)
//   DELETE /api/app-requests/:id/account   signed in: the member no longer wants it; the account stops keeping it,
//                                          so the member's other computers stop listing it -> { removed }
//
// The requests are rows of help_requests with kind 'app' (migrations/0005), moderated on the
// Moderation page like the Windows installers. A new name shows at once (open, "being looked for"; owner 2026-12-22),
// unless it looks like an advert or someone's details, or its sender named many today (pending, until a moderator
// approves it); a moderator hides what does not belong. Then it is answered with an app of this site (resolved, outcome
// found) or as having no Linux version (resolved, outcome no_linux). Notes always wait for a moderator.
//
// What a computer sends: the name the user typed and, if they wrote one, a note. Nothing about
// the computer; no IP address is stored (report_limits keeps a daily hash).
//
// Requests follow the VNLF account (owner 2026-12-12): sent with a sign-in token (the App Center's VNLF ID token, or
// this site's session), the request is also kept with that member (help_request_accounts, migrations/0010), and every
// computer signed in to the account lists it with its answer. Sent signed out, it stays with its computer: only the
// ids that computer keeps find it. A token that is not good (expired, wrong) counts as signed out, as optionalAuth
// does everywhere: the request still goes in, without the account; the answer's `linked` says whether the account
// keeps it, so the App Center knows which requests leave the account with the ones removed elsewhere.
//
// Removing (owner check 13/12): the × of a request in the App Center took it off one computer only, and the account
// brought it back on the others. Signed in, the App Center now also asks the site to drop the member's link to it. The
// request itself stays (others may have asked for the same app), with its answer and its count.
import { Hono } from 'hono'
import { z } from 'zod'
import { cachedJson, cleanText, newId, sha256Hex } from '../lib/http.ts'
import { nameKey } from '../lib/names.ts'
import { countReport, mayName } from '../lib/reportLimits.ts'
import { installId, showsAtOnce, stateOf } from '../lib/appRequests.ts'
import { refreshHelpLater } from '../lib/helpFiles.ts'
import { optionalAuth, requireAuth } from '../middleware/auth.ts'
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
appRequests.post('/', optionalAuth, async (c) => {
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

  let request = await db.prepare(`SELECT r.id, r.status, r.outcome, r.app_id, r.comment_count, a.slug, a.name, a.flatpak_id, a.app_center_id
      FROM help_requests r LEFT JOIN apps a ON a.id = r.app_id WHERE r.group_key = ?`).bind(group).first<Row>()
  const statements = []
  const fresh = !request
  if (!request) {
    const status = showsAtOnce(name) && await mayName(db, who) ? 'open' : 'pending'
    request = { id: newId(), status, outcome: null, app_id: null }
    statements.push(db.prepare(`INSERT INTO help_requests (id, group_key, kind, product_name, file_name, ask_count, status) VALUES (?, ?, 'app', ?, ?, 1, ?)`)
      .bind(request.id, group, name, name, status))
  } else if (counted) {
    statements.push(db.prepare(`UPDATE help_requests SET ask_count = ask_count + 1, last_asked_at = datetime('now') WHERE id = ?`).bind(request.id))
  }
  const note = cleanText(parsed.data.note, 200)
  if (note.length >= 3) {
    statements.push(db.prepare(`INSERT INTO help_request_uses (id, request_id, content) VALUES (?, ?, ?)`).bind(newId(), request.id, note))
  }
  const member = c.get('user')
  if (member) {
    // The member's own words and time; asking again moves it up.
    statements.push(db.prepare(`INSERT INTO help_request_accounts (request_id, user_id, name) VALUES (?, ?, ?)
        ON CONFLICT (request_id, user_id) DO UPDATE SET name = excluded.name, asked_at = datetime('now')`)
      .bind(request.id, member.sub, name))
  }
  if (statements.length) await db.batch(statements)
  if (fresh && request.status === 'open') refreshHelpLater(c.env, c.executionCtx)
  return c.json({ request: answer(request), counted, linked: !!member }, 201)
})

// --- Remove from the account ---
appRequests.delete('/:id/account', requireAuth, async (c) => {
  const id = c.req.param('id')
  if (!ID.test(id)) return c.json({ error: 'Invalid request id' }, 400)
  const result = await c.env.DB.prepare('DELETE FROM help_request_accounts WHERE request_id = ? AND user_id = ?')
    .bind(id, c.get('user').sub).run()
  return c.json({ removed: (result.meta?.changes ?? 0) > 0 })
})

// A request as the App Center sees it: its state and, once found, the app and the id that installs it.
function answer(r: Row) {
  const state = stateOf(r)
  return {
    id: r.id,
    state,
    listed: r.status === 'open' || r.status === 'resolved',
    comments: r.comment_count || 0,
    app: state === 'found' && r.slug
      ? { slug: r.slug, name: r.name, install_id: installId(r), url: `${SITE}/app/${r.slug}` }
      : null,
  }
}

// --- Status, for the App Center ---
// The requests of these ids (the ones this computer keeps) and, with a sign-in token, the account's newest MAX_IDS,
// each once. The account's carry name (as the member typed it) and asked_at ("YYYY-MM-DD HH:MM:SS", UTC), so a
// computer that did not send it can list it. With a token the answer is private and never cached (cachedJson).
// listed: the name is public, so the request has a page with comments (comments: how many): the App Center tells the
// person about new comments on what they asked for.
const COLUMNS = 'r.id, r.status, r.outcome, r.app_id, r.comment_count, a.slug, a.name, a.flatpak_id, a.app_center_id'

appRequests.get('/status', optionalAuth, (c) => cachedJson(c, 60, async () => {
  const ids = [...new Set((c.req.query('ids') || '').split(',').map(id => id.trim()).filter(id => ID.test(id)))].slice(0, MAX_IDS)
  const member = c.get('user')
  if (!ids.length && !member) return { requests: [] }
  const db = c.env.DB
  const none = { results: [] as Row[] }
  const [asked, mine] = await Promise.all([
    ids.length
      ? db.prepare(`SELECT ${COLUMNS} FROM help_requests r LEFT JOIN apps a ON a.id = r.app_id
          WHERE r.kind = 'app' AND r.id IN (${ids.map(() => '?').join(',')})`).bind(...ids).all<Row>()
      : none,
    member
      ? db.prepare(`SELECT ${COLUMNS}, m.name AS asked_name, m.asked_at FROM help_request_accounts m
          JOIN help_requests r ON r.id = m.request_id LEFT JOIN apps a ON a.id = r.app_id
          WHERE m.user_id = ? AND r.kind = 'app' ORDER BY m.asked_at DESC LIMIT ?`).bind(member.sub, MAX_IDS).all<Row>()
      : none,
  ])
  const account = new Map(mine.results.map(r => [r.id as string, r]))
  const requests = asked.results.map(r => account.has(r.id) ? ofAccount(account.get(r.id)!) : answer(r))
  const listed = new Set(requests.map(r => r.id))
  for (const r of mine.results) if (!listed.has(r.id)) requests.push(ofAccount(r))
  return { requests }
}))

function ofAccount(r: Row) {
  return { ...answer(r), name: r.asked_name, asked_at: r.asked_at }
}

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
