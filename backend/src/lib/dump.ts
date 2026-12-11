// The public list of apps as one static file in R2, for the CaramOS App Center:
// https://apps-media.vietnamlinuxfamily.net/data/v1/index.json (the bucket's own domain: no Worker, no KV, no D1 per
// download). The cron trigger in wrangler.json rewrites it every 30 minutes, and a change to an app rewrites it at
// once.
//
// D1 builds the whole file as one string, so the Worker only passes it on: the free plan gives an invocation 10 ms of
// CPU, and the first version, which joined one JSON string per app here and compared sha256 sums, used all 10.
//
// The file holds what lists and searches need: every category with its number of apps, and every app without its long
// description, screenshots, reviews, licence, source code link or install command (an app's page still comes from
// GET /api/apps/:slug). Members that are NULL, zero or false are left out, and so is the download link of an app on
// Flathub (the App Center installs those from Flathub). app_center_id names the App Center's own app for a site app
// that is not on Flathub (migrations/0005), so the App Center lists the two as one.
import type { Env } from '../types'

export const INDEX_KEY = 'data/v1/index.json'

const CATEGORY_JSON = `json_patch('{}', json_object(
    'id', c.id, 'slug', c.slug, 'name_vi', c.name_vi, 'name_en', c.name_en, 'icon', c.icon, 'color', c.color,
    'app_count', (SELECT COUNT(*) FROM apps a WHERE a.category_id = c.id)))`

const APP_JSON = `json_patch('{}', json_object(
    'slug', a.slug, 'name', a.name, 'short_desc', a.short_desc, 'short_desc_en', a.short_desc_en,
    'developer_name', a.developer_name, 'flatpak_id', a.flatpak_id, 'app_center_id', a.app_center_id,
    'icon_url', (SELECT m.image_url FROM app_media m WHERE m.app_id = a.id AND m.type = 'icon'),
    'website_url', a.website_url, 'download_url', CASE WHEN a.flatpak_id IS NULL THEN a.download_url END,
    'avg_rating', CASE WHEN a.review_count > 0 THEN a.avg_rating END, 'review_count', NULLIF(a.review_count, 0),
    'category_slug', c.slug, 'is_featured', NULLIF(a.is_featured, 0), 'is_verified', NULLIF(a.is_verified, 0)))`

// The whole file in one string; the apps newest first, like the site's lists.
const INDEX_SQL = `
  SELECT '{"version":1,"categories":['
    || IFNULL((SELECT group_concat(${CATEGORY_JSON}, ',' ORDER BY c.id) FROM categories c), '')
    || '],"apps":['
    || IFNULL((SELECT group_concat(${APP_JSON}, ',' ORDER BY a.created_at DESC, a.slug)
               FROM apps a JOIN categories c ON c.id = a.category_id), '')
    || ']}' AS body`

// The same file one row at a time, for when the string outgrows D1's limit of 2,000,000 bytes (about 3,000 apps).
const CATEGORY_ROWS_SQL = `SELECT ${CATEGORY_JSON} AS j FROM categories c ORDER BY c.id`
const APP_ROWS_SQL = `SELECT ${APP_JSON} AS j FROM apps a JOIN categories c ON c.id = a.category_id
  ORDER BY a.created_at DESC, a.slug`

type Rows = { results?: { j: string }[] }

function joined(rows: Rows): string {
  return (rows.results || []).map((row) => row.j).join(',')
}

// The file's text: {"version":1,"categories":[…],"apps":[…]}.
export async function buildIndex(db: D1Database): Promise<string> {
  try {
    const row = await db.prepare(INDEX_SQL).first<{ body: string }>()
    if (row?.body) return row.body
  } catch (err) {
    console.error('index.json as one string failed, building it from rows:', err)
  }
  const [categories, apps] = await db.batch<{ j: string }>([db.prepare(CATEGORY_ROWS_SQL), db.prepare(APP_ROWS_SQL)])
  return `{"version":1,"categories":[${joined(categories)}],"apps":[${joined(apps)}]}`
}

// Writes the file. An unchanged file is written again too: comparing it would cost more CPU than the write, which is
// one of the free plan's million R2 writes a month. no-store: the App Center keeps its copy on the computer (an hour
// fresh), and nothing between keeps another, so a stale list has one place to look.
export async function writeIndex(env: Pick<Env, 'DB' | 'MEDIA'>, now: Date = new Date()): Promise<void> {
  await env.MEDIA.put(INDEX_KEY, await buildIndex(env.DB), {
    httpMetadata: { contentType: 'application/json; charset=utf-8', cacheControl: 'no-store' },
    customMetadata: { generated: now.toISOString() },
  })
}

// After a change to an app: rewrite the file once the answer is sent. A failure is only logged; the next cron run
// writes it.
export function refreshIndexLater(env: Pick<Env, 'DB' | 'MEDIA'>, ctx: { waitUntil(promise: Promise<unknown>): void }): void {
  ctx.waitUntil(writeIndex(env).catch((err) => console.error('index.json not written:', err)))
}
