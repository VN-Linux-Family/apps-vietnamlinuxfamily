// Run: cd backend && npm test
// "Sao lưu ứng dụng" in the account: the list says which computer saved each backup (its hash), so the App Center can
// tell a backup of the computer it runs on (owner check 13/12). An automatic backup replaces only the same computer's
// automatic one. VNLF ID is a stubbed fetch.
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { Hono } from 'hono'
import { SignJWT, exportJWK, generateKeyPair } from 'jose'
import { fakeD1 } from '../test-utils/fakeD1.ts'
import backups from './backups.ts'

const content = { format: 'caramos-apps', version: 1, exported: '2026-12-13', caramos: '1.5.4.7', edition: 'xfce',
  catalog: ['heidisql'], flathub: [], apt: [] }
const HERE = '0123456789abcdef0123456789abcdef'
const OTHER = 'fedcba9876543210fedcba9876543210'

async function world() {
  const issuer = 'https://id-backups.test'
  const { publicKey, privateKey } = await generateKeyPair('ES256', { extractable: true })
  const jwk = { ...(await exportJWK(publicKey)), kid: 'k1', alg: 'ES256', use: 'sig' }
  const db = fakeD1(['0007_app_backups.sql', '0008_app_backups_auto.sql', '0009_vnlf_sub.sql'])
  const env = { DB: db, JWT_SECRET: 'j'.repeat(32), VNLF_ISSUER: issuer }
  globalThis.fetch = (async (input: RequestInfo | URL) => {
    const url = String(input instanceof Request ? input.url : input)
    if (url === `${issuer}/jwks.json`) return Response.json({ keys: [jwk] })
    throw new Error(`unexpected fetch ${url}`)
  }) as typeof fetch
  const app = new Hono()
  app.route('/api/backups', backups)
  const token = await new SignJWT({ sub: 'member-1', email: 'member-1@example.com', email_verified: true,
    aud: 'caramos-app-center' }).setProtectedHeader({ alg: 'ES256', kid: 'k1', typ: 'at+jwt' }).setIssuer(issuer)
    .setIssuedAt().setExpirationTime('15m').sign(privateKey)
  const headers = { 'content-type': 'application/json', authorization: `Bearer ${token}` }
  const save = async (body: Record<string, unknown>) => {
    const res = await app.request('/api/backups', { method: 'POST', headers, body: JSON.stringify({ content, ...body }) }, env)
    assert.equal(res.status, 201, await res.clone().text())
    return ((await res.json()) as { backup: Record<string, unknown> }).backup
  }
  const list = async () => {
    const res = await app.request('/api/backups', { headers }, env)
    assert.equal(res.status, 200, await res.clone().text())
    return ((await res.json()) as { backups: Record<string, unknown>[] }).backups
  }
  return { save, list }
}

test('each backup says which computer saved it; an automatic one replaces only its own computer\'s', async () => {
  const { save, list } = await world()
  const manual = await save({ label: 'may-nay', device: HERE })
  assert.deepEqual([manual.auto, manual.device], [false, HERE])
  await save({ label: 'may-nay', auto: true, device: HERE })
  await save({ label: 'may-khac', auto: true, device: OTHER })
  await save({ label: 'may-nay', auto: true, device: HERE })   // replaces the first automatic one of this computer
  await save({ label: 'cu' })   // an App Center before 1.4 sends no hash
  const rows = await list()
  assert.deepEqual(rows.map(r => [r.label, r.auto, r.device]),
    [['cu', false, ''], ['may-nay', true, HERE], ['may-khac', true, OTHER], ['may-nay', false, HERE]])
})
