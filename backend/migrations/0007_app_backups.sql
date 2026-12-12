-- "Sao lưu ứng dụng" into a member's account (CaramOS App Center, owner 2026-12-12).
-- content is the App Center's .caramos-apps file: the lists of apps to install (catalog ids, Flathub ids,
-- Ubuntu packages), the CaramOS version and edition, nothing else. label: the computer's name, as the member
-- saw it before saving. The API keeps the newest 10 per member.
CREATE TABLE IF NOT EXISTS app_backups (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  label TEXT NOT NULL DEFAULT '',
  edition TEXT NOT NULL DEFAULT '',
  caramos TEXT NOT NULL DEFAULT '',
  app_count INTEGER NOT NULL DEFAULT 0,
  content TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_app_backups_user ON app_backups(user_id, created_at);
