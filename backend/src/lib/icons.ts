// Icons uploaded to the site. Each upload gets a new address, icons/<app id>/<file id>.<ext>, as screenshots do, and
// the bytes at an address never change. A copy kept anywhere (Cloudflare's edge, a browser, the CaramOS App Center,
// which keeps icons for 30 days) can then never be an old picture: a new icon is a new address, and the app's data
// names it. Until December 2026 the address was icons/<app id>.<ext>, and a new upload wrote over it.
import type { Env } from '../types'

const BEFORE = ['png', 'jpg', 'webp', 'svg']

export function iconKey(appId: string, fileId: string, ext: string): string {
  return `icons/${appId}/${fileId}.${ext}`
}

// The bucket key of a URL on the media domain; null for any other URL (an icon on Flathub or on the app's own site).
export function mediaKey(publicUrl: string, url: string | null | undefined): string | null {
  const prefix = `${publicUrl}/`
  return url?.startsWith(prefix) ? url.slice(prefix.length) : null
}

// The URL of the app's icon, or null.
export async function iconUrl(db: D1Database, appId: string): Promise<string | null> {
  const row = await db.prepare("SELECT image_url FROM app_media WHERE app_id = ? AND type = 'icon'")
    .bind(appId).first<{ image_url: string }>()
  return row?.image_url ?? null
}

// Deletes the app's icons in the bucket, at either address, except the keys in `keep`, and returns the keys deleted.
export async function deleteIcons(bucket: Pick<R2Bucket, 'list' | 'delete'>, appId: string,
                                  keep: (string | null)[] = []): Promise<string[]> {
  const listed = await bucket.list({ prefix: `icons/${appId}` })
  const keys = listed.objects.map((object) => object.key)
    .filter((key) => key.startsWith(`icons/${appId}/`) || BEFORE.some((ext) => key === `icons/${appId}.${ext}`))
    .filter((key) => !keep.includes(key))
  if (keys.length) await bucket.delete(keys)
  return keys
}

// After an upload, once the answer is sent: deletes the app's older icons. The icons in `keepUrls` stay (the new one,
// and the one it replaces: pages and App Centers that read the app before still show that one until they read it
// again), and so does the icon the app has by then, should two uploads cross. A failure is only logged; the next
// upload deletes what is left.
export function deleteOldIconsLater(env: Pick<Env, 'DB' | 'MEDIA' | 'R2_PUBLIC_URL'>,
                                    ctx: { waitUntil(promise: Promise<unknown>): void },
                                    appId: string, keepUrls: (string | null)[]): void {
  ctx.waitUntil(iconUrl(env.DB, appId)
    .then((now) => deleteIcons(env.MEDIA, appId, [...keepUrls, now].map((url) => mediaKey(env.R2_PUBLIC_URL, url))))
    .catch((err) => console.error('old icons not deleted:', err)))
}
