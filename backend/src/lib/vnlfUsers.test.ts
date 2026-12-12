// Run: cd backend && npm test
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { fakeD1 } from '../test-utils/fakeD1.ts'
import { userForClaims } from './vnlfUsers.ts'

async function addUser(db: D1Database, id: string, email: string, verified: number, role = 'user') {
  await db.prepare("INSERT INTO users (id, email, password_hash, salt, display_name, role, email_verified) VALUES (?, ?, 'h', 's', ?, ?, ?)").bind(id, email, `Name ${id}`, role, verified).run()
}
const sub = (db: D1Database, id: string) => db.prepare('SELECT vnlf_sub FROM users WHERE id = ?').bind(id).first<{ vnlf_sub: string | null }>()

test('an imported account finds its old row and keeps its role', async () => {
  const db = fakeD1()
  await addUser(db, 'a1', 'mod@example.com', 1, 'moderator')
  const got = await userForClaims(db, { sub: 's1', email: 'mod@example.com', email_verified: true, legacy_id: 'a1' })
  assert.ok('user' in got)
  assert.equal(got.user.id, 'a1')
  assert.equal(got.user.role, 'moderator')
  assert.equal((await sub(db, 'a1'))?.vnlf_sub, 's1')
  const again = await userForClaims(db, { sub: 's1', email: 'mod@example.com', email_verified: true })
  assert.ok('user' in again && again.user.id === 'a1')
})

test('an unconfirmed apps row with the same email is not handed over', async () => {
  const db = fakeD1()
  await addUser(db, 'a2', 'lan@example.com', 0)
  assert.deepEqual(await userForClaims(db, { sub: 's2', email: 'lan@example.com', email_verified: true }), { refuse: 'apps_unconfirmed' })
  assert.equal((await sub(db, 'a2'))?.vnlf_sub, null)
})

test('a confirmed apps row with the same email is linked and the email stays confirmed', async () => {
  const db = fakeD1()
  await addUser(db, 'a3', 'Binh@Example.com'.toLowerCase(), 1)
  const got = await userForClaims(db, { sub: 's3', email: 'Binh@Example.com', email_verified: true })
  assert.ok('user' in got && got.user.id === 'a3')
})

test('somebody new gets a row with their VNLF name, confirmed email and the user role', async () => {
  const db = fakeD1()
  const got = await userForClaims(db, { sub: 's4', email: 'An@Example.com', email_verified: true, name: 'An Nguyễn' })
  assert.ok('user' in got)
  assert.deepEqual(
    { email: got.user.email, name: got.user.display_name, role: got.user.role, verified: got.user.email_verified, sub: got.user.vnlf_sub },
    { email: 'an@example.com', name: 'An Nguyễn', role: 'user', verified: 1, sub: 's4' },
  )
  const again = await userForClaims(db, { sub: 's4', email: 'an@example.com', email_verified: true })
  assert.ok('user' in again && again.user.id === got.user.id)
  assert.equal((await db.prepare('SELECT COUNT(*) AS n FROM users').first<{ n: number }>())?.n, 1)
})

test('no name: the part of the email before @; no email: refused', async () => {
  const db = fakeD1()
  const got = await userForClaims(db, { sub: 's5', email: 'hoa@example.com', email_verified: false })
  assert.ok('user' in got && got.user.display_name === 'hoa' && got.user.email_verified === 0)
  assert.deepEqual(await userForClaims(db, { sub: 's6' }), { refuse: 'vnlf_unconfirmed' })
})

test('the old row already belongs to another VNLF account: refused, nothing changes', async () => {
  const db = fakeD1()
  await addUser(db, 'a7', 'tu@example.com', 1)
  await userForClaims(db, { sub: 's7', email: 'tu@example.com', email_verified: true })
  assert.deepEqual(await userForClaims(db, { sub: 's8', email: 'tu@example.com', email_verified: true, legacy_id: 'a7' }), { refuse: 'conflict' })
  assert.equal((await sub(db, 'a7'))?.vnlf_sub, 's7')
})
