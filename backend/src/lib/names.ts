// Names of Windows/macOS software, and the keys used to find them.
//
// A key is a name in lower case without accents, spaces or punctuation (only a-z 0-9 + #):
// "Microsoft Office" -> "microsoftoffice", "Notepad++" -> "notepad++", "Cốc Cốc" -> "coccoc".
// Every name of a software (main name, other names, installer names) is stored as a key in
// software_names, and one key belongs to one software only, so a lookup never guesses.
//
// The CaramOS App Center does the same lookup on the computer (caramos_app_center/windows_files.py)
// against GET /api/alternatives/export. Keep both in step; names.test.ts holds the shared cases.

export function nameKey(text: string): string {
  return foldAccents(text).toLowerCase().replace(/[^a-z0-9+#]/g, '')
}

function foldAccents(text: string): string {
  return text.normalize('NFKD').replace(/[\u0300-\u036f]/g, '').replace(/[đĐ]/g, 'd')
}

// Words that installers add to their file or product name. Longer ones first.
const INSTALLER_WORDS = /64-bit|32-bit|64bit|32bit|x86_64|x64|x86|win64|win32|amd64|arm64|setup|installer|install|full|portable/g
const INSTALLER_EXT = /\.(exe|msi|msix|msixbundle|appx|appxbundle)$/i
const VERSION_TOKEN = /^v?\d/
const MAX_TOKENS = 8

// Words of a name, with letters and digits apart: "idman642build25" -> idman 642 build 25.
function tokens(text: string): string[] {
  const cleaned = foldAccents(text).toLowerCase()
    .replace(/\(.*?\)|\[.*?\]/g, ' ')
    .replace(INSTALLER_WORDS, ' ')
    .replace(/([a-z+#])(\d)/g, '$1 $2')
    .replace(/(\d)([a-z])/g, '$1 $2')
  return cleaned.split(/[^a-z0-9+#]+/).filter(Boolean).slice(0, MAX_TOKENS)
}

// Keys to try for one installer name, most specific first: the leading words joined, longest run
// first. "ZaloSetup-24.9.1.exe" -> zalo2491, zalo249, zalo24, zalo;
// "Microsoft 365 Apps" -> microsoft365apps, microsoft365, microsoft.
export function lookupKeys(text: string): string[] {
  const words = tokens(text.replace(INSTALLER_EXT, ''))
  const keys: string[] = []
  for (let n = words.length; n >= 1; n--) keys.push(words.slice(0, n).join(''))
  return [...new Set(keys)].filter(key => key.length >= 2)
}

// The keys for an installer that a CaramOS computer opened: its product name first (read from the
// file's version information), then its file name.
export function installerKeys(fileName: string, productName?: string | null): string[] {
  const keys = productName ? lookupKeys(productName) : []
  return [...new Set([...keys, ...lookupKeys(fileName)])]
}

// One key per software for counting requests: the words before the first version number.
// "ZaloSetup-24.9.1.exe" and "ZaloSetup-24.10.0.exe" both give "zalo".
export function groupKey(text: string): string {
  const words = tokens(text.replace(INSTALLER_EXT, ''))
  const kept: string[] = []
  for (const word of words) {
    if (kept.length && VERSION_TOKEN.test(word)) break
    kept.push(word)
  }
  return kept.join('')
}

// Address of a software page: "Microsoft Office" -> "microsoft-office", "Cốc Cốc" -> "coc-coc".
export function slugify(text: string): string {
  return foldAccents(text).toLowerCase()
    .replace(/\+/g, ' plus ')
    .replace(/#/g, ' sharp ')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .slice(0, 80)
}

// The file name part of a path sent by a computer, without folders: only the name is kept.
export function baseName(path: string): string {
  return path.split(/[\\/]/).pop()?.trim() || ''
}
