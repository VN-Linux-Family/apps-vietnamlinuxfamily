-- "Báo cáo app" (owner 2026-12-12): a report about an app, to the CaramOS team. The CaramOS App Center installs many
-- apps its own way (CaramOS recipes: vendor apt, .deb, AppImage, archives, scripts, Wine; Flathub; the Ubuntu archive),
-- so the App Center sends one (only when the person presses Gửi after seeing all of it), and so does the report form on
-- each app page of this site (signed in). Never public: only moderators read them (Moderation page, "Báo cáo app");
-- the computer that sent one, and the account, see its status and the reply.
--   kind: install (does not install, or an update or removal fails), broken (installed but does not open or runs
--         badly), wrong_info (description, licence, install source, pictures), malware (malware or a scam: listed
--         first), copyright (breaks copyright, or content that does not belong), other.
--   via: app-center or web; device: the App Center's hash of the computer's machine id (never the id itself), the key
--        of "my reports" and of the daily limit, NULL from the web; user_id: the account, when signed in.
--   app_id: a catalog id, a Flathub id, an Ubuntu package or this site's slug; source: how the App Center installs it
--           (the recipe's method: apt, deb, flatpak, appimage, archive, script, wine…).
--   action: what failed, for install and broken (install, update, remove; open), else NULL.
--   free_disk_mb: free space in the home folder, MB. error: the reason the App Center showed.
--   log: what the installer printed (install) or what the app printed when the App Center opened it (broken), with the
--        home folder, user and computer names, addresses, emails and passwords or tokens taken out on the computer
--        before the person saw it (at most 32 KB); note: the person's words (at most 1000 characters).
--   status: new (mới), looking (đang xem), fixed (đã sửa), wont_fix (không sửa được); reply: the team's answer.
CREATE TABLE IF NOT EXISTS app_reports (
  id TEXT PRIMARY KEY,
  kind TEXT NOT NULL CHECK(kind IN ('install', 'broken', 'wrong_info', 'malware', 'copyright', 'other')),
  via TEXT NOT NULL DEFAULT 'app-center' CHECK(via IN ('app-center', 'web')),
  device TEXT,
  user_id TEXT REFERENCES users(id) ON DELETE SET NULL,
  app_id TEXT NOT NULL,
  app_name TEXT NOT NULL DEFAULT '',
  source TEXT NOT NULL DEFAULT '',
  action TEXT CHECK(action IS NULL OR action IN ('install', 'update', 'remove', 'open')),
  app_center TEXT NOT NULL DEFAULT '',
  caramos TEXT NOT NULL DEFAULT '',
  edition TEXT NOT NULL DEFAULT '',
  language TEXT NOT NULL DEFAULT '',
  free_disk_mb INTEGER,
  error TEXT NOT NULL DEFAULT '',
  log TEXT NOT NULL DEFAULT '',
  note TEXT NOT NULL DEFAULT '',
  status TEXT NOT NULL DEFAULT 'new' CHECK(status IN ('new', 'looking', 'fixed', 'wont_fix')),
  reply TEXT NOT NULL DEFAULT '',
  replied_at TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_app_reports_status ON app_reports(status, created_at);
CREATE INDEX IF NOT EXISTS idx_app_reports_kind ON app_reports(kind, created_at);
CREATE INDEX IF NOT EXISTS idx_app_reports_device ON app_reports(device, created_at) WHERE device IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_app_reports_user ON app_reports(user_id, created_at) WHERE user_id IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_app_reports_app ON app_reports(app_id, created_at);
