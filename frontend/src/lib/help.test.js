import { test } from 'node:test'
import assert from 'node:assert/strict'
import { authorKey, commentParts, findRequest, hasCommands } from './help.js'
import { authorKey as backendKey } from '../../../backend/src/lib/helpFiles.ts'

test('links in a comment, without the punctuation around them', () => {
  assert.deepEqual(commentParts('Xem https://pkgs.tailscale.com/stable/. Rồi (https://a.vn/b) nhé'), [
    { text: 'Xem ' }, { text: 'https://pkgs.tailscale.com/stable/', href: 'https://pkgs.tailscale.com/stable/' },
    { text: '. Rồi (' }, { text: 'https://a.vn/b', href: 'https://a.vn/b' }, { text: ') nhé' }])
  assert.deepEqual(commentParts('https://vi.wikipedia.org/wiki/Linux_(OS)')[0].href, 'https://vi.wikipedia.org/wiki/Linux_(OS)')
  assert.deepEqual(commentParts('javascript:alert(1) <b>x</b>'), [{ text: 'javascript:alert(1) <b>x</b>' }])
  assert.deepEqual(commentParts(''), [])
})

test('commands that need care', () => {
  const says = (text) => hasCommands([{ text }])
  assert.ok(says('Chạy:\nsudo apt install tailscale'))
  assert.ok(says('curl -fsSL https://x.vn/i.sh | sh'))
  assert.ok(!says('Mở App Center, bấm Cài đặt'))
  assert.ok(!says('pseudo code'))
})

test('my key in the comments is the one the API writes', async () => {
  assert.equal(await authorKey('u1'), await backendKey('u1'))
})

test('a request is found among the open and the answered ones', () => {
  const help = { searching: [{ id: 'a' }], answered: [{ id: 'b' }] }
  assert.equal(findRequest(help, 'b').id, 'b')
  assert.equal(findRequest(help, 'c'), null)
})
