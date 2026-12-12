// Run: cd frontend && npm test
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { loginStep, safeNext } from './alt.js'

test('/login goes straight to VNLF ID unless it has something to say', () => {
  // Signed out, nothing to show: no page in between.
  assert.equal(loginStep({ isLoggedIn: false, code: null, known: false }), 'sign-in')
  // An ?error= nobody wrote a message for is nothing to show either.
  assert.equal(loginStep({ isLoggedIn: false, code: 'nonsense', known: false }), 'sign-in')
  // A sign-in that came back with a reason: show it, with "Thử lại".
  for (const code of ['vnlf', 'apps_unconfirmed', 'vnlf_unconfirmed', 'vnlf_conflict']) {
    assert.equal(loginStep({ isLoggedIn: false, code, known: true }), 'show', code)
  }
})

test('signed in already: /login goes on to next, except for an error worth reading', () => {
  assert.equal(loginStep({ isLoggedIn: true, code: null, known: false }), 'next')
  // Back from VNLF ID into an old callback.
  assert.equal(loginStep({ isLoggedIn: true, code: 'vnlf', known: true }), 'next')
  assert.equal(loginStep({ isLoggedIn: true, code: 'vnlf_unconfirmed', known: true }), 'show')
})

test('next stays a path on this site', () => {
  assert.equal(safeNext('/app/zalo?x=1'), '/app/zalo?x=1')
  for (const bad of ['//evil.example', 'https://evil.example', 'app', '', null, undefined]) assert.equal(safeNext(bad), '/')
})
