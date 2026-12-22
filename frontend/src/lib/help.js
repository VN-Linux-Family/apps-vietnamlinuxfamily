// "Cộng đồng giúp tìm" as the API leaves it in the media bucket (backend/src/lib/helpFiles.ts): the lists, the history
// and each request's comments are static files, so reading them runs no Worker. Writing goes through lib/api.js.
const ENV = import.meta.env || {}
const LOCAL = typeof window !== 'undefined' && window.location.hostname === 'localhost'
export const FILES = ENV.VITE_MEDIA_URL || (LOCAL ? 'http://localhost:8787/r2' : 'https://apps-media.vietnamlinuxfamily.net')

const LIST_FRESH = 60 * 1000 // going back from a request to the list reads it again after a minute
let list = null
let listAt = 0

async function read(path) {
  const res = await fetch(`${FILES}/data/v1/${path}`)
  if (res.status === 404) return null
  if (!res.ok) throw { status: res.status }
  return res.json()
}

export async function getHelp() {
  if (list && Date.now() - listAt < LIST_FRESH) return list
  list = await read('help.json') || { counts: { open: 0, resolved: 0, pending: 0 }, searching: [], answered: [] }
  listAt = Date.now()
  return list
}

// After a suggestion or a comment: the next look at the list reads the new one.
export function forgetHelp() {
  list = null
}

export const getHelpHistory = async () => (await read('help-history.json')) || { events: [] }

// The comments of a request, oldest first. No file yet: no comments.
export const getComments = async (id) => (await read(`help/${encodeURIComponent(id)}.json`))?.comments || []

export const findRequest = (help, id) => [...help.searching, ...help.answered].find(r => r.id === id) || null

// Who I am in the comments (backend authorKey): the files carry no user ids.
export async function authorKey(userId) {
  const digest = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(`help-comment|${userId}`))
  return [...new Uint8Array(digest)].map(b => b.toString(16).padStart(2, '0')).join('').slice(0, 16)
}

// A comment's text as plain parts and links: [{ text }, { text, href }]. Only http(s) addresses, without the full stop
// or bracket that ends the sentence around them.
export function commentParts(text) {
  const parts = []
  let at = 0
  for (const match of text.matchAll(/https?:\/\/[^\s<>"'`]+/g)) {
    let href = match[0].replace(/[.,;:!?…]+$/, '')
    if (href.endsWith(')') && !href.includes('(')) href = href.slice(0, -1)
    if (match.index > at) parts.push({ text: text.slice(at, match.index) })
    parts.push({ text: href, href })
    at = match.index + href.length
  }
  if (at < text.length) parts.push({ text: text.slice(at) })
  return parts
}

// A comment that tells people to run something as administrator, or to pipe a download into a shell.
export const hasCommands = (comments) =>
  comments.some(c => /(^|\s)(sudo|pkexec|su -)\s|\|\s*(sudo\s+)?(ba)?sh\b/m.test(c.text))
