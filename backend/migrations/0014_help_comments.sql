-- 0014: comments on the requests of "Cộng đồng giúp tìm" (owner 2026-12-22): how to install the app, what works in its
-- place. Both kinds of request have them (kind 'app' from "Nhờ tìm app", kind 'installer' from a Windows installer).
--   npx wrangler d1 execute vnlf-db --remote --file=migrations/0014_help_comments.sql
--
-- Nobody reads these tables to show a comment: every change writes the request's comments to one static file in R2
-- (lib/helpFiles.ts), and the App Center and this site read that file.
--   status: visible; held (reported by HOLD_AT members, waits for a moderator, not shown); hidden (a moderator's or the
--           writer's deletion; the row stays for the daily limit and for moderators).
CREATE TABLE IF NOT EXISTS help_comments (
  id TEXT PRIMARY KEY,
  request_id TEXT NOT NULL REFERENCES help_requests(id) ON DELETE CASCADE,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  content TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'visible' CHECK(status IN ('visible', 'held', 'hidden')),
  report_count INTEGER NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_help_comments_request ON help_comments(request_id, status, created_at);
CREATE INDEX IF NOT EXISTS idx_help_comments_user ON help_comments(user_id, created_at);
CREATE INDEX IF NOT EXISTS idx_help_comments_reported ON help_comments(status, created_at) WHERE report_count > 0;

-- One report per member and comment.
CREATE TABLE IF NOT EXISTS help_comment_reports (
  comment_id TEXT NOT NULL REFERENCES help_comments(id) ON DELETE CASCADE,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  PRIMARY KEY (comment_id, user_id)
);

-- What a member helped with (GET /api/help/mine): their suggestions, by who made them.
CREATE INDEX IF NOT EXISTS idx_alternatives_created_by ON alternatives(created_by, created_at);
CREATE INDEX IF NOT EXISTS idx_help_requests_software ON help_requests(software_id) WHERE software_id IS NOT NULL;

-- The visible comments of a request, counted when they change, so the list and the status answers do not count rows;
-- and when they last changed, for the cron to write their file again.
ALTER TABLE help_requests ADD COLUMN comment_count INTEGER NOT NULL DEFAULT 0;
ALTER TABLE help_requests ADD COLUMN comments_changed_at TEXT;
