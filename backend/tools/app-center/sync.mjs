#!/usr/bin/env node
// Adds a page on this site for every CaramOS App Center app that has none (lib.mjs says how a page is made).
//
//   cd backend
//   node tools/app-center/sync.mjs --app-center ../../CaramOS-app-center            # writes app-center-apps.sql
//   node tools/app-center/sync.mjs --app-center ../../CaramOS-app-center --upload   # and puts the icons in R2
//   npx wrangler d1 execute vnlf-db --remote --file=tools/app-center/app-center-apps.sql
//
// --app-center: a checkout of VN-Linux-Family/CaramOS-app-center (its usr/share/caramos-app-center/catalog.json and
// icons/). --index: the site's list of apps, data/v1/index.json (default: the live one), to leave out the apps that
// have a page already. Every new app needs an entry in extra.json (category, developer). The SQL only adds rows that
// are not there, so running it again, or after the next sync, changes nothing on the pages already made. The icons go
// to R2 at an address made from their bytes (lib.mjs iconKey); one already there is not sent again. The cron trigger
// rewrites index.json within 30 minutes, and the App Center then finds the new pages.
import { readFileSync, writeFileSync } from 'node:fs'
import { execFileSync } from 'node:child_process'
import { dirname, join } from 'node:path'
import { fileURLToPath } from 'node:url'
import { parseArgs } from 'node:util'
import { plan, toSql, MEDIA_URL } from './lib.mjs'

const HERE = dirname(fileURLToPath(import.meta.url))
const INDEX_URL = `${MEDIA_URL}/data/v1/index.json`
const BUCKET = 'vnlf-app-media'

const { values: args } = parseArgs({
  options: {
    'app-center': { type: 'string' },
    index: { type: 'string', default: INDEX_URL },
    out: { type: 'string', default: join(HERE, 'app-center-apps.sql') },
    upload: { type: 'boolean', default: false },
    help: { type: 'boolean', default: false },
  },
})
if (args.help || !args['app-center']) {
  console.log('usage: node tools/app-center/sync.mjs --app-center <CaramOS-app-center checkout> [--index <file or URL>] [--out <file>] [--upload]')
  process.exit(args.help ? 0 : 2)
}

const data = join(args['app-center'], 'usr/share/caramos-app-center')
const catalog = JSON.parse(readFileSync(join(data, 'catalog.json'), 'utf8'))
const extra = JSON.parse(readFileSync(join(HERE, 'extra.json'), 'utf8')).apps
const index = /^https:/.test(args.index)
  ? await (await fetch(args.index, { headers: { 'cache-control': 'no-cache' } })).json()
  : JSON.parse(readFileSync(args.index, 'utf8'))

const iconPath = (name) => (name.startsWith('tela:') ? join(HERE, 'icons', name.slice(5)) : join(data, 'icons', name))
const { pages, skipped } = plan(catalog, index.apps, extra, (name) => readFileSync(iconPath(name)),
  index.categories.map((c) => c.slug))

let commit = ''
try {
  commit = execFileSync('git', ['-C', args['app-center'], 'rev-parse', '--short', 'HEAD'], { encoding: 'utf8' }).trim()
} catch {
  // Not a git checkout: the header says so.
}
const header = `-- Pages for the CaramOS App Center's apps that the site had no page for, made by tools/app-center/sync.mjs
-- from catalog.json of CaramOS-app-center ${commit || '(no git commit)'} and extra.json. ${pages.length} apps.
--   npx wrangler d1 execute vnlf-db --remote --file=tools/app-center/app-center-apps.sql
-- Only adds what is not there (INSERT OR IGNORE, NOT EXISTS): pages already on the site stay as they are.`
writeFileSync(args.out, toSql(pages, { header }))

console.log(`catalog: ${catalog.apps.length} apps; on the site already: ${catalog.apps.length - pages.length - skipped.length}; new pages: ${pages.length}`)
for (const s of skipped) console.log(`  left out ${s.id}: ${s.why}`)
console.log(`wrote ${args.out}`)

if (args.upload) {
  for (const page of pages) {
    const there = await fetch(page.icon.url, { method: 'HEAD' })
    if (there.ok) continue
    execFileSync('npx', ['wrangler', 'r2', 'object', 'put', `${BUCKET}/${page.icon.key}`, '--remote',
      `--file=${iconPath(page.icon.file)}`, `--content-type=${page.icon.contentType}`], { stdio: ['ignore', 'ignore', 'inherit'] })
    console.log(`  icon ${page.icon.key}`)
  }
}
