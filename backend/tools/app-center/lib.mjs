// A page on this site for every app of the CaramOS App Center's catalog (owner, 2026-12-12: every App Center app has a
// page here, with the "Cài trên CaramOS" button, its install source and the warning of a community build). The App
// Center finds an app's page, and so its reviews, by the page's slug, Flathub id or app_center_id
// (caramos_app_center/reviews.py site_slug), so a page made here has the catalog id as its slug, its id and its
// app_center_id. sync.mjs runs this; the functions here touch no file, network or database, so tests can call them.
import { createHash } from 'node:crypto'

export const MEDIA_URL = 'https://apps-media.vietnamlinuxfamily.net'
export const OWNER = 'flathub-bot'   // the bot account that owns the site's imported apps (seed.sql, migrations/0004)

// The catalog's install methods and sources, as the App Center says them (caramos_app_center/catalog.py App.source).
export function sourceOf(app) {
  const [method] = Object.keys(app.install || {})
  if (method === 'recipe') return app.community ? 'community' : app.source
  if (method === 'apt') return app.caramos ? 'caramos-package' : 'ubuntu'
  return { flatpak: 'flathub', preinstalled: 'caramos', web: 'website' }[method]
}

// The package type badges of the page (app_package_types).
const PACKAGE_TYPES = {
  'vendor-apt': 'deb', 'vendor-deb': 'deb', ubuntu: 'deb', 'caramos-package': 'deb', 'vendor-appimage': 'appimage',
  'vendor-flatpak': 'flatpak',
}

// "{size}" in a catalog text, as the App Center says it (catalog.py size_words).
function sized(text, mb, vi) {
  if (!text.includes('{size}')) return text
  const words = mb < 1000 ? `${mb} MB`
    : `${(mb / 1000).toFixed(1).replace(/\.0$/, '').replace('.', vi ? ',' : '.')} GB`
  return text.replaceAll('{size}', words)
}

// Catalog text in a markdown page: no HTML (marked passes it through) and no markdown of its own.
export function plain(text) {
  return String(text).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
    .replace(/([\\`*_[\]#|])/g, '\\$1').replace(/^(\s*)([-+]|\d+\.)(\s)/gm, '$1\\$2$3')
}

const WORDS = {
  vi: { pros: 'Điểm mạnh', cons: 'Cần biết', licence: 'Giấy phép', before: 'Trước khi cài', more: 'Tìm hiểu thêm' },
  en: { pros: 'Strengths', cons: 'Good to know', licence: 'Licence', before: 'Before you install', more: 'Learn more' },
}

// The page's long description in one language, from the catalog: its strengths and downsides, its licence and, for an
// app the App Center asks about before installing it, what it asks.
export function description(app, lang) {
  const w = WORDS[lang]
  const list = (items) => items.map((item) => `- ${plain(sized(item, app.size_mb, lang === 'vi'))}`).join('\n')
  const parts = [`**${w.pros}**\n\n${list(app.pros[lang])}`, `**${w.cons}**\n\n${list(app.cons[lang])}`]
  const note = app.licence?.note?.[lang]
  if (note) parts.push(`**${w.licence}:** ${plain(note)}`)
  if (app.warning) {
    const warn = app.warning
    parts.push([
      `**${w.before}: ${plain(warn.heading[lang])}**`,
      plain(sized(warn.body[lang], app.size_mb, lang === 'vi')),
      list(warn.points[lang]),
      warn.learn_more?.[lang] ? `[${w.more}](${warn.learn_more[lang]})` : '',
    ].filter(Boolean).join('\n\n'))
  }
  return parts.join('\n\n')
}

// The page's short licence: the extra.json one, else the first "(MIT)" of the catalog's licence note, else the kind.
const LICENCE_KINDS = {
  free: 'Mã nguồn mở', freeware: 'Miễn phí, mã nguồn đóng', commercial: 'Trả phí hoặc có điều kiện',
  unknown: 'Chưa rõ giấy phép',
}

export function licence(app, extra = {}) {
  if (extra.license) return extra.license
  const named = app.licence?.note?.vi?.match(/\(((?:[A-Z][A-Za-z]*-?[0-9.]*[A-Za-z0-9.+-]*)(?: trở lên)?)\)/)
  if (named && app.licence.class === 'free') return named[1].replace(' trở lên', '+')
  return LICENCE_KINDS[app.licence?.class] || LICENCE_KINDS.unknown
}

// For another Linux: the command for an Ubuntu package; nothing for the rest (the page links to the developer's site).
export function installCommand(app) {
  const packages = app.install?.apt
  if (!packages || app.caramos) return null
  return `sudo apt install ${app.recommends === false ? '--no-install-recommends ' : ''}${packages.join(' ')}`
}

// Whether the site already has a page the App Center takes for this app: by Flathub id (or the catalog's Flathub
// alias), by app_center_id, or by a slug that is the catalog id (reviews.py site_slug). siteApps: index.json's apps.
export function hasPage(app, siteApps) {
  const keys = new Set([app.id, app.install?.flatpak, app.flathub].filter(Boolean).map((k) => k.toLowerCase()))
  return siteApps.some((site) => keys.has(String(site.slug).toLowerCase())
    || (site.flatpak_id && keys.has(site.flatpak_id.toLowerCase()))
    || site.app_center_id === app.id)
}

export const sha = (bytes) => createHash('sha256').update(bytes).digest('hex')

// The bucket key of an icon: icons/<app id>/<file id>.<ext> (src/lib/icons.ts), the file id from its bytes, so the same
// picture always has the same address and a new one a new address.
export function iconKey(appId, bytes, ext) {
  return `icons/${appId}/${sha(bytes).slice(0, 32)}.${ext}`
}

const ICON_TYPES = { png: 'image/png', svg: 'image/svg+xml', jpg: 'image/jpeg', webp: 'image/webp' }
export const ICON_MAX_BYTES = 200 * 1024   // the site's own limit for an uploaded icon (routes/upload.ts)

// The page of each catalog app the site does not have yet. icons(name) gives the bytes of a file: a catalog icon
// ("onlyoffice.png") or one of extra.json's ("tela:gcr-key.svg"). Returns { pages, skipped }: skipped are the apps left
// out, with the reason (a Flathub app comes in with the site's Flathub import, under its Flathub id).
export function plan(catalog, siteApps, extra, icons, categories) {
  const pages = []
  const skipped = []
  for (const app of catalog.apps) {
    if (hasPage(app, siteApps)) continue
    const source = sourceOf(app)
    if (source === 'flathub' || source === 'caramos') {
      skipped.push({ id: app.id, why: source === 'flathub' ? 'a Flathub app: the Flathub import adds it' : 'comes with CaramOS' })
      continue
    }
    const more = extra[app.id]
    if (!more) throw new Error(`${app.id}: add it to tools/app-center/extra.json (category, developer)`)
    if (!categories.includes(more.category)) throw new Error(`${app.id}: no category ${more.category} on the site`)
    const file = more.icon ? `tela:${more.icon}` : app.icon
    if (!file) throw new Error(`${app.id}: the catalog has a theme icon (${app.icon_name}); give extra.json an icon`)
    const bytes = icons(file)
    const ext = file.split('.').pop().toLowerCase()
    if (!ICON_TYPES[ext]) throw new Error(`${app.id}: icon ${file} is not PNG, SVG, JPG or WebP`)
    if (bytes.length > ICON_MAX_BYTES) throw new Error(`${app.id}: icon ${file} is over 200 KB`)
    const key = iconKey(app.id, bytes, ext)
    pages.push({
      id: app.id,
      slug: app.id,
      app_center_id: app.id,
      name: app.name,
      short_desc: app.summary.vi,
      short_desc_en: app.summary.en,
      description: description(app, 'vi'),
      description_en: description(app, 'en'),
      developer_name: more.developer,
      category: more.category,
      website_url: app.website || null,
      install_command: installCommand(app),
      install_source: source,
      packaged_by: source === 'community' ? (more.packaged_by || null) : null,
      license: licence(app, more),
      package_type: PACKAGE_TYPES[source] || null,
      icon: { file, key, url: `${MEDIA_URL}/${key}`, contentType: ICON_TYPES[ext], bytes },
      media_id: sha(`app-center-icon:${app.id}`).slice(0, 32),
    })
  }
  return { pages, skipped }
}

const q = (value) => (value === null || value === undefined ? 'NULL' : `'${String(value).replace(/'/g, "''")}'`)
// Line breaks as char(10): wrangler d1 execute takes the file as statements, one string per value.
const text = (value) => (value === null || value === undefined ? 'NULL'
  : String(value).split('\n').map(q).join(' || char(10) || '))

// The SQL that adds the pages. Running it again changes nothing: every row is INSERT OR IGNORE by the catalog id, so
// an app that is there already, with this slug or id, keeps its page as it is, and its package type and icon too (the
// icon row is added only to the app this file adds: its id and slug are both the catalog id).
export function toSql(pages, { header = '' } = {}) {
  const out = [header.trim()].filter(Boolean)
  for (const page of pages) {
    out.push(`-- ${page.name} (${page.install_source})`)
    out.push(`INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT ${q(page.id)}, ${q(page.slug)}, ${q(page.name)}, ${q(page.short_desc)}, ${q(page.short_desc_en)},
  ${text(page.description)},
  ${text(page.description_en)},
  ${q(page.developer_name)}, c.id, ${q(page.website_url)}, NULL, ${q(page.install_command)}, NULL, ${q(page.app_center_id)},
  ${q(page.install_source)}, ${q(page.packaged_by)}, ${q(page.license)}, 0, '${OWNER}'
FROM categories c WHERE c.slug = ${q(page.category)}
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = ${q(page.slug)} OR id = ${q(page.id)});`)
    if (page.package_type) {
      out.push(`INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, ${q(page.package_type)} FROM apps WHERE id = ${q(page.id)} AND slug = ${q(page.slug)}
  AND user_id = '${OWNER}' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = ${q(page.id)});`)
    }
    out.push(`INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT ${q(page.media_id)}, id, 'icon', ${q(page.icon.url)}, 0 FROM apps WHERE id = ${q(page.id)} AND slug = ${q(page.slug)}
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = ${q(page.id)} AND type = 'icon');`)
  }
  return `${out.join('\n\n')}\n`
}
