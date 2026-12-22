// API client for VNLF App Explorer backend
import { safeNext } from './alt.js'
import { reportsQuery } from './appReports.js'

// import.meta.env is Vite's; the tests run this file under plain Node.
const ENV = import.meta.env || {}

const API_BASE = ENV.VITE_API_URL ||
  (window.location.hostname === 'localhost' ? 'http://localhost:8787/api' : 'https://apps-api.vietnamlinuxfamily.net/api')

// VNLF ID: the one account for the VNLF sites and the CaramOS App Center. Sign-in starts at the API, which
// sends the browser to VNLF ID and back to /login/done with this site's token in the URL fragment.
export const VNLF_ID = ENV.VITE_VNLF_ISSUER || 'https://id.vietnamlinuxfamily.net'

// A random value kept in this tab until a sign-in finishes; /login/done only takes a token that brings it
// back, so a link with someone else's token cannot sign this browser in.
function binding() {
  const kept = sessionStorage.getItem('vnlf-h')
  if (kept) return kept
  const bytes = crypto.getRandomValues(new Uint8Array(16))
  const h = btoa(String.fromCharCode(...bytes)).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '')
  sessionStorage.setItem('vnlf-h', h)
  return h
}

// The page the visitor is on, to come back to after signing in. On the sign-in pages themselves it is the
// page they were going to send the visitor to (their ?next=), never the sign-in page or its message.
export function hereOf(pathname, search) {
  if (pathname === '/login' || pathname === '/register' || pathname.startsWith('/login/')) {
    return safeNext(new URLSearchParams(search).get('next'))
  }
  return pathname + search
}

export function here() {
  return hereOf(window.location.pathname, window.location.search)
}

// The address that signs in through VNLF ID and comes back to next (a path on this site; by default this
// page). VNLF ID answers at once for a browser already signed in there. screen: 'register' opens its
// "create an account" screen first; provider: 'google' or 'discord' goes straight to that provider.
export function signInHref(next = here(), { screen, provider } = {}) {
  const params = new URLSearchParams({ next: safeNext(next), h: binding() })
  if (screen === 'register') params.set('screen', screen)
  if (provider === 'google' || provider === 'discord') params.set('provider', provider)
  return `${API_BASE}/auth/vnlf/start?${params}`
}

// 'sign-in' or 'sign-out' once this page is on its way to VNLF ID; a page restored by Back starts over.
let leaving = null
window.addEventListener('pageshow', (e) => { if (e.persisted) leaving = null })

function leave(kind, url, how) {
  leaving = kind
  window.location[how](url)
}

export function leavingFor() {
  return leaving
}

// Something that needs an account: off to VNLF ID now, no page in between. auto: the page does it by itself
// (/login, a page that needs an account): it happens once, and the page leaves the history, so Back does not
// bounce off it again. Signing out is never turned into a sign-in on the way out.
export function signIn(next = here(), { auto = false, ...options } = {}) {
  if (leaving === 'sign-out' || (auto && leaving)) return
  leave('sign-in', signInHref(next, options), auto ? 'replace' : 'assign')
}

// Signing out of the site also ends the VNLF ID session in this browser (a shared or lab computer).
export function vnlfLogoutUrl() {
  const params = new URLSearchParams({ client_id: 'apps-site', post_logout_redirect_uri: `${window.location.origin}/` })
  return `${VNLF_ID}/logout?${params}`
}

export function signOutOfVnlf() {
  leave('sign-out', vnlfLogoutUrl(), 'assign')
}

export function getMeWith(token) {
  return fetch(`${API_BASE}/auth/me`, { headers: { Authorization: `Bearer ${token}` } })
    .then(res => (res.ok ? res.json() : Promise.reject({ status: res.status })))
}

function getToken() {
  return localStorage.getItem('vnlf-token')
}

async function request(path, options = {}) {
  const url = `${API_BASE}${path}`
  const headers = { ...options.headers }

  const token = getToken()
  if (token) headers['Authorization'] = `Bearer ${token}`

  // Don't set Content-Type for FormData (browser sets boundary automatically)
  if (!(options.body instanceof FormData)) {
    headers['Content-Type'] = 'application/json'
  }

  const res = await fetch(url, { ...options, headers })

  // The API wants an account, or turned this browser's token down (it expired, or a password change or a
  // confirmed email ended it): forget the token and sign in again, back to this page. The caller never
  // hears back, so no error box shows while the page leaves.
  if (res.status === 401) {
    localStorage.removeItem('vnlf-token')
    localStorage.removeItem('vnlf-user')
    window.dispatchEvent(new Event('vnlf-signed-out'))
    if (!leaving) leave('sign-in', signInHref(), 'assign')
    return new Promise(() => {})
  }

  const data = await res.json()

  if (!res.ok) {
    throw { status: res.status, ...data }
  }

  return data
}

// --- Auth ---
export const api = {
  // Auth
  getMe: () => request('/auth/me'),

  // Categories
  getCategories: () => request('/categories'),

  // Apps
  getApps: (params = {}) => {
    const qs = new URLSearchParams()
    Object.entries(params).forEach(([k, v]) => { if (v) qs.set(k, v) })
    return request(`/apps?${qs.toString()}`)
  },

  getApp: (slug) => request(`/apps/${slug}`),

  getHomepage: () => request('/apps/homepage'),

  createApp: (data) =>
    request('/apps', { method: 'POST', body: JSON.stringify(data) }),

  updateApp: (id, data) =>
    request(`/apps/${id}`, { method: 'PUT', body: JSON.stringify(data) }),

  deleteApp: (id) =>
    request(`/apps/${id}`, { method: 'DELETE' }),

  // Reviews
  createReview: (appId, data) =>
    request(`/apps/${appId}/reviews`, { method: 'POST', body: JSON.stringify(data) }),

  replyToReview: (reviewId, content) =>
    request(`/reviews/${reviewId}/reply`, { method: 'POST', body: JSON.stringify({ content }) }),

  toggleHelpful: (reviewId) =>
    request(`/reviews/${reviewId}/helpful`, { method: 'POST' }),

  deleteReview: (reviewId) =>
    request(`/reviews/${reviewId}`, { method: 'DELETE' }),

  // Upload
  uploadIcon: (appId, file) => {
    const formData = new FormData()
    formData.append('file', file)
    formData.append('app_id', appId)
    return request('/upload/icon', { method: 'POST', body: formData })
  },

  uploadScreenshot: (appId, file, caption = '') => {
    const formData = new FormData()
    formData.append('file', file)
    formData.append('app_id', appId)
    if (caption) formData.append('caption', caption)
    return request('/upload/screenshot', { method: 'POST', body: formData })
  },

  deleteMedia: (mediaId) =>
    request(`/upload/${mediaId}`, { method: 'DELETE' }),

  // Alternatives
  getSoftwareList: () => request('/alternatives'),

  getSoftware: (slug) => request(`/alternatives/${encodeURIComponent(slug)}`),

  proposeSoftware: (data) =>
    request('/alternatives/software', { method: 'POST', body: JSON.stringify(data) }),

  addAlternative: (slug, appId) =>
    request(`/alternatives/${encodeURIComponent(slug)}/apps`, { method: 'POST', body: JSON.stringify({ app_id: appId }) }),

  vote: (slug, alternativeId, vote) =>
    request(`/alternatives/${encodeURIComponent(slug)}/votes`, { method: 'POST', body: JSON.stringify({ alternative_id: alternativeId, vote }) }),

  addNote: (alternativeId, content) =>
    request('/alternatives/notes', { method: 'POST', body: JSON.stringify({ alternative_id: alternativeId, content }) }),

  // Community help. The lists and the comments are static files (lib/help.js); these need the API.
  getHelpRequest: (id) => request(`/help/${encodeURIComponent(id)}`),

  // Signed in: the requests the member suggested an app for or commented on.
  getHelped: () => request('/help/mine'),

  addComment: (id, content) =>
    request(`/help/${encodeURIComponent(id)}/comments`, { method: 'POST', body: JSON.stringify({ content }) }),

  deleteComment: (commentId) => request(`/help/comments/${encodeURIComponent(commentId)}`, { method: 'DELETE' }),

  reportComment: (commentId) => request(`/help/comments/${encodeURIComponent(commentId)}/report`, { method: 'POST' }),

  suggestForRequest: (id, appId) =>
    request(`/installers/requests/${encodeURIComponent(id)}/suggest`, { method: 'POST', body: JSON.stringify({ app_id: appId }) }),

  // Moderation
  getModerationQueue: () => request('/moderation/queue'),

  moderate: (kind, id, data) =>
    request(`/moderation/${kind}/${encodeURIComponent(id)}`, { method: 'POST', body: JSON.stringify(data) }),

  // "Báo cáo app": the form on an app page (signed in), and the account's reports with their status and reply.
  sendAppReport: (data) => request('/app-reports', { method: 'POST', body: JSON.stringify(data) }),

  myAppReports: () => request('/app-reports/mine'),

  // The reports, for moderators only.
  getAppReports: (filters) => request(`/moderation/app-reports${reportsQuery(filters)}`),

  getAppReport: (id) => request(`/moderation/app-reports/${encodeURIComponent(id)}`),

  answerAppReport: (id, data) =>
    request(`/moderation/app-reports/${encodeURIComponent(id)}`, { method: 'POST', body: JSON.stringify(data) }),
}
