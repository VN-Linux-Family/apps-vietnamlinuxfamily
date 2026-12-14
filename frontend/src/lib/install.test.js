// Run: cd frontend && npm test
// The "Nguồn cài" label and the note under the CaramOS button (lib/install.js).
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { INSTALL_SOURCES, installNoteKey, installSourceOf } from './install.js'
import vi from '../i18n/vi.js'
import en from '../i18n/en.js'

test('every install source the database takes has a label, and nothing else has one', () => {
  const schema = readFileSync(new URL('../../../backend/schema.sql', import.meta.url), 'utf8')
  const list = schema.match(/install_source TEXT CHECK\(install_source IN \(([^)]*)\)\)/)[1]
  const sources = [...list.matchAll(/'([^']+)'/g)].map((m) => m[1])
  assert.deepEqual(Object.keys(INSTALL_SOURCES).sort(), ['flathub', ...sources].sort())
})

test('Flathub first, then the row\'s source; an unknown one shows none', () => {
  assert.equal(installSourceOf({ flatpak_id: 'org.gimp.GIMP', install_source: 'vendor-deb' }), 'flathub')
  assert.equal(installSourceOf({ install_source: 'website' }), 'website')
  assert.equal(installSourceOf({ install_source: 'vendor-flatpak' }), 'vendor-flatpak')
  assert.equal(installSourceOf({ install_source: 'elsewhere' }), null)
})

test('the note under the button says how the App Center gets it, in both languages', () => {
  assert.equal(installNoteKey('vendor-deb'), 'appCenterOnly')
  assert.equal(installNoteKey(null), 'appCenterOnly')
  for (const source of Object.keys(INSTALL_SOURCES)) {
    const key = installNoteKey(source)
    assert.ok(vi[key] && en[key], `${source}: ${key}`)
  }
  assert.equal(installNoteKey('website'), 'appCenterWebsite')
  assert.equal(installNoteKey('community'), 'appCenterOnlyCommunity')
})
