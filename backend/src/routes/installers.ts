// Windows installers opened on CaramOS computers, and the community's help with them.
//   POST /api/installers/report                 from the CaramOS App Center, when its user agreed:
//                                                "asked" = no alternative found, please help;
//                                                "opened" = has alternatives (user chose "always share")
//   GET  /api/installers/requests               requests waiting for help, and recent answers
//   GET  /api/installers/requests/:id           one request
//   POST /api/installers/requests/:id/suggest   a member answers with an app from the site (also for an
//                                               App Center "Nhờ tìm app" request, kind app)
//   GET  /api/installers/history                the anonymous history
//
// What a computer sends: the installer's file name (no folder), the product and company names
// written inside the file, and an optional "what do you use it for". Nothing about the computer
// or person. No IP address is stored: rate limits keep only a daily hash (report_limits).
import { Hono } from 'hono'
import { z } from 'zod'
import { requireAuth, requireVerified } from '../middleware/auth'
import { cachedJson, cleanText, newId, sha256Hex } from '../lib/http'
import { baseName, groupKey, installerKeys, nameKey, slugify } from '../lib/names'
import { existingApps } from './alternatives'
import type { Env } from '../types'

const installers = new Hono<{ Bindings: Env }>()
type Row = Record<string, any>

const SITE = 'https://apps.vietnamlinuxfamily.net'
const INSTALLER_FILE = /\.(exe|msi|msix|msixbundle|appx|appxbundle)$/i
const REPORTS_PER_HOUR = 30

const reportSchema = z.object({
  kind: z.enum(['asked', 'opened']),
  file_name: z.string().min(1).max(260),
  product_name: z.string().max(200).optional().nullable(),
  vendor: z.string().max(200).optional().nullable(),
  software: z.string().max(80).optional().nullable(), // slug the computer matched, for "opened"
  use: z.string().max(400).optional().nullable(),
})

// --- Report ---
installers.post('/report', async (c) => {
  const parsed = reportSchema.safeParse(await c.req.json().catch(() => null))
  if (!parsed.success) return c.json({ error: 'Invalid input' }, 400)
  const data = parsed.data
  const db = c.env.DB
  const fileName = cleanText(baseName(data.file_name), 120)
  if (!INSTALLER_FILE.test(fileName)) return c.json({ error: 'Not a Windows installer' }, 400)
  const product = cleanText(data.product_name, 120) || null
  const vendor = cleanText(data.vendor, 120) || null

  // Software the site already knows, by the computer's match or by the names.
  let software: Row | null = null
  if (data.software) {
    software = await db.prepare(`SELECT id, slug, name FROM software WHERE slug = ? AND status = 'approved'`).bind(data.software).first<Row>()
  }
  if (!software) software = await softwareForKeys(db, installerKeys(fileName, product))
  if (!software && data.kind === 'opened') return c.json({ error: 'Unknown software' }, 404)

  const group = software ? `software:${software.slug}` : (groupKey(product || '') || groupKey(fileName))
  if (!group) return c.json({ error: 'Not a Windows installer' }, 400)

  const who = await sha256Hex(`${c.env.JWT_SECRET}|${new Date().toISOString().slice(0, 10)}|${c.req.header('CF-Connecting-IP') || 'local'}`)
  const limit = await countReport(db, who, group)
  if (limit === 'too_many') return c.json({ error: 'Too many reports, try later', code: 'rate_limited' }, 429)
  const counted = limit === 'new'

  if (software) {
    if (counted) {
      await db.prepare(`INSERT INTO installer_events (kind, software_id) VALUES ('opened', ?)`).bind(software.id).run()
    }
    return c.json({ matched: { slug: software.slug, name: software.name, url: `${SITE}/alternatives/${software.slug}` }, counted })
  }

  let request = await db.prepare(`SELECT id, status, software_id FROM help_requests WHERE group_key = ? AND kind = 'installer'`).bind(group).first<Row>()
  const statements = []
  if (!request) {
    request = { id: newId(), status: 'pending', software_id: null }
    statements.push(db.prepare(`INSERT INTO help_requests (id, group_key, product_name, vendor, file_name, ask_count) VALUES (?, ?, ?, ?, ?, 1)`)
      .bind(request.id, group, product, vendor, fileName))
  } else if (counted) {
    statements.push(db.prepare(`UPDATE help_requests SET ask_count = ask_count + 1, last_asked_at = datetime('now'),
        product_name = COALESCE(product_name, ?), vendor = COALESCE(vendor, ?) WHERE id = ?`)
      .bind(product, vendor, request.id))
  }
  if (counted || statements.length) {
    statements.push(db.prepare(`INSERT INTO installer_events (kind, request_id) VALUES ('asked', ?)`).bind(request.id))
  }
  const use = cleanText(data.use, 200)
  if (use.length >= 3) {
    statements.push(db.prepare(`INSERT INTO help_request_uses (id, request_id, content) VALUES (?, ?, ?)`).bind(newId(), request.id, use))
  }
  if (statements.length) await db.batch(statements)
  return c.json({
    request: { id: request.id, status: request.status, url: `${SITE}/community-help/${request.id}` },
    counted,
  })
})

// --- Requests ---
installers.get('/requests', (c) => cachedJson(c, 60, async () => {
  const db = c.env.DB
  const [open, resolved, uses, counts] = await Promise.all([
    db.prepare(`SELECT id, product_name, vendor, file_name, ask_count, first_asked_at, last_asked_at
      FROM help_requests WHERE kind = 'installer' AND status = 'open' ORDER BY ask_count DESC, last_asked_at DESC LIMIT 100`).all<Row>(),
    db.prepare(`SELECT r.id, r.product_name, r.file_name, r.ask_count, r.last_asked_at, s.slug, s.name
      FROM help_requests r JOIN software s ON s.id = r.software_id
      WHERE r.kind = 'installer' AND r.status = 'resolved' AND s.status = 'approved' ORDER BY r.last_asked_at DESC LIMIT 20`).all<Row>(),
    db.prepare(`SELECT u.request_id, u.content FROM help_request_uses u JOIN help_requests r ON r.id = u.request_id
      WHERE u.status = 'approved' AND r.kind = 'installer' AND r.status = 'open' ORDER BY u.created_at DESC`).all<Row>(),
    db.prepare(`SELECT
        (SELECT COUNT(*) FROM help_requests WHERE kind = 'installer' AND status = 'pending') AS pending,
        (SELECT COUNT(*) FROM help_requests WHERE kind = 'installer' AND status = 'open') AS open,
        (SELECT COUNT(*) FROM help_requests WHERE kind = 'installer' AND status = 'resolved') AS resolved`).first<Row>(),
  ])
  const usesOf: Record<string, string[]> = {}
  for (const u of uses.results) {
    const list = (usesOf[u.request_id] ||= [])
    if (list.length < 3) list.push(u.content)
  }
  return {
    open: open.results.map(r => ({ ...r, uses: usesOf[r.id] || [] })),
    resolved: resolved.results.map(r => ({
      id: r.id, product_name: r.product_name, file_name: r.file_name, ask_count: r.ask_count,
      last_asked_at: r.last_asked_at, software: { slug: r.slug, name: r.name },
    })),
    counts: { pending: counts?.pending || 0, open: counts?.open || 0, resolved: counts?.resolved || 0 },
  }
}))

installers.get('/requests/:id', (c) => cachedJson(c, 60, async () => {
  const db = c.env.DB
  const r = await db.prepare(`SELECT r.*, s.slug AS software_slug, s.name AS software_name
    FROM help_requests r LEFT JOIN software s ON s.id = r.software_id WHERE r.id = ? AND r.kind = 'installer'`).bind(c.req.param('id')).first<Row>()
  if (!r || r.status === 'hidden') return null
  // A name nobody has checked yet stays private: only the count and the status.
  if (r.status === 'pending') return { id: r.id, status: 'pending', ask_count: r.ask_count, first_asked_at: r.first_asked_at }
  const uses = await db.prepare(`SELECT content FROM help_request_uses WHERE request_id = ? AND status = 'approved' ORDER BY created_at DESC LIMIT 10`)
    .bind(r.id).all<Row>()
  return {
    id: r.id,
    status: r.status,
    product_name: r.product_name,
    vendor: r.vendor,
    file_name: r.file_name,
    ask_count: r.ask_count,
    first_asked_at: r.first_asked_at,
    last_asked_at: r.last_asked_at,
    uses: uses.results.map(u => u.content),
    software: r.software_slug ? { slug: r.software_slug, name: r.software_name } : null,
  }
}))

// --- Suggest an app for a request ---
// The first answer turns the request into a software page (named after the installer), so every
// CaramOS computer finds it from then on; further answers and votes happen on that page.
// An App Center request (kind app, "Nhờ tìm app") gets its page the same way, but stays open: what
// its computers see (Đã có / Chưa có bản Linux) is a moderator's answer, made from these suggestions
// on the Moderation page, so a member cannot put an Install button on every computer that asked.
installers.post('/requests/:id/suggest', requireAuth, requireVerified, async (c) => {
  const body = await c.req.json<{ app_id?: string }>().catch(() => ({} as { app_id?: string }))
  const user = c.get('user')
  const db = c.env.DB
  const request = await db.prepare(`SELECT * FROM help_requests WHERE id = ? AND kind IN ('installer', 'app')`).bind(c.req.param('id')).first<Row>()
  const isApp = request?.kind === 'app'
  const answerable = isApp ? request?.status === 'open' : request?.status === 'open' || request?.status === 'resolved'
  if (!request || !answerable) return c.json({ error: 'Request not found' }, 404)
  const [appId] = await existingApps(db, body.app_id ? [body.app_id] : [])
  if (!appId) return c.json({ error: 'App not found' }, 404)

  let software = request.software_id
    ? await db.prepare('SELECT id, slug FROM software WHERE id = ?').bind(request.software_id).first<Row>()
    : null
  const statements = []
  if (!software && isApp) {
    // An app people ask for by name often has its page already ("Notion"): answer there.
    software = await softwareForKeys(db, requestKeys(request))
    if (software) statements.push(db.prepare(`UPDATE help_requests SET software_id = ? WHERE id = ?`).bind(software.id, request.id))
  }
  if (!software) {
    const name = request.product_name || prettyFileName(request.file_name)
    let slug = slugify(name) || newId().slice(0, 8)
    if (await db.prepare('SELECT 1 FROM software WHERE slug = ?').bind(slug).first()) slug = `${slug}-${newId().slice(0, 6)}`
    software = { id: newId(), slug }
    statements.push(
      db.prepare(`INSERT INTO software (id, slug, name, vendor, status, created_by) VALUES (?, ?, ?, ?, 'approved', ?)`)
        .bind(software.id, slug, name, request.vendor, user.sub),
      db.prepare(`INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES (?, ?, ?, 1)`)
        .bind(nameKey(name), software.id, name),
      // The installer's own names, so the next computer that opens it is answered at once.
      ...requestKeys(request).map(key => db.prepare(`INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES (?, ?, ?, 0)`)
        .bind(key, software!.id, request.file_name)),
      isApp
        ? db.prepare(`UPDATE help_requests SET software_id = ? WHERE id = ?`).bind(software.id, request.id)
        : db.prepare(`UPDATE help_requests SET status = 'resolved', software_id = ? WHERE id = ?`).bind(software.id, request.id),
      db.prepare(`UPDATE installer_events SET software_id = ? WHERE request_id = ?`).bind(software.id, request.id),
    )
  }
  const exists = await db.prepare('SELECT id FROM alternatives WHERE software_id = ? AND app_id = ?').bind(software.id, appId).first()
  if (!exists) {
    const altId = newId()
    statements.push(
      db.prepare(`INSERT INTO alternatives (id, software_id, app_id, up_count, created_by) VALUES (?, ?, ?, 1, ?)`)
        .bind(altId, software.id, appId, user.sub),
      db.prepare(`INSERT INTO alternative_votes (alternative_id, user_id, vote) VALUES (?, ?, 1)`).bind(altId, user.sub),
    )
  }
  if (statements.length) await db.batch(statements)
  return c.json({ software: { slug: software.slug } }, exists ? 200 : 201)
})

// --- History ---
// The last events, newest first, to the hour. Names nobody has checked yet are left out.
installers.get('/history', (c) => cachedJson(c, 60, async () => {
  const rows = await c.env.DB.prepare(`SELECT e.kind, strftime('%Y-%m-%dT%H:00:00Z', e.created_at) AS hour,
      s.slug AS software_slug, s.name AS software_name, s.status AS software_status,
      r.id AS request_id, r.status AS request_status, r.product_name, r.file_name,
      (SELECT p.name FROM alternatives a JOIN apps p ON p.id = a.app_id WHERE a.software_id = s.id AND a.status = 'visible'
        ORDER BY a.is_same DESC, (a.up_count - a.down_count) DESC, a.seed_rank LIMIT 1) AS best_app
    FROM installer_events e
    LEFT JOIN software s ON s.id = e.software_id
    LEFT JOIN help_requests r ON r.id = e.request_id
    WHERE COALESCE(r.status, '') <> 'hidden' AND COALESCE(s.status, 'approved') = 'approved'
    ORDER BY e.id DESC LIMIT 60`).all<Row>()
  return {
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
}))

async function softwareForKeys(db: D1Database, keys: string[]): Promise<Row | null> {
  for (const key of keys) {
    const hit = await db.prepare(`SELECT s.id, s.slug, s.name FROM software_names n JOIN software s ON s.id = n.software_id
      WHERE n.name_key = ? AND s.status = 'approved'`).bind(key).first<Row>()
    if (hit) return hit
  }
  return null
}

// Counts a report for this sender: 'too_many' past the hourly limit, 'new' the first time today
// for this software, 'seen' when it was already counted today (the history and count stay as they are).
export async function countReport(db: D1Database, who: string, group: string): Promise<'too_many' | 'new' | 'seen'> {
  const hour = `hour:${new Date().toISOString().slice(0, 13)}`
  const counter = await db.prepare(`INSERT INTO report_limits (who, what) VALUES (?, ?)
    ON CONFLICT (who, what) DO UPDATE SET count = count + 1 RETURNING count`).bind(who, hour).first<{ count: number }>()
  if ((counter?.count || 0) > REPORTS_PER_HOUR) return 'too_many'
  const seen = await db.prepare(`INSERT OR IGNORE INTO report_limits (who, what) VALUES (?, ?)`).bind(who, `seen:${group}`).run()
  if (Math.random() < 0.05) {
    await db.prepare(`DELETE FROM report_limits WHERE created_at < datetime('now', '-2 days')`).run()
  }
  return seen.meta.changes ? 'new' : 'seen'
}

// Keys of a request's installer names, for software_names.
function requestKeys(request: Row): string[] {
  const keys = new Set<string>()
  if (request.product_name) keys.add(nameKey(request.product_name))
  const fromFile = groupKey(request.file_name)
  if (fromFile) keys.add(fromFile)
  return [...keys].filter(key => key.length >= 2)
}

// "phan-mem_ke-toan_setup_2.1.exe" -> "phan mem ke toan setup 2.1"
function prettyFileName(fileName: string): string {
  return fileName.replace(/\.[a-z]+$/i, '').replace(/[_-]+/g, ' ').trim() || fileName
}

export default installers
