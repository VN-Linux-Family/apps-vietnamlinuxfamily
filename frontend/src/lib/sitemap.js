// /sitemap.xml (functions/sitemap.xml.js): the site's pages for search engines. The apps come from the list the CaramOS
// App Center downloads, data/v1/index.json in the media bucket, which the API's cron rewrites every 30 minutes, so a
// new app (an App Center app included) is in the sitemap without anything else to run.
export const SITE = 'https://apps.vietnamlinuxfamily.net'
export const INDEX_URL = 'https://apps-media.vietnamlinuxfamily.net/data/v1/index.json'
const PAGES = ['/', '/browse', '/alternatives', '/community-help']

const xml = (text) => text.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;')

export function sitemapXml(index) {
  const apps = (index?.apps || []).map((app) => app.slug).filter((slug) => typeof slug === 'string' && slug)
  const urls = [...PAGES, ...apps.map((slug) => `/app/${encodeURIComponent(slug)}`)]
  return `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${urls.map((path) => `  <url><loc>${xml(SITE + path)}</loc></url>`).join('\n')}
</urlset>
`
}
