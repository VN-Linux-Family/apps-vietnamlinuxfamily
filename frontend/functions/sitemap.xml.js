// Cloudflare Pages Function for /sitemap.xml (src/lib/sitemap.js). Cloudflare keeps the list for 30 minutes and the
// answer for an hour.
import { INDEX_URL, sitemapXml } from '../src/lib/sitemap.js'

export async function onRequestGet() {
  const res = await fetch(INDEX_URL, { cf: { cacheTtl: 1800, cacheEverything: true } })
  if (!res.ok) return new Response('sitemap not available', { status: 503, headers: { 'Retry-After': '600' } })
  return new Response(sitemapXml(await res.json()), {
    headers: { 'Content-Type': 'application/xml; charset=utf-8', 'Cache-Control': 'public, max-age=3600' },
  })
}
