// The state of a "Nhờ tìm app" request as the CaramOS App Center shows it, and the id it installs an
// app by. No imports, so `npm test` can load it (routes/appRequests.ts uses it).
// What the App Center shows: searching (Đang tìm), found (Đã có), no_linux (Chưa có bản Linux),
// closed (a moderator removed the request, e.g. it was not an app).
export type AppRequestState = 'searching' | 'found' | 'no_linux' | 'closed'

export function stateOf(row: { status: string, outcome?: string | null, app_id?: string | null }): AppRequestState {
  if (row.status === 'hidden') return 'closed'
  if (row.status === 'resolved' && row.outcome === 'no_linux') return 'no_linux'
  if (row.status === 'resolved' && row.app_id) return 'found'
  return 'searching'
}

// The id the App Center installs an app by: caramos-app://install/<install_id>.
export function installId(app: { flatpak_id?: string | null, app_center_id?: string | null }): string | null {
  return app.app_center_id || app.flatpak_id || null
}
