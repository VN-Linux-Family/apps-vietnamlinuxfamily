// "Báo cáo app" (owner 2026-12-12): a report about an app to the CaramOS team, from the CaramOS App Center (which
// installs many apps its own way) or from an app page of this site (migrations/0011_app_reports.sql).
//   POST /api/app-reports                  { kind, device?, app_id, app_name?, source?, action?, app_center?, caramos?,
//                                            edition?, language?, free_disk_mb?, error?, log?, note? }
//                                          -> { report: { id, status } }. The App Center sends its device hash (signed
//                                          out too), only after the person pressed Gửi; the site sends no device and
//                                          needs the person signed in.
//   GET  /api/app-reports/mine?device=…    this computer's reports and, signed in, the account's: kind, status, reply
//                                          and here (sent from this computer); never the log, the note or the device
// Moderators (the Moderation page, "Báo cáo app"):
//   GET  /api/moderation/app-reports?status=&kind=&app=   malware and scams first, then newest; without the logs;
//                                                         counts per status and per kind
//   GET  /api/moderation/app-reports/:id                  one report with its log and note
//   POST /api/moderation/app-reports/:id                  { status?, reply? }
//
// Limits a day: PER_DEVICE per computer (its device hash), PER_ADDRESS per address (report_limits keeps a daily hash,
// never the address), PER_ACCOUNT per account. Signed in (a VNLF ID token or this site's session), the report belongs
// to the account. The App Center takes personal data out of the log before the person sees it; here only the sizes are
// checked and control characters dropped.
import { Hono } from 'hono'
import { z } from 'zod'
import { cleanText, newId, sha256Hex } from '../lib/http.ts'
import { optionalAuth, requireAuth, requireModerator } from '../middleware/auth.ts'
import type { Env } from '../types'

type Row = Record<string, any>

export const STATUSES = ['new', 'looking', 'fixed', 'wont_fix'] as const
export const ACTIONS = ['install', 'update', 'remove', 'open'] as const
export const KINDS = ['install', 'broken', 'wrong_info', 'malware', 'copyright', 'other'] as const
const DEVICE = /^[0-9a-f]{32}$/
const ID = /^[0-9a-f]{32}$/
// A catalog id (zalo), a Flathub id (org.gimp.GIMP) or an Ubuntu package (libreoffice-writer, g++).
const APP_ID = /^[A-Za-z0-9][A-Za-z0-9._+-]{0,199}$/
export const MAX_LOG_BYTES = 32 * 1024
export const MAX_NOTE = 1000
const MAX_REPLY = 4000
const PER_DEVICE = 5
const PER_ADDRESS = 20
const PER_ACCOUNT = 10
const MINE = 50
const LISTED = 200

const text = (max: number) => z.string().max(max).optional().nullable()
const sendSchema = z.object({
  kind: z.enum(KINDS),
  device: z.string().regex(DEVICE).optional().nullable(),
  app_id: z.string().regex(APP_ID),
  app_name: text(200),
  source: text(40),
  action: z.enum(ACTIONS).optional().nullable(),
  app_center: text(40),
  caramos: text(40),
  edition: text(20),
  language: text(20),
  free_disk_mb: z.number().int().min(0).max(1e9).optional().nullable(),
  error: text(1000),
  log: z.string().optional().nullable(),
  note: text(MAX_NOTE),
})

// The log as lines: Windows line ends become \n, other control characters (colours, bells) go; tabs stay.
export function cleanLog(value: string): string {
  return value.replace(/\r\n?/g, '\n').replace(/[\u0000-\u0008\u000b-\u001f\u007f]/g, '')
}

// Words people wrote (the note, the reply), lines kept, at most max characters.
function cleanWords(value: string | null | undefined, max: number): string {
  return cleanLog(value || '').trim().slice(0, max)
}

// --- From the App Center and the site ---
export const appReports = new Hono<{ Bindings: Env }>()

appReports.post('/', optionalAuth, async (c) => {
  const parsed = sendSchema.safeParse(await c.req.json().catch(() => null))
  if (!parsed.success) return c.json({ error: 'Invalid input' }, 400)
  const body = parsed.data
  const member = c.get('user')
  const device = body.device || null
  if (!device && !member) return c.json({ error: 'Sign in to report an app' }, 401)
  const log = cleanLog(body.log || '')
  if (new TextEncoder().encode(log).length > MAX_LOG_BYTES) return c.json({ error: 'Log too large', code: 'too_large' }, 413)
  const db = c.env.DB

  const who = await sha256Hex(`${c.env.JWT_SECRET}|${new Date().toISOString().slice(0, 10)}|${c.req.header('CF-Connecting-IP') || 'local'}`)
  // Only reports that went in count: a refused one does not use up the address's day.
  const dayAgo = `created_at > datetime('now', '-1 day')`
  const none = Promise.resolve(null)
  const [address, today, account] = await Promise.all([
    db.prepare(`SELECT count FROM report_limits WHERE who = ? AND what = 'app-report'`).bind(who).first<{ count: number }>(),
    device ? db.prepare(`SELECT COUNT(*) AS n FROM app_reports WHERE device = ? AND ${dayAgo}`).bind(device).first<{ n: number }>() : none,
    member ? db.prepare(`SELECT COUNT(*) AS n FROM app_reports WHERE user_id = ? AND ${dayAgo}`).bind(member.sub).first<{ n: number }>() : none,
  ])
  if ((address?.count || 0) >= PER_ADDRESS || (today?.n || 0) >= PER_DEVICE || (account?.n || 0) >= PER_ACCOUNT) {
    return c.json({ error: 'Too many reports today, try tomorrow', code: 'rate_limited' }, 429)
  }

  const id = newId()
  await db.batch([
    db.prepare(`INSERT INTO app_reports (id, kind, via, device, user_id, app_id, app_name, source, action, app_center,
        caramos, edition, language, free_disk_mb, error, log, note) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`)
      .bind(id, body.kind, device ? 'app-center' : 'web', device, member?.sub ?? null, body.app_id,
        cleanText(body.app_name, 200), cleanText(body.source, 40), body.action ?? null, cleanText(body.app_center, 40),
        cleanText(body.caramos, 40), cleanText(body.edition, 20), cleanText(body.language, 20), body.free_disk_mb ?? null,
        cleanText(body.error, 1000), log, cleanWords(body.note, MAX_NOTE)),
    db.prepare(`INSERT INTO report_limits (who, what) VALUES (?, 'app-report')
        ON CONFLICT (who, what) DO UPDATE SET count = count + 1`).bind(who),
  ])
  return c.json({ report: { id, status: 'new' } }, 201)
})

// What a computer sees of its reports: never the log, the note or the device.
const MINE_COLUMNS = 'id, kind, app_id, app_name, action, status, reply, replied_at, created_at, updated_at'

appReports.get('/mine', optionalAuth, async (c) => {
  const device = c.req.query('device') || ''
  const member = c.get('user')
  const mine = DEVICE.test(device)
  if (!mine && !member) return c.json({ reports: [] }, 200, { 'Cache-Control': 'no-store' })
  const where = [mine ? 'device = ?' : '', member ? 'user_id = ?' : ''].filter(Boolean).join(' OR ')
  const values = [mine ? device : null, member ? member.sub : null].filter(v => v !== null)
  // here: sent from this computer (the others came with the account).
  const rows = await c.env.DB.prepare(`SELECT ${MINE_COLUMNS}, device IS ? AS here FROM app_reports WHERE ${where}
      ORDER BY created_at DESC LIMIT ${MINE}`).bind(mine ? device : null, ...values).all<Row>()
  const reports = rows.results.map(r => ({ ...r, here: mine && r.here === 1 }))
  return c.json({ reports }, 200, { 'Cache-Control': member ? 'private, no-store' : 'no-store' })
})

// --- Moderators ---
export const appReportsModeration = new Hono<{ Bindings: Env }>()
appReportsModeration.use('*', requireAuth, requireModerator)

const LIST_COLUMNS = `r.id, r.kind, r.via, r.app_id, r.app_name, r.source, r.action, r.app_center, r.caramos, r.edition,
  r.language, r.free_disk_mb, r.error, r.note, r.status, r.reply, r.replied_at, r.created_at, r.updated_at, length(r.log) AS log_size,
  u.display_name AS account`

appReportsModeration.get('/', async (c) => {
  const status = STATUSES.find(s => s === c.req.query('status'))
  const kind = KINDS.find(k => k === c.req.query('kind'))
  const app = cleanText(c.req.query('app'), 100).toLowerCase()
  const where = ['1 = 1']
  const values: string[] = []
  if (status) {
    where.push('r.status = ?')
    values.push(status)
  }
  if (kind) {
    where.push('r.kind = ?')
    values.push(kind)
  }
  if (app) {
    where.push(`(lower(r.app_id) LIKE ? ESCAPE '\\' OR lower(r.app_name) LIKE ? ESCAPE '\\')`)
    const like = `%${app.replace(/[\\%_]/g, m => `\\${m}`)}%`
    values.push(like, like)
  }
  const db = c.env.DB
  // Malware and scams first: someone may be installing it now.
  const [rows, counts, kinds] = await Promise.all([
    db.prepare(`SELECT ${LIST_COLUMNS} FROM app_reports r LEFT JOIN users u ON u.id = r.user_id
        WHERE ${where.join(' AND ')} ORDER BY r.kind = 'malware' DESC, r.created_at DESC, r.rowid DESC LIMIT ${LISTED}`)
      .bind(...values).all<Row>(),
    db.prepare('SELECT status, COUNT(*) AS n FROM app_reports GROUP BY status').all<{ status: string, n: number }>(),
    db.prepare('SELECT kind, COUNT(*) AS n FROM app_reports GROUP BY kind').all<{ kind: string, n: number }>(),
  ])
  const count = Object.fromEntries(STATUSES.map(s => [s, 0])) as Record<string, number>
  for (const row of counts.results) count[row.status] = row.n
  const perKind = Object.fromEntries(KINDS.map(k => [k, 0])) as Record<string, number>
  for (const row of kinds.results) perKind[row.kind] = row.n
  return c.json({ reports: rows.results, counts: count, kinds: perKind })
})

appReportsModeration.get('/:id', async (c) => {
  const id = c.req.param('id')
  if (!ID.test(id)) return c.json({ error: 'Not found' }, 404)
  const row = await c.env.DB.prepare(`SELECT ${LIST_COLUMNS}, r.log FROM app_reports r LEFT JOIN users u ON u.id = r.user_id
      WHERE r.id = ?`).bind(id).first<Row>()
  if (!row) return c.json({ error: 'Not found' }, 404)
  return c.json({ report: row })
})

const answerSchema = z.object({
  status: z.enum(STATUSES).optional(),
  reply: z.string().max(MAX_REPLY).optional(),
})

appReportsModeration.post('/:id', async (c) => {
  const id = c.req.param('id')
  const parsed = answerSchema.safeParse(await c.req.json().catch(() => null))
  if (!parsed.success || (!parsed.data.status && parsed.data.reply === undefined)) return c.json({ error: 'Invalid input' }, 400)
  if (!ID.test(id)) return c.json({ error: 'Not found' }, 404)
  const db = c.env.DB
  const row = await db.prepare('SELECT status, reply FROM app_reports WHERE id = ?').bind(id).first<Row>()
  if (!row) return c.json({ error: 'Not found' }, 404)
  const status = parsed.data.status ?? row.status
  const reply = parsed.data.reply === undefined ? row.reply : cleanWords(parsed.data.reply, MAX_REPLY)
  await db.prepare(`UPDATE app_reports SET status = ?, reply = ?, updated_at = datetime('now'),
      replied_at = CASE WHEN ? <> reply THEN datetime('now') ELSE replied_at END WHERE id = ?`)
    .bind(status, reply, reply, id).run()
  return c.json({ report: { id, status, reply } })
})
