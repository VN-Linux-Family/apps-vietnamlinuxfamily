// Helpers for the alternatives and community help pages.

// Combining accents (U+0300 to U+036F), built from code points so no editor can mangle them.
const ACCENTS = new RegExp(`[${String.fromCharCode(0x300)}-${String.fromCharCode(0x36f)}]`, 'g')

function fold(text) {
  return String(text || '').normalize('NFKD').replace(ACCENTS, '').replace(/[đĐ]/g, 'd').toLowerCase()
}

// Same rule as backend/src/lib/names.ts: "Cốc Cốc" -> "coccoc", "Notepad++" -> "notepad++".
export function nameKey(text) {
  return fold(text).replace(/[^a-z0-9+#]/g, '')
}

function startsAWord(name, key) {
  return fold(name).split(/[^a-z0-9+#]+/).some(word => word && word.startsWith(key))
}

// Software matching what someone typed, best first: exact names, then names that start with it,
// then names with a word that starts with it ("office" finds Microsoft Office). Never a match in
// the middle of a word: "word" does not find 1Password, "online" does not find Line.
export function searchSoftware(list, query, limit = 12) {
  const key = nameKey(query)
  if (!key) return []
  const found = []
  for (const software of list) {
    let best = 0
    let via = null
    for (const name of [software.name, ...(software.names || [])]) {
      const nk = nameKey(name)
      let score = 0
      if (nk === key) score = 100
      else if (nk.startsWith(key)) score = 80 - Math.min(15, nk.length - key.length)
      else if (startsAWord(name, key)) score = 60
      if (score > best) { best = score; via = name }
    }
    if (!best && software.vendor && key.length >= 3 && nameKey(software.vendor).startsWith(key)) best = 30
    if (best) found.push({ software, score: best, via: via && via !== software.name ? via : null })
  }
  found.sort((a, b) => b.score - a.score || b.software.opened_90d - a.software.opened_90d || a.software.name.localeCompare(b.software.name))
  return found.slice(0, limit)
}

// "2026-12-01T15:00:00Z" or "2026-12-01 15:02:30" (UTC) as a rough time: within the hour,
// 3 hours ago, yesterday, 5 days ago, then a date.
export function roughTime(when, locale) {
  if (!when) return ''
  const t = Date.parse(when.includes('T') ? when : `${when.replace(' ', 'T')}Z`)
  const hours = Math.floor((Date.now() - t) / 3600e3)
  const vi = locale === 'vi'
  if (hours < 1) return vi ? 'Trong giờ qua' : 'Within the hour'
  if (hours < 24) return vi ? `${hours} giờ trước` : `${hours} h ago`
  const days = Math.floor(hours / 24)
  if (days === 1) return vi ? 'Hôm qua' : 'Yesterday'
  if (days < 30) return vi ? `${days} ngày trước` : `${days} days ago`
  return new Date(t).toLocaleDateString(vi ? 'vi-VN' : 'en-GB')
}

// Text in the reader's language: tr(locale, 'Tiếng Việt', 'English').
export function tr(locale, vi, en) {
  return locale === 'vi' ? vi : en
}

// Where to go back after signing in: only paths on this site.
export function safeNext(value) {
  return typeof value === 'string' && value.startsWith('/') && !value.startsWith('//') ? value : '/'
}

// What /login does. Signed out, it goes straight on to VNLF ID ('sign-in'), unless the last sign-in came back
// with a reason worth reading (known: a message exists for ?error=), which it shows with "Thử lại" ('show').
// Signed in, it goes on to next ('next'); a plain 'vnlf' error then is only Back into an old callback.
export function loginStep({ isLoggedIn, code, known }) {
  if (isLoggedIn) return known && code !== 'vnlf' ? 'show' : 'next'
  return known ? 'show' : 'sign-in'
}

// Popular picks for the start of the list, before computers have opened anything.
export const STARTER_SLUGS = [
  'microsoft-office', 'unikey', 'adobe-photoshop', 'google-chrome', 'zalo', 'internet-download-manager',
  'winrar', 'ultraviewer', 'foxit-reader', 'coc-coc', 'autocad', 'adobe-premiere-pro',
]
