// "Báo cáo app" (owner 2026-12-12): reports about an app to the CaramOS team, from the CaramOS App Center or from the
// report form on an app page here (signed in). Only moderators read them (Moderation page); the person who sent one
// sees the status and the reply.

export const KINDS = ['install', 'broken', 'wrong_info', 'malware', 'copyright', 'other']
export const STATUSES = ['new', 'looking', 'fixed', 'wont_fix']
export const MAX_NOTE = 1000

const KIND_WORDS = {
  install: ['Không cài được / cập nhật hay gỡ bị lỗi', 'Does not install, or an update or removal fails'],
  broken: ['Cài rồi nhưng không mở được hoặc chạy lỗi', 'Installed but does not open or runs badly'],
  wrong_info: ['Thông tin sai (mô tả, giấy phép, nguồn cài, ảnh)', 'Wrong information (description, licence, install source, pictures)'],
  malware: ['Nghi có mã độc hoặc lừa đảo', 'Looks like malware or a scam'],
  copyright: ['Vi phạm bản quyền hoặc nội dung không phù hợp', 'Breaks copyright, or content that does not belong'],
  other: ['Khác', 'Something else'],
}

const STATUS_WORDS = {
  new: ['Mới', 'New'],
  looking: ['Đang xem', 'Looking at it'],
  fixed: ['Đã sửa', 'Fixed'],
  wont_fix: ['Không sửa được', 'Cannot fix'],
}

const ACTION_WORDS = {
  install: ['Không cài được', 'Did not install'],
  update: ['Không cập nhật được', 'Did not update'],
  remove: ['Không gỡ được', 'Was not removed'],
  open: ['Không mở được', 'Does not open'],
}

const pick = (words, locale) => (locale === 'vi' ? words[0] : words[1])
const label = (table, key, locale) => (table[key] ? pick(table[key], locale) : key || '')

export const kindLabel = (kind, locale) => label(KIND_WORDS, kind, locale)
export const statusLabel = (status, locale) => label(STATUS_WORDS, status, locale)
export const actionLabel = (action, locale) => label(ACTION_WORDS, action, locale)

// The list's filters as a query string: only the ones set.
export function reportsQuery({ status, kind, app } = {}) {
  const params = new URLSearchParams()
  if (status) params.set('status', status)
  if (kind) params.set('kind', kind)
  if (app?.trim()) params.set('app', app.trim())
  const text = params.toString()
  return text ? `?${text}` : ''
}

function diskText(mb, locale) {
  if (mb === null || mb === undefined) return ''
  if (mb < 1024) return locale === 'vi' ? `còn trống ${mb} MB` : `${mb} MB free`
  const gb = (Math.round(mb / 102.4) / 10).toLocaleString(locale === 'vi' ? 'vi-VN' : 'en-US')
  return locale === 'vi' ? `còn trống ${gb} GB` : `${gb} GB free`
}

// Where it happened, in one line: versions, edition, language, how the App Center installs it, free space, the account.
export function reportFacts(r, locale) {
  const edition = { cinnamon: 'Cinnamon', xfce: 'Xfce' }[r.edition] || r.edition || ''
  const parts = [
    r.via === 'web' && (locale === 'vi' ? 'từ trang web' : 'from the website'),
    r.app_center && `App Center ${r.app_center}`,
    [r.caramos && `CaramOS ${r.caramos}`, edition].filter(Boolean).join(' '),
    r.language,
    r.source && (locale === 'vi' ? `cài từ ${r.source}` : `installs from ${r.source}`),
    diskText(r.free_disk_mb, locale),
    r.account && (locale === 'vi' ? `tài khoản ${r.account}` : `account ${r.account}`),
  ]
  return parts.filter(Boolean).join(' · ')
}

// What the report form on an app page sends: the kind, which app, and the note. Nothing about the computer.
export function webReport(app, kind, note) {
  return { kind, app_id: app.slug, app_name: app.name, note: (note || '').trim().slice(0, MAX_NOTE) }
}
