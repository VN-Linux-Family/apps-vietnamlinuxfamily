// Run: cd frontend && npm test
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { sitemapXml } from './sitemap.js'

test('the sitemap lists the main pages and every app of index.json, escaped', () => {
  const xml = sitemapXml({ apps: [{ slug: 'org.gimp.GIMP' }, { slug: 'docker' }, { slug: 'a&b c' }, { name: 'no slug' }] })
  const locs = [...xml.matchAll(/<loc>([^<]*)<\/loc>/g)].map((m) => m[1])
  assert.deepEqual(locs, [
    'https://apps.vietnamlinuxfamily.net/',
    'https://apps.vietnamlinuxfamily.net/browse',
    'https://apps.vietnamlinuxfamily.net/alternatives',
    'https://apps.vietnamlinuxfamily.net/community-help',
    'https://apps.vietnamlinuxfamily.net/app/org.gimp.GIMP',
    'https://apps.vietnamlinuxfamily.net/app/docker',
    'https://apps.vietnamlinuxfamily.net/app/a%26b%20c',
  ])
  assert.match(xml, /^<\?xml version="1.0" encoding="UTF-8"\?>\n<urlset xmlns="http:\/\/www.sitemaps.org\/schemas\/sitemap\/0.9">/)
  assert.match(sitemapXml(null), /<urlset[^>]*>\n  <url><loc>https:\/\/apps.vietnamlinuxfamily.net\/<\/loc><\/url>/)
})
