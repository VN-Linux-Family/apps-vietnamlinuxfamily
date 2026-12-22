// Small helpers shared by the alternatives, installers and moderation routes.
import type { Context } from 'hono'
import type { Env } from '../types'

type Ctx = Context<{ Bindings: Env }>

// The CaramOS App Center's User-Agent: `CaramOS-App-Center/<version>` (caramos_app_center/apps_api.py).
export const APP_CENTER_AGENT = 'CaramOS-App-Center/'

// Public GET answers are kept in Cloudflare's edge cache for `seconds` (no KV writes). Requests that
// carry a sign-in token are never cached: members see their own votes and fresh counts. Neither are the App
// Center's: it keeps what it reads on the computer, and with one cache a stale answer has one place to look.
export async function cachedJson(c: Ctx, seconds: number, build: () => Promise<unknown>): Promise<Response> {
  const signedIn = !!c.req.header('Authorization')
  const appCenter = (c.req.header('User-Agent') ?? '').startsWith(APP_CENTER_AGENT)
  const shared = !signedIn && !appCenter
  const cache = shared && typeof caches !== 'undefined' ? (caches as unknown as { default: Cache }).default : null
  const key = new Request(c.req.url, { method: 'GET' })
  if (cache) {
    const hit = await cache.match(key)
    if (hit) return new Response(hit.body, hit)
  }
  const data = await build()
  if (data === null) return c.json({ error: 'Not found' }, 404)
  const res = new Response(JSON.stringify(data), {
    headers: {
      'Content-Type': 'application/json; charset=utf-8',
      'Cache-Control': signedIn ? 'private, no-store' : appCenter ? 'no-store' : `public, max-age=${seconds}`,
    },
  })
  if (cache) c.executionCtx.waitUntil(cache.put(key, res.clone()))
  return res
}

// Drops one cached public answer from this data centre's edge cache; the other data centres keep theirs until it
// expires (seconds to minutes). No KV: its free plan allows 1,000 writes and deletes a day.
export async function forgetCached(c: Ctx, path: string): Promise<void> {
  const cache = typeof caches !== 'undefined' ? (caches as unknown as { default: Cache }).default : null
  if (!cache) return
  try {
    await cache.delete(new Request(new URL(path, c.req.url).toString(), { method: 'GET' }))
  } catch {
    // a cache that cannot be cleared only serves the old answer a little longer
  }
}

// Placeholders for an IN (...) list.
export function marks(values: unknown[]): string {
  return values.map(() => '?').join(',')
}

export function newId(): string {
  return crypto.randomUUID().replace(/-/g, '')
}

export async function sha256Hex(text: string): Promise<string> {
  const digest = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(text))
  return [...new Uint8Array(digest)].map(b => b.toString(16).padStart(2, '0')).join('')
}

// Plain text from people or computers: one line, no control characters, trimmed, at most max chars.
export function cleanText(value: unknown, max: number): string {
  if (typeof value !== 'string') return ''
  return value.replace(/[\u0000-\u001f\u007f]+/g, ' ').replace(/\s+/g, ' ').trim().slice(0, max)
}

// Text of several lines (a comment): lines kept, at most one empty line in a row, no other control characters, at most
// max characters.
export function cleanBlock(value: unknown, max: number): string {
  if (typeof value !== 'string') return ''
  return value.replace(/\r\n?/g, '\n').replace(/\t/g, '  ').replace(/[\u0000-\u0009\u000b-\u001f\u007f\u202a-\u202e\u2066-\u2069]+/g, '')
    .split('\n').map(line => line.trimEnd()).join('\n').replace(/\n{3,}/g, '\n\n').trim().slice(0, max)
}

// How many rows the member wrote into a table in the last day, for daily limits.
export async function countToday(db: D1Database, table: string, column: string, userId: string): Promise<number> {
  const row = await db.prepare(`SELECT COUNT(*) AS n FROM ${table} WHERE ${column} = ? AND created_at > datetime('now', '-1 day')`)
    .bind(userId).first<{ n: number }>()
  return row?.n || 0
}
