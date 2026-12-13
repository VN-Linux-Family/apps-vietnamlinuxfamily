// App lists the CaramOS App Center saves in a member's account ("Sao lưu ứng dụng", owner 2026-12-12).
// The content is the App Center's .caramos-apps file (caramos_app_center/applist.py): which apps to install,
// the CaramOS version and edition. Nothing here trusts the body: only these keys are kept.

// Plain text: one line, no control characters, trimmed, at most max chars (as cleanText in http.ts, which the
// node tests cannot import).
function cleanText(value: unknown, max: number): string {
  if (typeof value !== 'string') return ''
  return value.replace(/[\u0000-\u001f\u007f]+/g, ' ').replace(/\s+/g, ' ').trim().slice(0, max)
}

export const KEEP_BACKUPS = 10        // the newest per member; older ones are deleted
export const BACKUPS_PER_DAY = 30
export const MAX_BACKUP_BYTES = 256 * 1024
const LISTS = ['catalog', 'flathub', 'apt'] as const
const MAX_ITEMS = 200                 // the App Center's MAX_ITEMS per list
const MAX_ID = 255
const ID = /^[A-Za-z0-9][A-Za-z0-9._+:@-]*$/
const EDITIONS = ['', 'cinnamon', 'xfce']
const LABEL_MAX = 80
const TEXT_MAX = 64

export interface BackupContent {
  format: 'caramos-apps'
  version: number
  exported: string
  caramos: string
  edition: string
  catalog: string[]
  flathub: string[]
  apt: string[]
}

export interface CheckedBackup {
  label: string
  content: BackupContent
  appCount: number
  json: string
  // device: the App Center's hash of the machine id of the computer that saved it ('' when not sent). An automatic
  // backup (auto, which needs the hash) replaces the computer's previous automatic backup; a manual one replaces
  // nothing.
  auto: boolean
  device: string
}

const DEVICE = /^[0-9a-f]{32}$/

function isObject(value: unknown): value is Record<string, unknown> {
  return typeof value === 'object' && value !== null && !Array.isArray(value)
}

function ids(value: unknown): string[] | null {
  if (value === undefined) return []
  if (!Array.isArray(value) || value.length > MAX_ITEMS) return null
  if (!value.every(id => typeof id === 'string' && id.length <= MAX_ID && ID.test(id))) return null
  return [...new Set(value as string[])]
}

// { label, content } from the App Center, or null when it is not an app list.
export function checkBackup(body: unknown): CheckedBackup | null {
  if (!isObject(body) || !isObject(body.content)) return null
  const raw = body.content
  if (raw.format !== 'caramos-apps' || !Number.isInteger(raw.version) || (raw.version as number) < 1) return null
  const edition = cleanText(raw.edition, TEXT_MAX)
  if (!EDITIONS.includes(edition)) return null
  const lists: Record<string, string[]> = {}
  for (const key of LISTS) {
    const list = ids(raw[key])
    if (list === null) return null
    lists[key] = list
  }
  const content: BackupContent = {
    format: 'caramos-apps', version: raw.version as number, exported: cleanText(raw.exported, TEXT_MAX),
    caramos: cleanText(raw.caramos, TEXT_MAX), edition,
    catalog: lists.catalog, flathub: lists.flathub, apt: lists.apt,
  }
  const items = content.catalog.length + content.flathub.length + content.apt.length
  if (items === 0) return null
  // The App Center counts apps as the person sees them: openssh-client and openssh-server are one app. It sends that
  // count; anything else counts the items of the lists.
  const sent = body.app_count
  const appCount = Number.isInteger(sent) && (sent as number) >= 1 && (sent as number) <= items ? sent as number : items
  const json = JSON.stringify(content)
  if (new TextEncoder().encode(json).length > MAX_BACKUP_BYTES) return null
  const device = typeof body.device === 'string' && DEVICE.test(body.device) ? body.device : ''
  const auto = body.auto === true && device !== ''
  return { label: cleanText(body.label, LABEL_MAX), content, appCount, json, auto, device }
}
