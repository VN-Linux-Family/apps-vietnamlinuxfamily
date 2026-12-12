-- "Nhờ tìm app" requests follow the VNLF account (owner 2026-12-12): a request sent from the CaramOS App Center while
-- signed in (or from this site with its session) is kept with that member, so every computer signed in to the account
-- lists it with its answer (GET /api/app-requests/status). help_requests keeps one row per name for everybody who
-- asked, so the members are rows here, not a column there. name: the name as this member typed it (help_requests keeps
-- the first asker's). Requests sent signed out have no row here: they stay with their computer, as before. Nothing
-- in help_requests changes.
CREATE TABLE IF NOT EXISTS help_request_accounts (
  request_id TEXT NOT NULL REFERENCES help_requests(id) ON DELETE CASCADE,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  asked_at TEXT NOT NULL DEFAULT (datetime('now')),
  PRIMARY KEY (request_id, user_id)
);
CREATE INDEX IF NOT EXISTS idx_help_request_accounts_user ON help_request_accounts(user_id, asked_at);
