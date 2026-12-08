// cachedJson: who gets the edge cache. Run with `npm test` (Node strips the types).
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { cachedJson } from './http.ts'

const URL_ = 'https://apps-api.vietnamlinuxfamily.net/api/apps?q=zalo'
const BROWSER = 'Mozilla/5.0 (X11; Linux x86_64) Firefox/133.0'
const APP_CENTER = 'CaramOS-App-Center/1.2.0'

class FakeCache {
  entries = new Map<string, Response>()
  matches = 0
  puts = 0
  async match(request: Request) {
    this.matches++
    return this.entries.get(request.url)?.clone()
  }
  async put(request: Request, response: Response) {
    this.puts++
    this.entries.set(request.url, response)
  }
}

function context(headers: Record<string, string>) {
  const waits: Promise<unknown>[] = []
  const lower = Object.fromEntries(Object.entries(headers).map(([name, value]) => [name.toLowerCase(), value]))
  const c = {
    req: { url: URL_, header: (name: string) => lower[name.toLowerCase()] },
    json: (body: unknown, status = 200) => new Response(JSON.stringify(body), { status }),
    executionCtx: { waitUntil: (promise: Promise<unknown>) => { waits.push(promise) } },
  }
  return { c: c as any, settled: () => Promise.all(waits) }
}

async function ask(cache: FakeCache, headers: Record<string, string>, answer: unknown) {
  (globalThis as any).caches = { default: cache }
  const { c, settled } = context(headers)
  const response = await cachedJson(c, 60, async () => answer)
  await settled()
  return { response, body: await response.json() }
}

test('a public answer is kept at the edge for its seconds and served from there', async () => {
  const cache = new FakeCache()
  const first = await ask(cache, { 'User-Agent': BROWSER }, { apps: ['zalo'] })
  const second = await ask(cache, { 'User-Agent': BROWSER }, { apps: ['changed'] })
  assert.equal(first.response.headers.get('Cache-Control'), 'public, max-age=60')
  assert.deepEqual(second.body, { apps: ['zalo'] })
  assert.equal(cache.puts, 1)
})

test('the App Center skips the edge cache: it keeps its own copy on the computer, the only one', async () => {
  const cache = new FakeCache()
  await ask(cache, { 'User-Agent': BROWSER }, { apps: ['zalo'] })
  const fresh = await ask(cache, { 'User-Agent': APP_CENTER }, { apps: ['changed'] })
  assert.deepEqual(fresh.body, { apps: ['changed'] })
  assert.equal(fresh.response.headers.get('Cache-Control'), 'no-store')
  assert.equal(cache.matches, 1)   // the browser's only
  assert.equal(cache.puts, 1)
})

test('a signed-in member gets a fresh, private answer, as before', async () => {
  const cache = new FakeCache()
  await ask(cache, { 'User-Agent': BROWSER }, { apps: ['zalo'] })
  const mine = await ask(cache, { 'User-Agent': BROWSER, Authorization: 'Bearer x' }, { apps: ['mine'] })
  assert.deepEqual(mine.body, { apps: ['mine'] })
  assert.equal(mine.response.headers.get('Cache-Control'), 'private, no-store')
  assert.equal(cache.puts, 1)
})
