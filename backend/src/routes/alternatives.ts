// Alternatives: Linux apps that replace Windows/macOS software, chosen by the community.
//   GET  /api/alternatives               every approved software, for the list and search
//   GET  /api/alternatives/export        names and best alternatives, for the CaramOS App Center
//   GET  /api/alternatives/:slug         one software with its alternatives and notes
//   POST /api/alternatives/software      propose a software (waits for a moderator)
//   POST /api/alternatives/:slug/apps    add an alternative (shows at once)
//   POST /api/alternatives/:slug/votes   vote: replaces it (1), does not (-1), remove (0)
//   POST /api/alternatives/notes         a note on an alternative (waits for a moderator)
import { Hono } from 'hono'
import { z } from 'zod'
import { optionalAuth, requireAuth, requireVerified } from '../middleware/auth.ts'
import { cachedJson, cleanText, countToday, marks, newId } from '../lib/http.ts'
import { nameKey, slugify } from '../lib/names.ts'
import type { Env } from '../types.ts'

const alternatives = new Hono<{ Bindings: Env }>()

const ICON = `(SELECT image_url FROM app_media WHERE app_id = p.id AND type = 'icon' ORDER BY sort_order LIMIT 1)`
// Order of alternatives: the Linux version of the same software, then votes, then the old list.
const ALT_ORDER = 'a.is_same DESC, (a.up_count - a.down_count) DESC, a.seed_rank ASC, a.created_at ASC'

type Row = Record<string, any>

// --- List ---
alternatives.get('/', (c) => cachedJson(c, 300, async () => {
  const db = c.env.DB
  const [software, names, alts, opened] = await Promise.all([
    db.prepare(`SELECT s.id, s.slug, s.name, s.vendor, c.slug AS category_slug
      FROM software s LEFT JOIN categories c ON c.id = s.category_id
      WHERE s.status = 'approved' ORDER BY s.name COLLATE NOCASE`).all<Row>(),
    db.prepare(`SELECT n.software_id, n.name FROM software_names n JOIN software s ON s.id = n.software_id
      WHERE n.shown = 1 AND s.status = 'approved' AND n.name <> s.name`).all<Row>(),
    db.prepare(`SELECT a.software_id, p.id, p.name, ${ICON} AS icon_url
      FROM alternatives a JOIN apps p ON p.id = a.app_id JOIN software s ON s.id = a.software_id
      WHERE a.status = 'visible' AND s.status = 'approved' ORDER BY a.software_id, ${ALT_ORDER}`).all<Row>(),
    db.prepare(`SELECT software_id, COUNT(*) AS n FROM installer_events
      WHERE software_id IS NOT NULL AND created_at > datetime('now', '-90 days') GROUP BY software_id`).all<Row>(),
  ])
  const namesOf = group(names.results, r => r.software_id, r => r.name)
  const altsOf = group(alts.results, r => r.software_id, r => ({ id: r.id, name: r.name, icon_url: r.icon_url }))
  const openedOf = Object.fromEntries(opened.results.map(r => [r.software_id, r.n]))
  const openRequests = await db.prepare(`SELECT COUNT(*) AS n FROM help_requests WHERE status = 'open'`).first<{ n: number }>()
  return {
    software: software.results.map(s => ({
      slug: s.slug,
      name: s.name,
      vendor: s.vendor,
      category_slug: s.category_slug,
      names: namesOf[s.id] || [],
      alt_count: (altsOf[s.id] || []).length,
      top: (altsOf[s.id] || []).slice(0, 3),
      opened_90d: openedOf[s.id] || 0,
    })),
    open_requests: openRequests?.n || 0,
  }
}))

// --- Export for the CaramOS App Center ---
// Every key (shown names and installer names) and the five best alternatives of each software.
alternatives.get('/export', (c) => cachedJson(c, 600, async () => {
  const db = c.env.DB
  const [software, names, alts] = await Promise.all([
    db.prepare(`SELECT id, slug, name FROM software WHERE status = 'approved' ORDER BY slug`).all<Row>(),
    db.prepare(`SELECT n.software_id, n.name_key FROM software_names n JOIN software s ON s.id = n.software_id
      WHERE s.status = 'approved' ORDER BY n.name_key`).all<Row>(),
    db.prepare(`SELECT a.software_id, p.id AS app_id, p.slug, p.name, p.flatpak_id, a.is_same,
        (a.up_count - a.down_count) AS score
      FROM alternatives a JOIN apps p ON p.id = a.app_id JOIN software s ON s.id = a.software_id
      WHERE a.status = 'visible' AND s.status = 'approved' ORDER BY a.software_id, ${ALT_ORDER}`).all<Row>(),
  ])
  const keysOf = group(names.results, r => r.software_id, r => r.name_key)
  const altsOf = group(alts.results, r => r.software_id, r => ({
    app_id: r.app_id, slug: r.slug, name: r.name, flatpak_id: r.flatpak_id, is_same: !!r.is_same, score: r.score,
  }))
  return {
    format: 1,
    generated_at: new Date().toISOString(),
    site: 'https://apps.vietnamlinuxfamily.net',
    software: software.results.map(s => ({
      slug: s.slug,
      name: s.name,
      keys: keysOf[s.id] || [],
      alternatives: (altsOf[s.id] || []).slice(0, 5),
    })),
  }
}))

// --- One software ---
alternatives.get('/:slug', optionalAuth, (c) => cachedJson(c, 60, async () => {
  const db = c.env.DB
  const slug = c.req.param('slug')
  const user = c.get('user')
  const software = await db.prepare(`SELECT s.id, s.slug, s.name, s.vendor, s.status, s.created_by,
      c.slug AS category_slug, c.name_vi AS category_name_vi, c.name_en AS category_name_en
    FROM software s LEFT JOIN categories c ON c.id = s.category_id WHERE s.slug = ?`).bind(slug).first<Row>()
  if (!software) return null
  const canSee = software.status === 'approved'
    || (user && (user.role === 'admin' || user.role === 'moderator' || user.sub === software.created_by))
  if (!canSee) return null

  const [names, alts, notes, opened, asked] = await Promise.all([
    db.prepare(`SELECT name FROM software_names WHERE software_id = ? AND shown = 1 AND name <> ? ORDER BY name`)
      .bind(software.id, software.name).all<Row>(),
    db.prepare(`SELECT a.id, a.is_same, a.up_count, a.down_count, a.created_at, u.display_name AS added_by,
        p.id AS app_id, p.slug, p.name, p.short_desc, p.short_desc_en, p.flatpak_id, p.is_verified,
        p.avg_rating, p.review_count, ${ICON} AS icon_url
      FROM alternatives a JOIN apps p ON p.id = a.app_id LEFT JOIN users u ON u.id = a.created_by
      WHERE a.software_id = ? AND a.status = 'visible' ORDER BY ${ALT_ORDER}`).bind(software.id).all<Row>(),
    db.prepare(`SELECT n.id, n.alternative_id, n.content, n.created_at, u.display_name
      FROM alternative_notes n JOIN alternatives a ON a.id = n.alternative_id JOIN users u ON u.id = n.user_id
      WHERE a.software_id = ? AND n.status = 'approved' ORDER BY n.created_at DESC`).bind(software.id).all<Row>(),
    db.prepare(`SELECT COUNT(*) AS n FROM installer_events WHERE software_id = ? AND created_at > datetime('now', '-90 days')`)
      .bind(software.id).first<{ n: number }>(),
    db.prepare(`SELECT COALESCE(SUM(ask_count), 0) AS n FROM help_requests WHERE software_id = ?`)
      .bind(software.id).first<{ n: number }>(),
  ])
  let myVotes: Record<string, number> = {}
  if (user && alts.results.length) {
    const ids = alts.results.map(a => a.id)
    const votes = await db.prepare(`SELECT alternative_id, vote FROM alternative_votes WHERE user_id = ? AND alternative_id IN (${marks(ids)})`)
      .bind(user.sub, ...ids).all<Row>()
    myVotes = Object.fromEntries(votes.results.map(v => [v.alternative_id, v.vote]))
  }
  const notesOf = group(notes.results, r => r.alternative_id, r => ({
    id: r.id, content: r.content, display_name: r.display_name, created_at: r.created_at,
  }))
  return {
    software: {
      slug: software.slug,
      name: software.name,
      vendor: software.vendor,
      status: software.status,
      category_slug: software.category_slug,
      category_name_vi: software.category_name_vi,
      category_name_en: software.category_name_en,
      names: names.results.map(n => n.name),
    },
    alternatives: alts.results.map(a => ({
      id: a.id,
      is_same: !!a.is_same,
      up_count: a.up_count,
      down_count: a.down_count,
      added_by: a.added_by || null,
      my_vote: myVotes[a.id] || 0,
      notes: notesOf[a.id] || [],
      app: {
        id: a.app_id, slug: a.slug, name: a.name, short_desc: a.short_desc, short_desc_en: a.short_desc_en,
        flatpak_id: a.flatpak_id, is_verified: !!a.is_verified, avg_rating: a.avg_rating,
        review_count: a.review_count, icon_url: a.icon_url,
      },
    })),
    stats: { opened_90d: opened?.n || 0, asked: asked?.n || 0 },
  }
}))

// --- Propose a software ---
const proposeSchema = z.object({
  name: z.string().trim().min(2).max(80),
  vendor: z.string().trim().max(60).optional().or(z.literal('')),
  category_slug: z.string().max(40).optional().or(z.literal('')),
  other_names: z.array(z.string().trim().min(2).max(80)).max(5).optional(),
  app_ids: z.array(z.string().min(1).max(255)).max(5).optional(),
})

alternatives.post('/software', requireAuth, requireVerified, async (c) => {
  const parsed = proposeSchema.safeParse(await c.req.json().catch(() => null))
  if (!parsed.success) return c.json({ error: 'Invalid input', details: parsed.error.flatten() }, 400)
  const data = parsed.data
  const user = c.get('user')
  const db = c.env.DB
  if (await countToday(db, 'software', 'created_by', user.sub) >= 10) {
    return c.json({ error: 'Too many proposals today', code: 'daily_limit' }, 429)
  }

  const name = cleanText(data.name, 80)
  const key = nameKey(name)
  if (key.length < 2) return c.json({ error: 'Invalid name' }, 400)
  const existing = await db.prepare(`SELECT s.slug, s.name, s.status FROM software_names n JOIN software s ON s.id = n.software_id WHERE n.name_key = ?`)
    .bind(key).first<Row>()
  if (existing) return c.json({ error: 'Already in the list', code: 'exists', software: existing }, 409)

  let slug = slugify(name) || key
  if (await db.prepare('SELECT 1 FROM software WHERE slug = ?').bind(slug).first()) slug = `${slug}-${newId().slice(0, 6)}`
  const id = newId()
  const category = data.category_slug
    ? await db.prepare('SELECT id FROM categories WHERE slug = ?').bind(data.category_slug).first<{ id: number }>()
    : null
  const statements = [
    db.prepare(`INSERT INTO software (id, slug, name, vendor, category_id, status, created_by) VALUES (?, ?, ?, ?, ?, 'pending', ?)`)
      .bind(id, slug, name, cleanText(data.vendor, 60) || null, category?.id || null, user.sub),
  ]
  for (const other of [name, ...(data.other_names || [])]) {
    const otherName = cleanText(other, 80)
    const otherKey = nameKey(otherName)
    if (otherKey.length >= 2) {
      statements.push(db.prepare(`INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES (?, ?, ?, 1)`)
        .bind(otherKey, id, otherName))
    }
  }
  const apps = await existingApps(db, data.app_ids || [])
  apps.forEach((appId, rank) => {
    statements.push(db.prepare(`INSERT OR IGNORE INTO alternatives (id, software_id, app_id, seed_rank, created_by) VALUES (?, ?, ?, ?, ?)`)
      .bind(newId(), id, appId, rank + 1, user.sub))
  })
  await db.batch(statements)
  return c.json({ slug, status: 'pending' }, 201)
})

// --- Add an alternative ---
alternatives.post('/:slug/apps', requireAuth, requireVerified, async (c) => {
  const body = await c.req.json<{ app_id?: string }>().catch(() => ({} as { app_id?: string }))
  const user = c.get('user')
  const db = c.env.DB
  const software = await visibleSoftware(db, c.req.param('slug'), user)
  if (!software) return c.json({ error: 'Software not found' }, 404)
  const [appId] = await existingApps(db, body.app_id ? [body.app_id] : [])
  if (!appId) return c.json({ error: 'App not found' }, 404)
  if (await countToday(db, 'alternatives', 'created_by', user.sub) >= 30) {
    return c.json({ error: 'Too many additions today', code: 'daily_limit' }, 429)
  }
  const existing = await db.prepare('SELECT id, status FROM alternatives WHERE software_id = ? AND app_id = ?')
    .bind(software.id, appId).first<Row>()
  if (existing) return c.json({ error: 'Already listed', code: existing.status === 'hidden' ? 'hidden' : 'exists' }, 409)

  // The member who adds it counts as its first vote.
  const id = newId()
  await db.batch([
    db.prepare(`INSERT INTO alternatives (id, software_id, app_id, up_count, created_by) VALUES (?, ?, ?, 1, ?)`)
      .bind(id, software.id, appId, user.sub),
    db.prepare(`INSERT INTO alternative_votes (alternative_id, user_id, vote) VALUES (?, ?, 1)`).bind(id, user.sub),
  ])
  return c.json({ id }, 201)
})

// --- Vote ---
alternatives.post('/:slug/votes', requireAuth, requireVerified, async (c) => {
  const body = await c.req.json<{ alternative_id?: string; vote?: number }>().catch(() => ({} as { alternative_id?: string; vote?: number }))
  const user = c.get('user')
  const db = c.env.DB
  if (![1, 0, -1].includes(body.vote as number) || !body.alternative_id) return c.json({ error: 'Invalid input' }, 400)
  const alt = await db.prepare(`SELECT a.id FROM alternatives a JOIN software s ON s.id = a.software_id
    WHERE a.id = ? AND s.slug = ? AND a.status = 'visible'`).bind(body.alternative_id, c.req.param('slug')).first<Row>()
  if (!alt) return c.json({ error: 'Alternative not found' }, 404)

  await db.batch([
    body.vote === 0
      ? db.prepare('DELETE FROM alternative_votes WHERE alternative_id = ? AND user_id = ?').bind(alt.id, user.sub)
      : db.prepare(`INSERT INTO alternative_votes (alternative_id, user_id, vote) VALUES (?, ?, ?)
          ON CONFLICT (alternative_id, user_id) DO UPDATE SET vote = excluded.vote, created_at = datetime('now')`)
        .bind(alt.id, user.sub, body.vote),
    db.prepare(`UPDATE alternatives SET
        up_count = (SELECT COUNT(*) FROM alternative_votes WHERE alternative_id = ? AND vote = 1),
        down_count = (SELECT COUNT(*) FROM alternative_votes WHERE alternative_id = ? AND vote = -1)
      WHERE id = ?`).bind(alt.id, alt.id, alt.id),
  ])
  const counts = await db.prepare('SELECT up_count, down_count FROM alternatives WHERE id = ?').bind(alt.id).first<Row>()
  return c.json({ id: alt.id, my_vote: body.vote, up_count: counts?.up_count || 0, down_count: counts?.down_count || 0 })
})

// --- Note ---
const noteSchema = z.object({
  alternative_id: z.string().min(1).max(64),
  content: z.string().trim().min(3).max(300),
})

alternatives.post('/notes', requireAuth, requireVerified, async (c) => {
  const parsed = noteSchema.safeParse(await c.req.json().catch(() => null))
  if (!parsed.success) return c.json({ error: 'Invalid input', details: parsed.error.flatten() }, 400)
  const user = c.get('user')
  const db = c.env.DB
  const alt = await db.prepare(`SELECT id FROM alternatives WHERE id = ? AND status = 'visible'`).bind(parsed.data.alternative_id).first()
  if (!alt) return c.json({ error: 'Alternative not found' }, 404)
  if (await countToday(db, 'alternative_notes', 'user_id', user.sub) >= 20) {
    return c.json({ error: 'Too many notes today', code: 'daily_limit' }, 429)
  }
  const id = newId()
  await db.prepare(`INSERT INTO alternative_notes (id, alternative_id, user_id, content) VALUES (?, ?, ?, ?)`)
    .bind(id, parsed.data.alternative_id, user.sub, cleanText(parsed.data.content, 300)).run()
  return c.json({ id, status: 'pending' }, 201)
})

// A software that members may add alternatives to: approved, or still pending and proposed by them.
async function visibleSoftware(db: D1Database, slug: string, user: { sub: string; role: string }) {
  const software = await db.prepare('SELECT id, status, created_by FROM software WHERE slug = ?').bind(slug).first<Row>()
  if (!software || software.status === 'hidden') return null
  if (software.status === 'pending' && software.created_by !== user.sub && user.role !== 'admin' && user.role !== 'moderator') return null
  return software
}

// The site's ids of the given app ids or slugs, in the same order, without unknown ones.
async function existingApps(db: D1Database, refs: string[]): Promise<string[]> {
  if (!refs.length) return []
  const rows = await db.prepare(`SELECT id, slug FROM apps WHERE id IN (${marks(refs)}) OR slug IN (${marks(refs)})`)
    .bind(...refs, ...refs).all<Row>()
  const ids: string[] = []
  for (const ref of refs) {
    const row = rows.results.find(r => r.id === ref || r.slug === ref)
    if (row && !ids.includes(row.id)) ids.push(row.id)
  }
  return ids
}

function group<T>(rows: Row[], keyOf: (r: Row) => string, valueOf: (r: Row) => T): Record<string, T[]> {
  const out: Record<string, T[]> = {}
  for (const row of rows) (out[keyOf(row)] ||= []).push(valueOf(row))
  return out
}

export { existingApps }
export default alternatives
