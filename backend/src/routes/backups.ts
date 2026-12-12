// "Sao lưu ứng dụng" in a member's account (CaramOS App Center, owner 2026-12-12): the App Center saves its app
// list (.caramos-apps, see lib/backups.ts) here and installs from it on another computer. Only the member who saved a
// backup sees it. Signed-in members with a verified email; the newest 10 are kept.
import { Hono } from 'hono'
import { requireAuth, requireVerified } from '../middleware/auth'
import { countToday, newId } from '../lib/http'
import { BACKUPS_PER_DAY, KEEP_BACKUPS, checkBackup } from '../lib/backups'
import type { Env } from '../types'

const backups = new Hono<{ Bindings: Env }>()
backups.use('*', requireAuth, requireVerified)

type Row = Record<string, any>
const META = 'id, label, edition, caramos, app_count, created_at'
const meta = (r: Row) => ({ id: r.id, label: r.label, edition: r.edition, caramos: r.caramos, app_count: r.app_count,
  created_at: r.created_at })

backups.get('/', async (c) => {
  const rows = await c.env.DB.prepare(`SELECT ${META} FROM app_backups WHERE user_id = ?
      ORDER BY created_at DESC, rowid DESC LIMIT ?`).bind(c.get('user').sub, KEEP_BACKUPS).all<Row>()
  return c.json({ backups: rows.results.map(meta) })
})

backups.get('/:id', async (c) => {
  const row = await c.env.DB.prepare(`SELECT ${META}, content FROM app_backups WHERE id = ? AND user_id = ?`)
    .bind(c.req.param('id'), c.get('user').sub).first<Row>()
  if (!row) return c.json({ error: 'Backup not found' }, 404)
  return c.json({ backup: { ...meta(row), content: JSON.parse(row.content) } })
})

backups.post('/', async (c) => {
  const user = c.get('user')
  const checked = checkBackup(await c.req.json().catch(() => null))
  if (!checked) return c.json({ error: 'Not an app list', code: 'bad_backup' }, 400)
  const db = c.env.DB
  if (await countToday(db, 'app_backups', 'user_id', user.sub) >= BACKUPS_PER_DAY) {
    return c.json({ error: 'Too many backups today, try tomorrow', code: 'rate_limited' }, 429)
  }
  const id = newId()
  await db.batch([
    db.prepare(`INSERT INTO app_backups (id, user_id, label, edition, caramos, app_count, content)
        VALUES (?, ?, ?, ?, ?, ?, ?)`)
      .bind(id, user.sub, checked.label, checked.content.edition, checked.content.caramos, checked.appCount, checked.json),
    db.prepare(`DELETE FROM app_backups WHERE user_id = ? AND id NOT IN (SELECT id FROM app_backups WHERE user_id = ?
        ORDER BY created_at DESC, rowid DESC LIMIT ?)`).bind(user.sub, user.sub, KEEP_BACKUPS),
  ])
  const row = await db.prepare(`SELECT ${META} FROM app_backups WHERE id = ?`).bind(id).first<Row>()
  return c.json({ backup: meta(row!) }, 201)
})

backups.delete('/:id', async (c) => {
  const result = await c.env.DB.prepare('DELETE FROM app_backups WHERE id = ? AND user_id = ?')
    .bind(c.req.param('id'), c.get('user').sub).run()
  if (!result.meta.changes) return c.json({ error: 'Backup not found' }, 404)
  return c.json({ ok: true })
})

export default backups
