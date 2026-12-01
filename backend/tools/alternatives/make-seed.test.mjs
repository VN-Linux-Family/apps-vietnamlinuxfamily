import { test } from 'node:test'
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { buildList, nameRows, seedSql } from './make-seed.mjs'
import { ADDED } from './curation.mjs'
import { nameKey } from '../../src/lib/names.ts'

const list = buildList()
const bySlug = Object.fromEntries(list.map(e => [e.slug, e]))

test('entries that were another name are joined into one', () => {
  const word = bySlug['microsoft-word']
  assert.ok(word.names.includes('Word'))
  assert.equal(bySlug['word'], undefined)
  const premiere = bySlug['adobe-premiere-pro']
  assert.ok(premiere.names.includes('Premiere Pro') && premiere.names.includes('Adobe Premiere'))
  assert.equal(bySlug['mint'], undefined)
})

test('every name points to one software', () => {
  const { rows, conflicts } = nameRows(list)
  assert.deepEqual(conflicts, [])
  assert.equal(new Set(rows.map(r => r.key)).size, rows.length)
  const owner = Object.fromEntries(rows.map(r => [r.key, r.software]))
  assert.equal(owner[nameKey('Office 365')], 'microsoft-office')
  assert.equal(owner[nameKey('npp')], 'notepad-plus-plus')
  assert.equal(owner[nameKey('Cốc Cốc')], 'coc-coc')
})

test('the Vietnamese additions are there', () => {
  for (const added of ADDED) assert.ok(list.some(e => e.name === added.name), added.name)
})

test('the official Linux version comes first', () => {
  assert.equal(bySlug['spotify'].apps[0], 'com.spotify.Client')
  assert.deepEqual(bySlug['spotify'].same, ['com.spotify.Client'])
})

test('migrations/0003_alternatives_seed.sql is up to date (run make-seed.mjs)', () => {
  const committed = readFileSync(new URL('../../migrations/0003_alternatives_seed.sql', import.meta.url), 'utf8')
  assert.equal(committed, seedSql(list))
})
