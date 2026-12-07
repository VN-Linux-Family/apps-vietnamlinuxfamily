// Categories, kept in Cloudflare's edge cache for an hour (no KV writes), each with its number of apps.
import { Hono } from 'hono'
import type { Env } from '../types'
import { cachedJson } from '../lib/http'

const categories = new Hono<{ Bindings: Env }>()

categories.get('/', (c) => cachedJson(c, 3600, async () => {
  const result = await c.env.DB.prepare(
    'SELECT c.*, (SELECT COUNT(*) FROM apps a WHERE a.category_id = c.id) AS app_count FROM categories c ORDER BY c.id'
  ).all()
  return result.results || []
}))

export default categories
