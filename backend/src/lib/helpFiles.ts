// "Cộng đồng giúp tìm" as static files in R2, read by the CaramOS App Center ("Tìm hộ người khác") and by this site
// straight from the bucket's own domain: showing the list or a request's comments runs no Worker, no KV and no D1
// (owner 2026-12-22: reads must cost nothing). Only sending, deleting, reporting and moderating come to the Worker,
// and each of those writes the files it changed.
//
//   data/v1/help.json          the open requests of both kinds, the ones answered last, and the counts
//   data/v1/help/<id>.json     the visible comments of one request; no file until its first comment (404 = none)
//   data/v1/help-history.json  what CaramOS computers opened and asked lately, for the site's page
//
// They are no-store, like index.json (lib/dump.ts): the App Center keeps its copy on the computer, and with one cache
// a stale answer has one place to look. The cron writes them again every 30 minutes, which brings in the counts of
// computers that asked (not worth a write each) and repairs a file whose write failed or lost a race.
//
// Only what a moderator let through is in them: a pending name is never written. No user ids either: `by` is
// authorKey(), so a member's own comments can be told apart from the others'.
import type { Env } from '../types.ts'
import { installId, stateOf } from './appRequests.ts'
import { sha256Hex } from './http.ts'

export const HELP_KEY = 'data/v1/help.json'
export const HISTORY_KEY = 'data/v1/help-history.json'
export const threadKey = (id: string) => `data/v1/help/${id}.json`

export const MAX_OPEN = 300
export const MAX_ANSWERED = 40
export const MAX_COMMENTS = 200
const MAX_NOTES = 3
const MAX_SUGGESTED = 5
// The cron writes again the comment files that changed this long ago, at most this many.
const REPAIR_HOURS = 2
const REPAIR_MOST = 20

type Row = Record<string, any>
type Files = Pick<Env, 'DB' | 'MEDIA'>
type Later = { waitUntil(promise: Promise<unknown>): void }

export type HelpKind = 'app' | 'windows'
export interface HelpRow {
  id: string
  kind: HelpKind
  name: string
  file_name?: string
  vendor?: string
  asks: number
  first_asked_at: string
  last_asked_at: string
  state: 'searching' | 'found' | 'no_linux'
  notes?: string[]
  suggested?: { slug: string, name: string, votes: number, install_id?: string }[]
  software?: string // the slug of its /alternatives page
  app?: { slug: string, name: string, install_id?: string }
  comments?: number
}
export interface HelpComment { id: string, by: string, name: string, text: string, at: string, team?: true }

// Who wrote a comment, without saying which account: the same member has the same key everywhere, and learns their own
// from the answers they get signed in (`me`).
export async function authorKey(userId: string): Promise<string> {
  return (await sha256Hex(`help-comment|${userId}`)).slice(0, 16)
}

const SELECT = `SELECT r.id, r.kind, r.product_name, r.file_name, r.vendor, r.ask_count, r.first_asked_at, r.last_asked_at,
    r.status, r.outcome, r.app_id, r.comment_count, s.slug AS software_slug,
    a.slug, a.name, a.flatpak_id, a.app_center_id
  FROM help_requests r
  LEFT JOIN software s ON s.id = r.software_id AND s.status = 'approved'
  LEFT JOIN apps a ON a.id = r.app_id`

// The apps members suggested for these requests, best first: the visible alternatives of each request's software.
async function suggestions(db: D1Database, where: string, ...values: unknown[]): Promise<Record<string, HelpRow['suggested']>> {
  const rows = await db.prepare(`SELECT r.id AS request_id, p.slug, p.name, p.flatpak_id, p.app_center_id,
      a.up_count - a.down_count AS votes
    FROM help_requests r
    JOIN alternatives a ON a.software_id = r.software_id AND a.status = 'visible'
    JOIN apps p ON p.id = a.app_id
    WHERE ${where} ORDER BY r.id, a.is_same DESC, votes DESC, a.created_at`).bind(...values).all<Row>()
  const out: Record<string, NonNullable<HelpRow['suggested']>> = {}
  for (const row of rows.results) {
    const list = (out[row.request_id] ||= [])
    const id = installId(row)
    if (list.length < MAX_SUGGESTED) list.push({ slug: row.slug, name: row.name, votes: row.votes, ...(id ? { install_id: id } : {}) })
  }
  return out
}

async function notes(db: D1Database, where: string, ...values: unknown[]): Promise<Record<string, string[]>> {
  const rows = await db.prepare(`SELECT u.request_id, u.content FROM help_request_uses u JOIN help_requests r ON r.id = u.request_id
    WHERE u.status = 'approved' AND ${where} ORDER BY u.created_at DESC`).bind(...values).all<Row>()
  const out: Record<string, string[]> = {}
  for (const row of rows.results) {
    const list = (out[row.request_id] ||= [])
    if (list.length < MAX_NOTES) list.push(row.content)
  }
  return out
}

// A request as the files hold it; members with nothing to say are left out.
function shown(r: Row, suggested?: HelpRow['suggested'], said?: string[]): HelpRow {
  const app = r.kind === 'app'
  const row: HelpRow = {
    id: r.id,
    kind: app ? 'app' : 'windows',
    name: r.product_name || r.file_name,
    asks: r.ask_count,
    first_asked_at: r.first_asked_at,
    last_asked_at: r.last_asked_at,
    // A Windows installer is answered by its page of alternatives, an app by a moderator (lib/appRequests.ts).
    state: app ? stateOf(r) as HelpRow['state'] : r.status === 'resolved' ? 'found' : 'searching',
  }
  if (!app && r.file_name) row.file_name = r.file_name
  if (r.vendor) row.vendor = r.vendor
  if (said?.length) row.notes = said
  if (suggested?.length) row.suggested = suggested
  if (r.software_slug) row.software = r.software_slug
  if (row.state === 'found' && r.slug) {
    const id = installId(r)
    row.app = { slug: r.slug, name: r.name, ...(id ? { install_id: id } : {}) }
  }
  if (r.comment_count) row.comments = r.comment_count
  return row
}

export async function buildHelp(db: D1Database) {
  const [open, answered, count, suggested, said] = await Promise.all([
    db.prepare(`${SELECT} WHERE r.status = 'open' ORDER BY r.ask_count DESC, r.last_asked_at DESC LIMIT ?`).bind(MAX_OPEN).all<Row>(),
    db.prepare(`${SELECT} WHERE r.status = 'resolved' AND (r.kind = 'app' OR s.id IS NOT NULL)
      ORDER BY r.last_asked_at DESC LIMIT ?`).bind(MAX_ANSWERED).all<Row>(),
    db.prepare(`SELECT COUNT(*) AS n, COALESCE(SUM(status = 'open'), 0) AS open, COALESCE(SUM(status = 'resolved'), 0) AS resolved,
      COALESCE(SUM(status = 'pending'), 0) AS pending FROM help_requests`).first<Row>(),
    suggestions(db, `r.status = 'open'`),
    notes(db, `r.status = 'open'`),
  ])
  return {
    version: 1,
    counts: { open: count?.open || 0, resolved: count?.resolved || 0, pending: count?.pending || 0 },
    searching: open.results.map(r => shown(r, suggested[r.id], said[r.id])),
    answered: answered.results.map(r => shown(r)),
  }
}

// One request, for a page opened by its address that the list does not hold (GET /api/help/:id).
export async function buildRequest(db: D1Database, id: string): Promise<HelpRow | { id: string, state: 'pending', asks: number } | null> {
  const r = await db.prepare(`${SELECT} WHERE r.id = ?`).bind(id).first<Row>()
  if (!r || r.status === 'hidden') return null
  // A name nobody has checked yet stays private: only that it is there, and how many asked.
  if (r.status === 'pending') return { id: r.id, state: 'pending', asks: r.ask_count }
  const [suggested, said] = await Promise.all([suggestions(db, 'r.id = ?', id), notes(db, 'r.id = ?', id)])
  return shown(r, suggested[id], said[id])
}

export async function buildThread(db: D1Database, id: string): Promise<{ version: 1, id: string, comments: HelpComment[] }> {
  // The newest MAX_COMMENTS, oldest first.
  const rows = await db.prepare(`SELECT c.id, c.user_id, c.content, c.created_at, u.display_name, u.role
      FROM help_comments c JOIN users u ON u.id = c.user_id
      WHERE c.request_id = ? AND c.status = 'visible' ORDER BY c.created_at DESC, c.rowid DESC LIMIT ?`).bind(id, MAX_COMMENTS).all<Row>()
  const keys = new Map<string, string>()
  for (const r of rows.results) if (!keys.has(r.user_id)) keys.set(r.user_id, await authorKey(r.user_id))
  return {
    version: 1,
    id,
    comments: rows.results.reverse().map(r => ({
      id: r.id, by: keys.get(r.user_id)!, name: r.display_name, text: r.content, at: r.created_at,
      ...(r.role === 'admin' || r.role === 'moderator' ? { team: true as const } : {}),
    })),
  }
}

// The last events, newest first, to the hour. Names nobody has checked yet are left out.
export async function buildHistory(db: D1Database) {
  const rows = await db.prepare(`SELECT e.kind, strftime('%Y-%m-%dT%H:00:00Z', e.created_at) AS hour,
      s.slug AS software_slug, s.name AS software_name,
      r.id AS request_id, r.status AS request_status, r.product_name, r.file_name,
      (SELECT p.name FROM alternatives a JOIN apps p ON p.id = a.app_id WHERE a.software_id = s.id AND a.status = 'visible'
        ORDER BY a.is_same DESC, (a.up_count - a.down_count) DESC, a.seed_rank LIMIT 1) AS best_app
    FROM installer_events e
    LEFT JOIN software s ON s.id = e.software_id
    LEFT JOIN help_requests r ON r.id = e.request_id
    WHERE COALESCE(r.status, '') <> 'hidden' AND COALESCE(s.status, 'approved') = 'approved'
    ORDER BY e.id DESC LIMIT 60`).all<Row>()
  return {
    version: 1,
    events: rows.results.map(e => ({
      kind: e.kind,
      hour: e.hour,
      software: e.software_slug ? { slug: e.software_slug, name: e.software_name, best_app: e.best_app } : null,
      request: e.request_id
        ? (e.request_status === 'pending'
          ? { id: null, status: 'pending' }
          : { id: e.request_id, status: e.request_status, product_name: e.product_name, file_name: e.file_name })
        : null,
    })),
  }
}

// --- Writing them ---

function put(env: Pick<Env, 'MEDIA'>, key: string, value: unknown): Promise<unknown> {
  return env.MEDIA.put(key, JSON.stringify(value), {
    httpMetadata: { contentType: 'application/json; charset=utf-8', cacheControl: 'no-store' },
  })
}

export async function writeHelp(env: Files): Promise<void> {
  await put(env, HELP_KEY, await buildHelp(env.DB))
}

// The comments of a request, written and given back: the answer to the member who changed them, so their page needs no
// second request. A failed write is only logged; the cron repairs the file.
export async function writeThread(env: Files, id: string) {
  const thread = await buildThread(env.DB, id)
  try {
    await put(env, threadKey(id), thread)
  } catch (err) {
    console.error(`${threadKey(id)} not written:`, err)
  }
  return thread
}

// After a change that shows in the list: written again once the answer is sent.
export function refreshHelpLater(env: Files, ctx: Later): void {
  ctx.waitUntil(writeHelp(env).catch((err) => console.error('help.json not written:', err)))
}

// The cron's run.
export async function writeHelpFiles(env: Files): Promise<void> {
  await writeHelp(env)
  await put(env, HISTORY_KEY, await buildHistory(env.DB))
  const changed = await env.DB.prepare(`SELECT id FROM help_requests WHERE comments_changed_at > datetime('now', ?)
    ORDER BY comments_changed_at DESC LIMIT ?`).bind(`-${REPAIR_HOURS} hours`, REPAIR_MOST).all<Row>()
  for (const r of changed.results) await writeThread(env, r.id)
}
