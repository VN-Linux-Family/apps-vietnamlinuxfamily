#!/usr/bin/env node
// Builds migrations/0003_alternatives_seed.sql: the old frontend list (legacy-alternatives.js)
// with the changes in curation.mjs, ready for the tables of migrations/0002_alternatives.sql.
//
//   node tools/alternatives/make-seed.mjs                      write the seed file
//   node tools/alternatives/make-seed.mjs --apps APPS.sql      also report app ids missing from an
//                                                              export of the apps table
//   node tools/alternatives/make-seed.mjs --apps APPS.sql --suggest-same
//                                                              print pairs that look like the same
//                                                              software, to review into SAME
// Export the apps table with:
//   npx wrangler d1 export vnlf-db --remote --table apps --no-schema --output APPS.sql
import { createHash } from 'node:crypto'
import { readFileSync, writeFileSync } from 'node:fs'
import { fileURLToPath } from 'node:url'
import { alternatives as legacy } from './legacy-alternatives.js'
import * as curation from './curation.mjs'
import { nameKey, slugify } from '../../src/lib/names.ts'

const SEED_PATH = fileURLToPath(new URL('../../migrations/0003_alternatives_seed.sql', import.meta.url))

// The list as software entries: { name, slug, vendor, category, names, installerNames, apps }.
export function buildList(c = curation, old = legacy) {
  const entries = new Map()
  const entry = (name) => {
    if (!entries.has(name)) {
      entries.set(name, { name, vendor: null, category: null, names: [], installerNames: [], apps: [] })
    }
    return entries.get(name)
  }
  const addApps = (e, apps) => { for (const app of apps) if (!e.apps.includes(app)) e.apps.push(app) }

  // Main entries first, so their own apps keep the lead when another name is joined in.
  const kept = Object.keys(old).filter(name => !c.DROP.includes(name))
  for (const name of [...kept.filter(n => !c.MERGE[n]), ...kept.filter(n => c.MERGE[n])]) {
    const main = c.MERGE[name] || name
    const e = entry(main)
    if (name !== main) e.names.push(name)
    e.category ??= c.CATEGORY[old[name].category] || old[name].category
    addApps(e, old[name].apps)
  }
  for (const added of c.ADDED) {
    if (entries.has(added.name)) throw new Error(`ADDED ${added.name} is already in the list`)
    const e = entry(added.name)
    e.vendor = added.vendor || null
    e.category = added.category
    e.names.push(...(added.names || []))
    addApps(e, added.apps)
  }
  for (const [main, apps] of Object.entries(c.MORE_APPS)) {
    if (!entries.has(main)) throw new Error(`MORE_APPS: no entry ${main}`)
    const e = entries.get(main)
    e.apps = [...apps, ...e.apps.filter(app => !apps.includes(app))]
  }
  for (const [main, names] of Object.entries(c.OTHER_NAMES)) {
    if (!entries.has(main)) throw new Error(`OTHER_NAMES: no entry ${main}`)
    entries.get(main).names.push(...names)
  }
  for (const [main, names] of Object.entries(c.INSTALLER_NAMES)) {
    if (!entries.has(main)) throw new Error(`INSTALLER_NAMES: no entry ${main}`)
    entries.get(main).installerNames.push(...names)
  }
  for (const [vendor, mains] of Object.entries(c.VENDORS)) {
    for (const main of mains) {
      if (!entries.has(main)) throw new Error(`VENDORS ${vendor}: no entry ${main}`)
      entries.get(main).vendor ??= vendor
    }
  }
  for (const [main, apps] of Object.entries(c.SAME)) {
    if (!entries.has(main)) throw new Error(`SAME: no entry ${main}`)
    for (const app of apps) {
      if (!entries.get(main).apps.includes(app)) throw new Error(`SAME: ${main} has no app ${app}`)
    }
  }
  const list = [...entries.values()].map(e => ({ ...e, slug: slugify(e.name), same: c.SAME[e.name] || [] }))
  const slugs = new Set()
  for (const e of list) {
    if (slugs.has(e.slug)) throw new Error(`two entries have the slug ${e.slug}`)
    slugs.add(e.slug)
  }
  return list
}

// Every name as { key, software, name, shown }. A key belongs to the first entry that has it;
// later ones are reported, so the list never gives two answers for one name.
export function nameRows(list) {
  const owner = new Map()
  const rows = []
  const conflicts = []
  for (const e of list) {
    const names = [[e.name, 1], ...e.names.map(n => [n, 1]), ...e.installerNames.map(n => [n, 0])]
    for (const [name, shown] of names) {
      const key = nameKey(name)
      if (key.length < 2) continue
      if (owner.has(key)) {
        if (owner.get(key) !== e.slug) conflicts.push(`${name} (${e.name}) is already a name of ${owner.get(key)}`)
        continue
      }
      owner.set(key, e.slug)
      rows.push({ key, software: e.slug, name, shown })
    }
  }
  return { rows, conflicts }
}

const id = (text) => createHash('sha256').update(text).digest('hex').slice(0, 32)
const q = (value) => (value === null || value === undefined ? 'NULL' : `'${String(value).replace(/'/g, "''")}'`)

export function seedSql(list) {
  const { rows, conflicts } = nameRows(list)
  if (conflicts.length) throw new Error(`name conflicts:\n${conflicts.join('\n')}`)
  const out = [
    '-- 0003: the first list of alternatives, built by tools/alternatives/make-seed.mjs from the old',
    '-- frontend list and tools/alternatives/curation.mjs. Do not edit by hand: change curation.mjs and',
    '-- run the tool again. Run after 0002_alternatives.sql; running it again changes nothing.',
    '-- An alternative whose app is not on the site is skipped (the SELECT finds no app).',
    '',
  ]
  for (const e of list) {
    const sid = id(`software:${e.slug}`)
    out.push(`-- ${e.name}`)
    out.push(`INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES (${q(sid)}, ${q(e.slug)}, ${q(e.name)}, ${q(e.vendor)}, (SELECT id FROM categories WHERE slug = ${q(e.category)}), 'approved');`)
    for (const row of rows.filter(r => r.software === e.slug)) {
      out.push(`INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES (${q(row.key)}, ${q(sid)}, ${q(row.name)}, ${row.shown});`)
    }
    e.apps.forEach((app, rank) => {
      const same = e.same.includes(app) ? 1 : 0
      out.push(`INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT ${q(id(`alternative:${e.slug}:${app}`))}, ${q(sid)}, id, ${same}, ${rank + 1} FROM apps WHERE id = ${q(app)} OR slug = ${q(app)} LIMIT 1;`)
    })
  }
  return out.join('\n') + '\n'
}

// { id, slug, name } of every app in a `wrangler d1 export --table apps` file.
function readAppsExport(path) {
  const text = readFileSync(path, 'utf8')
  const apps = []
  for (const m of text.matchAll(/VALUES\('((?:[^']|'')*)','((?:[^']|'')*)','((?:[^']|'')*)'/g)) {
    apps.push({ id: m[1].replace(/''/g, "'"), slug: m[2].replace(/''/g, "'"), name: m[3].replace(/''/g, "'") })
  }
  return apps
}

const GENERIC_ID_PARTS = new Set(['org', 'com', 'io', 'net', 'dev', 'app', 'github', 'gitlab', 'desktop', 'gnome', 'kde'])

function main(args) {
  const list = buildList()
  writeFileSync(SEED_PATH, seedSql(list))
  const altCount = list.reduce((n, e) => n + e.apps.length, 0)
  console.log(`wrote ${SEED_PATH}: ${list.length} software, ${altCount} alternatives`)

  const at = args.indexOf('--apps')
  if (at === -1) return
  const apps = readAppsExport(args[at + 1])
  const find = (ref) => apps.find(a => a.id === ref || a.slug === ref)
  const missing = [...new Set(list.flatMap(e => e.apps).filter(ref => !find(ref)))]
  console.log(`apps in the export: ${apps.length}; referenced but missing (skipped by the seed): ${missing.length}`)
  if (missing.length) console.log('  ' + missing.join('\n  '))

  if (args.includes('--suggest-same')) {
    console.log('\nlook like the same software (review, then copy into SAME):')
    for (const e of list) {
      const keys = new Set([e.name, ...e.names].map(nameKey))
      for (const ref of e.apps) {
        const app = find(ref)
        if (!app) continue
        const parts = app.id.toLowerCase().split('.').filter(p => !GENERIC_ID_PARTS.has(p))
        if (keys.has(nameKey(app.name)) || parts.includes(nameKey(e.name))) {
          console.log(`  ${JSON.stringify(e.name)}: ${JSON.stringify(ref)},   // ${app.name}`)
        }
      }
    }
  }
}

if (process.argv[1] === fileURLToPath(import.meta.url)) main(process.argv.slice(2))
