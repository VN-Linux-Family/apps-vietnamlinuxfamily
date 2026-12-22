// Windows installers opened on CaramOS computers, and the community's help with them.
//   POST /api/installers/report                 from the CaramOS App Center, when its user agreed:
//                                                "asked" = no alternative found, please help;
//                                                "opened" = has alternatives (user chose "always share")
//   POST /api/installers/requests/:id/suggest   a member answers with an app from the site (also for an
//                                               App Center "Nhờ tìm app" request, kind app)
// The requests, their comments and the anonymous history are static files in R2 (lib/helpFiles.ts); one request by its
// id is GET /api/help/:id (routes/help.ts).
//
// What a computer sends: the installer's file name (no folder), the product and company names
// written inside the file, and an optional "what do you use it for". Nothing about the computer
// or person. No IP address is stored: rate limits keep only a daily hash (report_limits).
import { Hono } from 'hono'
import { z } from 'zod'
import { requireAuth, requireVerified } from '../middleware/auth.ts'
import { cleanText, newId, sha256Hex } from '../lib/http.ts'
import { refreshHelpLater } from '../lib/helpFiles.ts'
import { baseName, groupKey, installerKeys, nameKey, slugify } from '../lib/names.ts'
import { existingApps } from './alternatives.ts'
import { countReport } from '../lib/reportLimits.ts'
import type { Env } from '../types.ts'

const installers = new Hono<{ Bindings: Env }>()
type Row = Record<string, any>

const SITE = 'https://apps.vietnamlinuxfamily.net'
const INSTALLER_FILE = /\.(exe|msi|msix|msixbundle|appx|appxbundle)$/i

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
  if (statements.length) {
    await db.batch(statements)
    refreshHelpLater(c.env, c.executionCtx)
  }
  return c.json({ software: { slug: software.slug } }, exists ? 200 : 201)
})

async function softwareForKeys(db: D1Database, keys: string[]): Promise<Row | null> {
  for (const key of keys) {
    const hit = await db.prepare(`SELECT s.id, s.slug, s.name FROM software_names n JOIN software s ON s.id = n.software_id
      WHERE n.name_key = ? AND s.status = 'approved'`).bind(key).first<Row>()
    if (hit) return hit
  }
  return null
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
