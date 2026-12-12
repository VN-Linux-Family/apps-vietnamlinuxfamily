// API client for VNLF App Explorer backend

const API_BASE = import.meta.env.VITE_API_URL ||
  (window.location.hostname === 'localhost' ? 'http://localhost:8787/api' : 'https://apps-api.vietnamlinuxfamily.net/api')

// VNLF ID: the one account for the VNLF sites and the CaramOS App Center. Sign-in starts at the API, which
// sends the browser to VNLF ID and back to /login/done with this site's token in the URL fragment.
export const VNLF_ID = import.meta.env.VITE_VNLF_ISSUER || 'https://id.vietnamlinuxfamily.net'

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

export function vnlfStartUrl(next, screen) {
  const params = new URLSearchParams({ next: next || '/', h: binding() })
  if (screen) params.set('screen', screen)
  return `${API_BASE}/auth/vnlf/start?${params}`
}

// Signing out of the site also ends the VNLF ID session in this browser (a shared or lab computer).
export function vnlfLogoutUrl() {
  const params = new URLSearchParams({ client_id: 'apps-site', post_logout_redirect_uri: `${window.location.origin}/` })
  return `${VNLF_ID}/logout?${params}`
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

  // Community help (installers opened on CaramOS computers)
  getHelpRequests: () => request('/installers/requests'),

  getHelpRequest: (id) => request(`/installers/requests/${encodeURIComponent(id)}`),

  getInstallerHistory: () => request('/installers/history'),

  // "Nhờ tìm app": apps CaramOS computers looked for in the App Center and did not find.
  getAppRequests: () => request('/app-requests'),

  suggestForRequest: (id, appId) =>
    request(`/installers/requests/${encodeURIComponent(id)}/suggest`, { method: 'POST', body: JSON.stringify({ app_id: appId }) }),

  // Moderation
  getModerationQueue: () => request('/moderation/queue'),

  moderate: (kind, id, data) =>
    request(`/moderation/${kind}/${encodeURIComponent(id)}`, { method: 'POST', body: JSON.stringify(data) }),
}
