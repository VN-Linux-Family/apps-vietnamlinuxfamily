// What the App Center is told about its own requests. Run with `npm test` (Node strips the types).
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { installId, showsAtOnce, stateOf } from './appRequests.ts'

test('a request is being looked for until it is answered', () => {
  assert.equal(stateOf({ status: 'pending' }), 'searching')
  assert.equal(stateOf({ status: 'open' }), 'searching')
  assert.equal(stateOf({ status: 'resolved', outcome: 'found', app_id: 'a1' }), 'found')
  assert.equal(stateOf({ status: 'resolved', outcome: 'no_linux', app_id: null }), 'no_linux')
  assert.equal(stateOf({ status: 'hidden', outcome: 'found', app_id: 'a1' }), 'closed')
  // an answer whose app was deleted (app_id SET NULL) is looked for again
  assert.equal(stateOf({ status: 'resolved', outcome: 'found', app_id: null }), 'searching')
})

test('the App Center installs by its own id first, then by the Flathub id', () => {
  assert.equal(installId({ app_center_id: 'chitup-office', flatpak_id: null }), 'chitup-office')
  assert.equal(installId({ app_center_id: null, flatpak_id: 'org.gimp.GIMP' }), 'org.gimp.GIMP')
  assert.equal(installId({ app_center_id: 'x', flatpak_id: 'org.gimp.GIMP' }), 'x')
  assert.equal(installId({}), null)
})

test('a name shows at once, unless it looks like an advert or someone\'s details', () => {
  for (const name of ['Roblox', 'Paint.NET', 'monday.com', 'my words: học tiếng anh', 'AutoCAD 2026', '7-Zip', 'Trợ lý ảo']) {
    assert.ok(showsAtOnce(name), name)
  }
  for (const name of ['mua key win https://x.vn', 'www.abc.vn', 'lan@example.com', 'Zalo 0912 345 678', 'gọi 0912.345.678', 'a'.repeat(61)]) {
    assert.ok(!showsAtOnce(name), name)
  }
})
