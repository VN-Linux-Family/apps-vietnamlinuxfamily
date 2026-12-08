// The public list of apps as one static file in R2, for the CaramOS App Center:
// https://apps-media.vietnamlinuxfamily.net/data/v1/index.json (the bucket's own domain: no Worker, no KV, no D1 per
// download). The cron trigger in wrangler.json rewrites it every 30 minutes, and a change to an app rewrites it at
// once; the object is replaced only when its content changed.
//
// D1 builds each row's JSON, so the Worker only joins strings: the free plan gives an invocation 10 ms of CPU, and
// parsing and printing a thousand apps in JavaScript takes longer than that.
//
// The file holds what lists and searches need: every category with its number of apps, and every app without its long
// description, screenshots, reviews or install command (an app's page still comes from GET /api/apps/:slug). Members
// whose value is NULL are left out.
import type { Env } from '../types'

export const INDEX_KEY = 'data/v1/index.json'

const CATEGORIES_SQL = `
  SELECT json_patch('{}', json_object(
    'id', c.id, 'slug', c.slug, 'name_vi', c.name_vi, 'name_en', c.name_en, 'icon', c.icon, 'color', c.color,
    'app_count', (SELECT COUNT(*) FROM apps a WHERE a.category_id = c.id)
  )) AS j
  FROM categories c
  ORDER BY c.id`

const APPS_SQL = `
  SELECT json_patch('{}', json_object(
    'slug', a.slug, 'name', a.name, 'short_desc', a.short_desc, 'short_desc_en', a.short_desc_en,
    'developer_name', a.developer_name, 'flatpak_id', a.flatpak_id,
    'icon_url', (SELECT m.image_url FROM app_media m WHERE m.app_id = a.id AND m.type = 'icon'),
    'website_url', a.website_url, 'download_url', a.download_url, 'source_code_url', a.source_code_url,
    'license', a.license, 'avg_rating', a.avg_rating, 'review_count', a.review_count,
    'category_slug', c.slug, 'is_featured', a.is_featured, 'is_verified', a.is_verified
  )) AS j
  FROM apps a JOIN categories c ON c.id = a.category_id
  ORDER BY a.created_at DESC, a.slug`

type Rows = { results?: { j: string }[] }

function joined(rows: Rows): string {
  return (rows.results || []).map((row) => row.j).join(',')
}

// The file's text: {"version":1,"categories":[…],"apps":[…]}, the apps newest first like the site's lists.
export async function buildIndex(db: D1Database): Promise<string> {
  const [categories, apps] = await db.batch<{ j: string }>([db.prepare(CATEGORIES_SQL), db.prepare(APPS_SQL)])
  return `{"version":1,"categories":[${joined(categories)}],"apps":[${joined(apps)}]}`
}

function hex(digest: ArrayBuffer): string {
  return [...new Uint8Array(digest)].map((b) => b.toString(16).padStart(2, '0')).join('')
}

// Writes the file when its content differs from the one in R2 (compared by the sha256 kept in the object's metadata).
// Returns whether it wrote.
export async function writeIndex(env: Pick<Env, 'DB' | 'MEDIA'>, now: Date = new Date()): Promise<boolean> {
  const body = new TextEncoder().encode(await buildIndex(env.DB))
  const sha256 = hex(await crypto.subtle.digest('SHA-256', body))
  const old = await env.MEDIA.head(INDEX_KEY)
  if (old?.customMetadata?.sha256 === sha256) return false
  await env.MEDIA.put(INDEX_KEY, body, {
    httpMetadata: { contentType: 'application/json; charset=utf-8', cacheControl: 'public, max-age=300' },
    customMetadata: { sha256, generated: now.toISOString() },
  })
  return true
}

// After a change to an app: rewrite the file once the answer is sent. A failure is only logged; the next cron run
// writes it.
export function refreshIndexLater(env: Pick<Env, 'DB' | 'MEDIA'>, ctx: { waitUntil(promise: Promise<unknown>): void }): void {
  ctx.waitUntil(writeIndex(env).catch((err) => console.error('index.json not written:', err)))
}
