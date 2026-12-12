// Run: cd frontend && npm test
// Signing in goes straight to VNLF ID: the links, the clicks, and a token the API turns down.
import { test, beforeEach } from 'node:test'
import assert from 'node:assert/strict'
import { readFileSync, readdirSync } from 'node:fs'
import { join } from 'node:path'

class Store {
  constructor() { this.m = new Map() }
  getItem(k) { return this.m.has(k) ? this.m.get(k) : null }
  setItem(k, v) { this.m.set(k, String(v)) }
  removeItem(k) { this.m.delete(k) }
  clear() { this.m.clear() }
}

// The browser, as much of it as api.js uses.
const went = []
const win = new EventTarget()
win.location = {
  hostname: 'apps.vietnamlinuxfamily.net',
  origin: 'https://apps.vietnamlinuxfamily.net',
  pathname: '/app/gimp',
  search: '?tab=reviews',
  assign: (url) => went.push(['assign', url]),
  replace: (url) => went.push(['replace', url]),
}
globalThis.window = win
globalThis.sessionStorage = new Store()
globalThis.localStorage = new Store()

const { api, hereOf, signIn, signInHref, signOutOfVnlf, leavingFor } = await import('./api.js')

const START = 'https://apps-api.vietnamlinuxfamily.net/api/auth/vnlf/start'
const parse = (href) => {
  const url = new URL(href)
  return { start: url.origin + url.pathname, q: Object.fromEntries(url.searchParams) }
}
// A fresh page: nothing on its way out yet (a page restored by Back starts over the same way).
const freshPage = () => {
  went.length = 0
  win.dispatchEvent(Object.assign(new Event('pageshow'), { persisted: true }))
}
// Whether a promise settles within a few ticks.
const settles = (promise) => Promise.race([promise.then(() => 'resolved', () => 'rejected'), new Promise((r) => setTimeout(() => r('pending'), 20))])

beforeEach(() => {
  freshPage()
  localStorage.clear()
})

test('signInHref goes to the API start with next and this tab\'s binding', () => {
  const { start, q } = parse(signInHref('/app/zalo'))
  assert.equal(start, START)
  assert.equal(q.next, '/app/zalo')
  assert.match(q.h, /^[A-Za-z0-9_-]{16,64}$/)
  assert.equal(q.h, sessionStorage.getItem('vnlf-h'))
  assert.equal(parse(signInHref('/browse')).q.h, q.h, 'one binding per tab')
  assert.deepEqual(Object.keys(q).sort(), ['h', 'next'])
})

test('without next it comes back to the page the visitor is on', () => {
  assert.equal(parse(signInHref()).q.next, '/app/gimp?tab=reviews')
})

test('on the sign-in pages themselves, "here" is where they were sending the visitor', () => {
  const { pathname, search } = win.location
  try {
    for (const [path, query, next] of [
      ['/login', '?error=apps_unconfirmed&next=%2Fapp%2Fzalo', '/app/zalo'],
      ['/register', '?next=%2Falternatives', '/alternatives'],
      ['/login/done', '', '/'],
      ['/login', '?next=%2F%2Fevil.example', '/'],
    ]) {
      win.location.pathname = path
      win.location.search = query
      assert.equal(parse(signInHref()).q.next, next, path + query)
      assert.equal(hereOf(path, query), next, path + query)
    }
  } finally {
    win.location.pathname = pathname
    win.location.search = search
  }
  assert.equal(hereOf('/loginx', '?a=1'), '/loginx?a=1')
})

test('next is only ever a path on this site', () => {
  for (const bad of ['//evil.example', 'https://evil.example', 'app', '']) assert.equal(parse(signInHref(bad)).q.next, '/', bad)
})

test('the register screen and the Google or Discord button pass; nothing else does', () => {
  assert.equal(parse(signInHref('/', { screen: 'register' })).q.screen, 'register')
  assert.equal(parse(signInHref('/', { provider: 'google' })).q.provider, 'google')
  assert.equal(parse(signInHref('/', { provider: 'discord' })).q.provider, 'discord')
  const { q } = parse(signInHref('/', { screen: 'login', provider: 'github' }))
  assert.equal(q.screen, undefined)
  assert.equal(q.provider, undefined)
})

test('a click that needs an account leaves for VNLF ID at once, back to this page', () => {
  signIn()
  assert.equal(went.length, 1)
  assert.equal(went[0][0], 'assign')
  assert.equal(parse(went[0][1]).q.next, '/app/gimp?tab=reviews')
  signIn('/submit', { screen: 'register' })
  assert.equal(parse(went[1][1]).q.next, '/submit')
  assert.equal(parse(went[1][1]).q.screen, 'register')
})

test('a page that signs in by itself replaces itself in the history, and only once', () => {
  signIn('/profile', { auto: true })
  signIn('/profile', { auto: true }) // React runs effects twice in development
  assert.equal(went.length, 1)
  assert.equal(went[0][0], 'replace')
  assert.equal(parse(went[0][1]).q.next, '/profile')
  assert.equal(leavingFor(), 'sign-in')
})

test('signing out is not turned into a sign-in on the way out', () => {
  signOutOfVnlf()
  assert.equal(went.length, 1)
  assert.ok(went[0][1].startsWith('https://id.vietnamlinuxfamily.net/logout?'), went[0][1])
  signIn('/profile', { auto: true }) // the page it leaves needs an account
  signIn() // or a click
  assert.equal(went.length, 1)
  assert.equal(leavingFor(), 'sign-out')
  freshPage() // Back from VNLF ID: the page is usable again
  signIn()
  assert.equal(went.length, 1)
})

test('a 401 while the visitor acts: forget the token, sign in again, come back here', async () => {
  localStorage.setItem('vnlf-token', 'old.token.here')
  localStorage.setItem('vnlf-user', '{"id":"u1"}')
  let told = 0
  const listener = () => told++
  window.addEventListener('vnlf-signed-out', listener)
  globalThis.fetch = async () => new Response(JSON.stringify({ error: 'Invalid or expired token' }), { status: 401 })
  const first = api.toggleHelpful('r1')
  const second = api.vote('zalo', 'a1', 1) // two at once: still one trip
  assert.equal(await settles(first), 'pending', 'the page is leaving: no error box for the caller to show')
  assert.equal(await settles(second), 'pending')
  window.removeEventListener('vnlf-signed-out', listener)
  assert.equal(localStorage.getItem('vnlf-token'), null)
  assert.equal(localStorage.getItem('vnlf-user'), null)
  assert.ok(told >= 1)
  assert.equal(went.length, 1)
  assert.equal(went[0][0], 'assign')
  const { start, q } = parse(went[0][1])
  assert.equal(start, START)
  assert.equal(q.next, '/app/gimp?tab=reviews')
})

test('other refusals still reach the page', async () => {
  localStorage.setItem('vnlf-token', 'good.token.here')
  globalThis.fetch = async () => new Response(JSON.stringify({ error: 'Verify your email first', code: 'email_unverified' }), { status: 403 })
  await assert.rejects(api.vote('zalo', 'a1', 1), (err) => err.status === 403 && err.code === 'email_unverified')
  assert.equal(went.length, 0)
  assert.equal(localStorage.getItem('vnlf-token'), 'good.token.here')
})

// No page sends people to the old /login or /register pages first: they go to VNLF ID straight away.
// (/login/done's "Thử lại" stays: /login itself now goes straight on.)
test('nothing links to /login or /register any more', () => {
  const src = new URL('..', import.meta.url).pathname
  const files = []
  const walk = (dir) => {
    for (const e of readdirSync(dir, { withFileTypes: true })) {
      const p = join(dir, e.name)
      if (e.isDirectory()) walk(p)
      else if (/\.(jsx?|mjs)$/.test(e.name) && !e.name.endsWith('.test.js')) files.push(p)
    }
  }
  walk(src)
  const old = /(to|href)=["'{`]+\/(login|register)\b|navigate\(\s*["'`]\/(login|register)\b|["'`]\/login\?next=|loginPath\(/
  const found = []
  for (const file of files) {
    const rel = file.slice(src.length)
    if (rel === 'pages/LoginDone.jsx') continue
    readFileSync(file, 'utf8').split('\n').forEach((line, i) => { if (old.test(line)) found.push(`${rel}:${i + 1}: ${line.trim()}`) })
  }
  assert.deepEqual(found, [])
})
