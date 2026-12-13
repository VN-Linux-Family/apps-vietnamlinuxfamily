// Run: cd backend && npm test
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { checkBackup, MAX_BACKUP_BYTES } from './backups.ts'

const list = (extra: Record<string, unknown> = {}) => ({
  format: 'caramos-apps', version: 1, exported: '2026-12-12', caramos: '1.5.4.7', edition: 'cinnamon',
  catalog: ['chitup-office', 'zalo'], flathub: ['org.gimp.GIMP'], apt: ['gparted'], ...extra,
})

test('an App Center list is kept as it is, with its label and count', () => {
  const checked = checkBackup({ label: '  May  ke toan\n', content: list({ extra: 'dropped' }) })
  assert.ok(checked)
  assert.equal(checked.label, 'May ke toan')
  assert.equal(checked.appCount, 4)
  assert.deepEqual(checked.content, list())
  assert.deepEqual(JSON.parse(checked.json), list())
})

test('the App Center\'s own count is kept when it fits the lists', () => {
  // openssh-client and openssh-server are one app for the person: the App Center says 3, not 4.
  const content = list({ catalog: ['ventoy'], flathub: [], apt: ['openssh-client', 'openssh-server', 'qemu-guest-agent'] })
  assert.equal(checkBackup({ content, app_count: 3 })?.appCount, 3)
  for (const wrong of [0, 5, 2.5, '3', -1, null]) assert.equal(checkBackup({ content, app_count: wrong })?.appCount, 4)
})

test('an automatic backup needs the computer\'s hash', () => {
  const device = '0123456789abcdef0123456789abcdef'
  const auto = checkBackup({ content: list(), auto: true, device })
  assert.deepEqual([auto?.auto, auto?.device], [true, device])
  for (const body of [{ auto: true }, { auto: true, device: 'ABC' }, { auto: true, device: device + '0' }]) {
    const checked = checkBackup({ content: list(), ...body })
    assert.deepEqual([checked?.auto, checked?.device], [false, ''], JSON.stringify(body))
  }
  // A manual backup keeps the computer's hash too, so the App Center can tell its own computer's backups
  // (owner check 13/12); it replaces nothing.
  for (const body of [{ auto: 'yes', device }, { device }]) {
    const checked = checkBackup({ content: list(), ...body })
    assert.deepEqual([checked?.auto, checked?.device], [false, device], JSON.stringify(body))
  }
})

test('missing lists are empty, repeated ids count once', () => {
  const checked = checkBackup({ content: { format: 'caramos-apps', version: 1, flathub: ['a.b.C', 'a.b.C'] } })
  assert.ok(checked)
  assert.equal(checked.label, '')
  assert.deepEqual(checked.content.catalog, [])
  assert.deepEqual(checked.content.flathub, ['a.b.C'])
  assert.equal(checked.appCount, 1)
})

test('anything else is refused', () => {
  const refused: unknown[] = [
    null, 'x', [], {}, { content: [] },
    { content: list({ format: 'other' }) },
    { content: list({ version: 0 }) },
    { content: list({ version: '1' }) },
    { content: list({ edition: 'kde' }) },
    { content: list({ catalog: 'zalo' }) },
    { content: list({ catalog: ['zalo; rm -rf /'] }) },
    { content: list({ apt: ['-o', 'x'] }) },
    { content: list({ apt: [7] }) },
    { content: list({ flathub: Array.from({ length: 201 }, (_, i) => `a.b.C${i}`) }) },
    { content: list({ catalog: [], flathub: [], apt: [] }) },
  ]
  for (const body of refused) assert.equal(checkBackup(body), null, JSON.stringify(body))
})

test('the largest list the App Center writes fits', () => {
  const long = (n: number) => Array.from({ length: 200 }, (_, i) => `${n}-${i}-${'x'.repeat(255)}`.slice(0, 255))
  const checked = checkBackup({ content: list({ catalog: long(1), flathub: long(2), apt: long(3) }) })
  assert.ok(checked)
  assert.equal(checked.appCount, 600)
  assert.ok(new TextEncoder().encode(checked.json).length <= MAX_BACKUP_BYTES)
})
