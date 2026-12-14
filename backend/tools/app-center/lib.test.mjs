// Run: cd backend && npm test
// Pages for the App Center's apps (lib.mjs): which apps get one, what the page says, and that the SQL only ever adds.
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { DatabaseSync } from 'node:sqlite'
import { description, hasPage, installCommand, licence, plain, plan, sourceOf, toSql } from './lib.mjs'
import { buildIndex } from '../../src/lib/dump.ts'

const SCHEMA = readFileSync(new URL('../../schema.sql', import.meta.url), 'utf8')
const CATEGORIES = ['network', 'development', 'graphics', 'audiovideo', 'office', 'game', 'system', 'education',
  'security', 'communication', 'science', 'utility']

const both = (vi, en = vi) => ({ vi, en })
const app = (id, install, more = {}) => ({
  id, name: id.toUpperCase(), category: 'tools', install, summary: both(`Tóm tắt ${id}`, `Summary ${id}`),
  pros: both([`Ưu ${id}`], [`Pro ${id}`]), cons: both(['Tốn {size}'], ['Takes {size}']), size_mb: 1600,
  licence: { class: 'free', note: both('Mã nguồn mở (MIT), miễn phí.', 'Open source (MIT).') }, icon: `${id}.png`,
  ...more,
})
const CATALOG = {
  apps: [
    app('gimp', { flatpak: 'org.gimp.GIMP' }),
    app('vlc', { apt: ['vlc'] }, { flathub: 'org.videolan.VLC' }),
    app('zalo-full', { recipe: 'zalo-full' }, { community: true, warning: {
      heading: both('Cài bản cộng đồng?'), body: both('Hãng <b>không</b> làm bản cho Linux.'),
      points: both(['Điểm *một*']), learn_more: both('https://example.com/zalo') } }),
    app('chitup-office', { recipe: 'chitup-office' }, { source: 'vendor-appimage' }),
    app('docker', { recipe: 'docker' }, { source: 'vendor-apt' }),
    app('notion', { recipe: 'notion' }, { source: 'vendor-flatpak' }),
    app('klavaro', { apt: ['klavaro'] }),
    app('pinyin', { apt: ['fcitx5-pinyin', 'fcitx5-table'] }, { recommends: false }),
    app('caramos-ky-so', { apt: ['caramos-ky-so'] }, { caramos: true, icon: undefined, icon_name: 'gcr-key' }),
    app('minimouse', { web: { url: 'https://www.minimouse.us/', hosts: ['minimouse.us'] } }),
    app('nemo', { preinstalled: true }),
    app('new-thing', { recipe: 'new-thing' }, { source: 'cli' }),
  ],
}
const SITE = [
  { slug: 'org.gimp.GIMP', flatpak_id: 'org.gimp.GIMP' },
  { slug: 'org.videolan.vlc', flatpak_id: 'org.videolan.vlc' },   // the catalog's alias, another case
  { slug: 'zalo-for-linux', app_center_id: 'zalo-full' },
  { slug: 'chitup-office' },
]
const EXTRA = {
  docker: { category: 'development', developer: 'Docker' },
  notion: { category: 'office', developer: 'Notion Labs', license: 'Miễn phí' },
  klavaro: { category: 'education', developer: 'Felipe Castro' },
  pinyin: { category: 'utility', developer: 'Fcitx' },
  'caramos-ky-so': { category: 'office', developer: 'Việt Nam Linux Family', icon: 'gcr-key.svg' },
  minimouse: { category: 'education', developer: 'MiniMouse' },
  'new-thing': { category: 'development', developer: 'Someone' },
}
const ICON = Buffer.from('<svg xmlns="http://www.w3.org/2000/svg"/>')
const icons = () => ICON

function database() {
  const db = new DatabaseSync(':memory:')
  db.exec(SCHEMA)
  db.exec(`INSERT INTO categories (id, slug, name_vi, name_en) VALUES ${CATEGORIES.map((s, i) => `(${i + 1}, '${s}', '${s}', '${s}')`).join(', ')};
    INSERT INTO users (id, email, password_hash, salt, display_name, role) VALUES ('flathub-bot', 'bot@flathub.org', '', '', 'Flathub Bot', 'admin');
    INSERT INTO users (id, email, password_hash, salt, display_name) VALUES ('m1', 'm1@example.com', '', '', 'Member');`)
  return db
}
const d1 = (db) => ({ prepare: (sql) => ({ first: async () => db.prepare(sql).get() ?? null, all: async () => ({ results: db.prepare(sql).all() }) }) })

test('the install source of each kind of catalog app, as the App Center says it', () => {
  const by = Object.fromEntries(CATALOG.apps.map((a) => [a.id, sourceOf(a)]))
  assert.deepEqual(by, {
    gimp: 'flathub', vlc: 'ubuntu', 'zalo-full': 'community', 'chitup-office': 'vendor-appimage', docker: 'vendor-apt',
    notion: 'vendor-flatpak', klavaro: 'ubuntu', pinyin: 'ubuntu', 'caramos-ky-so': 'caramos-package', minimouse: 'website',
    nemo: 'caramos', 'new-thing': 'cli',
  })
})

test('an app has a page by its Flathub id or alias (any case), its app_center_id, or a slug that is its id', () => {
  const has = (id) => hasPage(CATALOG.apps.find((a) => a.id === id), SITE)
  assert.equal(has('gimp'), true)
  assert.equal(has('vlc'), true)
  assert.equal(has('zalo-full'), true)
  assert.equal(has('chitup-office'), true)
  assert.equal(has('docker'), false)
  assert.equal(hasPage(app('x', { recipe: 'x' }), [{ slug: 'y', app_center_id: 'z' }]), false)
})

test('plan: a page for each app without one; Flathub and CaramOS\'s own apps are left out', () => {
  const { pages, skipped } = plan({ apps: CATALOG.apps.filter((a) => a.id !== 'zalo-full') }, SITE, EXTRA, icons, CATEGORIES)
  assert.deepEqual(pages.map((p) => p.id), ['docker', 'notion', 'klavaro', 'pinyin', 'caramos-ky-so', 'minimouse', 'new-thing'])
  assert.deepEqual(skipped, [{ id: 'nemo', why: 'comes with CaramOS' }])
  const docker = pages[0]
  assert.equal(docker.slug, 'docker')
  assert.equal(docker.app_center_id, 'docker')
  assert.equal(docker.install_source, 'vendor-apt')
  assert.equal(docker.package_type, 'deb')
  assert.equal(docker.license, 'MIT')
  assert.equal(docker.short_desc, 'Tóm tắt docker')
  assert.match(docker.icon.key, /^icons\/docker\/[0-9a-f]{32}\.png$/)
  assert.equal(docker.icon.url, `https://apps-media.vietnamlinuxfamily.net/${docker.icon.key}`)
  assert.equal(pages[1].license, 'Miễn phí', 'extra.json wins')
  assert.equal(pages[1].package_type, 'flatpak')
  assert.equal(pages[4].icon.file, 'tela:gcr-key.svg')
  assert.equal(pages[4].install_command, null, 'a CaramOS package has no command for other systems')
  assert.equal(pages[5].package_type, null)
})

test('plan: a new app without an extra.json entry, a category the site lacks or a big icon stops the sync', () => {
  assert.throws(() => plan({ apps: [app('nobody', { recipe: 'n' }, { source: 'cli' })] }, [], EXTRA, icons, CATEGORIES), /extra\.json/)
  assert.throws(() => plan({ apps: [CATALOG.apps[4]] }, [], { docker: { category: 'tools', developer: 'D' } }, icons, CATEGORIES), /category/)
  assert.throws(() => plan({ apps: [CATALOG.apps[4]] }, [], EXTRA, () => Buffer.alloc(300 * 1024), CATEGORIES), /200 KB/)
  assert.throws(() => plan({ apps: [CATALOG.apps[8]] }, [], { 'caramos-ky-so': { category: 'office', developer: 'V' } }, icons, CATEGORIES), /theme icon/)
})

test('a community build names its packager; the page tells what the App Center asks before installing', () => {
  const zalo = CATALOG.apps.find((a) => a.id === 'zalo-full')
  const { pages } = plan({ apps: [zalo] }, [], { 'zalo-full': { category: 'network', developer: 'VNLF', packaged_by: 'VNLF' } }, icons, CATEGORIES)
  assert.equal(pages[0].install_source, 'community')
  assert.equal(pages[0].packaged_by, 'VNLF')
  const vi = description(zalo, 'vi')
  assert.match(vi, /\*\*Trước khi cài: Cài bản cộng đồng\?\*\*/)
  assert.match(vi, /Hãng &lt;b&gt;không&lt;\/b&gt; làm bản cho Linux\./, 'no HTML from the catalog')
  assert.match(vi, /- Điểm \\\*một\\\*/, 'no markdown from the catalog')
  assert.match(vi, /\[Tìm hiểu thêm\]\(https:\/\/example\.com\/zalo\)/)
  assert.match(vi, /- Tốn 1,6 GB/, '{size} as the App Center says it')
  assert.match(description(zalo, 'en'), /- Takes 1\.6 GB/)
})

test('commands for other systems, licences, plain text', () => {
  assert.equal(installCommand(CATALOG.apps[6]), 'sudo apt install klavaro')
  assert.equal(installCommand(CATALOG.apps[7]), 'sudo apt install --no-install-recommends fcitx5-pinyin fcitx5-table')
  assert.equal(installCommand(CATALOG.apps[4]), null)
  assert.equal(licence({ licence: { class: 'free', note: both('Mã nguồn mở (GPL-3.0 trở lên).') } }), 'GPL-3.0+')
  assert.equal(licence({ licence: { class: 'freeware', note: both('Miễn phí (xem điều khoản).') } }), 'Miễn phí, mã nguồn đóng')
  assert.equal(plain('- 1. a_b [x](y) # z'), '\\- 1. a\\_b \\[x\\](y) \\# z')
})

test('the SQL adds each page once, and never touches a page that is already there', () => {
  const db = database()
  // A member made a "docker" page before the sync: it stays as it is, with its own icon and no package type.
  db.exec(`INSERT INTO apps (id, slug, name, category_id, user_id) VALUES ('m-docker', 'docker', 'My Docker', 2, 'm1');
    INSERT INTO app_media (id, app_id, type, image_url) VALUES ('mm', 'm-docker', 'icon', 'https://example.com/d.png')`)
  const { pages } = plan({ apps: CATALOG.apps.filter((a) => a.id !== 'zalo-full') }, SITE, EXTRA, icons, CATEGORIES)
  const sql = toSql(pages)
  db.exec(sql)
  db.exec(sql)
  const rows = db.prepare('SELECT id, slug, name, app_center_id, install_source, user_id FROM apps ORDER BY slug').all()
  assert.deepEqual(rows.map((r) => r.slug), ['caramos-ky-so', 'docker', 'klavaro', 'minimouse', 'new-thing', 'notion', 'pinyin'])
  const docker = rows.find((r) => r.slug === 'docker')
  assert.deepEqual({ ...docker }, { id: 'm-docker', slug: 'docker', name: 'My Docker', app_center_id: null, install_source: null, user_id: 'm1' })
  assert.equal(db.prepare("SELECT COUNT(*) AS n FROM app_media WHERE app_id = 'm-docker'").get().n, 1)
  assert.equal(db.prepare("SELECT image_url FROM app_media WHERE app_id = 'm-docker'").get().image_url, 'https://example.com/d.png')
  assert.equal(db.prepare("SELECT COUNT(*) AS n FROM app_package_types WHERE app_id = 'm-docker'").get().n, 0)
  assert.equal(db.prepare("SELECT COUNT(*) AS n FROM app_media WHERE type = 'icon'").get().n, 7)
  assert.equal(db.prepare("SELECT COUNT(*) AS n FROM app_package_types").get().n, 4)
  const notion = db.prepare("SELECT * FROM apps WHERE slug = 'notion'").get()
  assert.equal(notion.description.split('\n')[0], '**Điểm mạnh**', 'line breaks survive')
  assert.equal(notion.app_center_id, 'notion')
  assert.equal(notion.install_source, 'vendor-flatpak')
})

test('the pages are in the App Center\'s list (index.json) with their app_center_id', async () => {
  const db = database()
  const { pages } = plan({ apps: CATALOG.apps.filter((a) => a.id !== 'zalo-full') }, SITE, EXTRA, icons, CATEGORIES)
  db.exec(toSql(pages))
  const index = JSON.parse(await buildIndex(d1(db)))
  const listed = Object.fromEntries(index.apps.map((a) => [a.slug, a]))
  for (const page of pages) {
    assert.equal(listed[page.slug]?.app_center_id, page.id, page.id)
    assert.equal(listed[page.slug].icon_url, page.icon.url)
  }
  // The App Center's lookup (reviews.py site_slug) now finds every one of them.
  for (const a of CATALOG.apps.filter((x) => !['zalo-full', 'nemo'].includes(x.id))) {
    assert.ok(hasPage(a, [...SITE, ...index.apps]), a.id)
  }
})

test('the committed app-center-apps.sql runs on the schema, twice', () => {
  const db = database()
  const sql = readFileSync(new URL('./app-center-apps.sql', import.meta.url), 'utf8')
  db.exec(sql)
  const n = db.prepare("SELECT COUNT(*) AS n FROM apps WHERE app_center_id = slug AND user_id = 'flathub-bot'").get().n
  assert.ok(n > 0)
  db.exec(sql)
  assert.equal(db.prepare('SELECT COUNT(*) AS n FROM apps').get().n, n)
  assert.equal(db.prepare("SELECT COUNT(*) AS n FROM app_media WHERE type = 'icon'").get().n, n)
})

test('extra.json: a site category and a developer for every app', () => {
  const extra = JSON.parse(readFileSync(new URL('./extra.json', import.meta.url), 'utf8')).apps
  for (const [id, more] of Object.entries(extra)) {
    assert.ok(CATEGORIES.includes(more.category), `${id}: ${more.category}`)
    assert.ok(more.developer, id)
    if (more.icon) readFileSync(new URL(`./icons/${more.icon}`, import.meta.url))
  }
})

test('migration 0013: the longer list of install sources, the values kept, the reviews kept', () => {
  const db = new DatabaseSync(':memory:')
  db.exec('PRAGMA foreign_keys = ON')
  // The schema as it was before: install_source with the list of migrations/0006.
  const before = SCHEMA.replace(/install_source TEXT CHECK\(install_source IN \([^)]*\)\)/,
    "install_source TEXT CHECK(install_source IN ('vendor-apt', 'vendor-deb', 'vendor-appimage', 'vendor-archive', 'cli', 'wine', 'ubuntu', 'caramos-package', 'community'))")
  assert.notEqual(before, SCHEMA)
  db.exec(before)
  db.exec(`INSERT INTO categories (id, slug, name_vi, name_en) VALUES (1, 'office', 'Văn phòng', 'Office');
    INSERT INTO users (id, email, password_hash, salt, display_name) VALUES ('u', 'u@example.com', '', '', 'U');
    INSERT INTO apps (id, slug, name, category_id, user_id, install_source, packaged_by) VALUES ('c', 'chitup-office', 'CHITUP', 1, 'u', 'vendor-appimage', NULL);
    INSERT INTO apps (id, slug, name, category_id, user_id, install_source, packaged_by) VALUES ('z', 'zalo-for-linux', 'Zalo', 1, 'u', 'community', 'VNLF');
    INSERT INTO reviews (id, app_id, user_id, rating, content) VALUES ('r', 'z', 'u', 5, 'Tốt');`)
  assert.throws(() => db.exec("UPDATE apps SET install_source = 'website' WHERE id = 'c'"), /CHECK/)
  db.exec(readFileSync(new URL('../../migrations/0013_install_source_more.sql', import.meta.url), 'utf8'))
  assert.deepEqual(db.prepare('SELECT id, install_source, packaged_by FROM apps ORDER BY id').all().map((r) => ({ ...r })),
    [{ id: 'c', install_source: 'vendor-appimage', packaged_by: null }, { id: 'z', install_source: 'community', packaged_by: 'VNLF' }])
  for (const source of ['website', 'vendor-flatpak', 'caramos']) db.exec(`UPDATE apps SET install_source = '${source}' WHERE id = 'c'`)
  assert.throws(() => db.exec("UPDATE apps SET install_source = 'elsewhere' WHERE id = 'c'"), /CHECK/)
  assert.equal(db.prepare('SELECT COUNT(*) AS n FROM reviews').get().n, 1)
})
