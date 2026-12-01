-- 0002: Linux alternatives to Windows/macOS software, chosen by the community.
--
-- Replaces the list built into the frontend (frontend/src/data/alternatives.js).
-- 0003_alternatives_seed.sql brings that list in; run it right after this file:
--   npx wrangler d1 execute vnlf-db --remote --file=migrations/0002_alternatives.sql
--   npx wrangler d1 execute vnlf-db --remote --file=migrations/0003_alternatives_seed.sql
-- Both files only add tables and rows, and can run again safely (IF NOT EXISTS, INSERT OR IGNORE).
-- New local databases get them from `yarn db:init` (schema.sql, then this file).

-- Windows/macOS software that people want to replace: "Microsoft Office", "UniKey".
-- pending = proposed by a member, waits for a moderator; hidden = removed by a moderator.
CREATE TABLE IF NOT EXISTS software (
  id TEXT PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  slug TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  vendor TEXT,
  category_id INTEGER REFERENCES categories(id),
  status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN ('pending', 'approved', 'hidden')),
  created_by TEXT REFERENCES users(id) ON DELETE SET NULL,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

-- Every name a software is known by: its main name, other names ("Word", "WINWORD") and the
-- start of its installer's file name ("npp" for Notepad++). name_key = the name in lower case without
-- accents, spaces or punctuation (src/lib/names.ts). A name_key belongs to one software only.
CREATE TABLE IF NOT EXISTS software_names (
  name_key TEXT PRIMARY KEY,
  software_id TEXT NOT NULL REFERENCES software(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  shown INTEGER NOT NULL DEFAULT 1 -- 0 for installer file names, which are not shown on the page
);
CREATE INDEX IF NOT EXISTS idx_software_names_software ON software_names(software_id);

-- A Linux app that can replace a software. Members add them; they show at once and a moderator
-- can hide a wrong one. is_same = the Linux version of that same software (Chrome -> Google Chrome).
-- seed_rank keeps the order of the old list until people vote.
CREATE TABLE IF NOT EXISTS alternatives (
  id TEXT PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  software_id TEXT NOT NULL REFERENCES software(id) ON DELETE CASCADE,
  app_id TEXT NOT NULL REFERENCES apps(id) ON DELETE CASCADE,
  is_same INTEGER NOT NULL DEFAULT 0,
  up_count INTEGER NOT NULL DEFAULT 0,
  down_count INTEGER NOT NULL DEFAULT 0,
  seed_rank INTEGER NOT NULL DEFAULT 1000,
  status TEXT NOT NULL DEFAULT 'visible' CHECK(status IN ('visible', 'hidden')),
  created_by TEXT REFERENCES users(id) ON DELETE SET NULL,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  UNIQUE (software_id, app_id)
);
CREATE INDEX IF NOT EXISTS idx_alternatives_app ON alternatives(app_id);

-- One vote per member per alternative: 1 = replaces it, -1 = does not.
CREATE TABLE IF NOT EXISTS alternative_votes (
  alternative_id TEXT NOT NULL REFERENCES alternatives(id) ON DELETE CASCADE,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  vote INTEGER NOT NULL CHECK(vote IN (-1, 1)),
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  PRIMARY KEY (alternative_id, user_id)
);

-- Short notes on an alternative ("opens .docx, no macros"). Free text, so a moderator approves them.
CREATE TABLE IF NOT EXISTS alternative_notes (
  id TEXT PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  alternative_id TEXT NOT NULL REFERENCES alternatives(id) ON DELETE CASCADE,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  content TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN ('pending', 'approved', 'hidden')),
  created_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_alternative_notes_alt ON alternative_notes(alternative_id, status);

-- A Windows installer that a CaramOS computer opened and found no alternative for, sent when the
-- person pressed "Ask the community". Requests for the same software share one row (group_key from
-- groupKey). The names are free text from the computer, so they stay hidden until a moderator
-- approves them (pending -> open). resolved = an alternative was found (software_id).
CREATE TABLE IF NOT EXISTS help_requests (
  id TEXT PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  group_key TEXT NOT NULL UNIQUE,
  product_name TEXT,
  vendor TEXT,
  file_name TEXT NOT NULL,
  ask_count INTEGER NOT NULL DEFAULT 0,
  status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN ('pending', 'open', 'resolved', 'hidden')),
  software_id TEXT REFERENCES software(id) ON DELETE SET NULL,
  first_asked_at TEXT NOT NULL DEFAULT (datetime('now')),
  last_asked_at TEXT NOT NULL DEFAULT (datetime('now'))
);

-- "What do you use it for?", optional text sent with a request. Shown after a moderator approves it.
CREATE TABLE IF NOT EXISTS help_request_uses (
  id TEXT PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  request_id TEXT NOT NULL REFERENCES help_requests(id) ON DELETE CASCADE,
  content TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN ('pending', 'approved', 'hidden')),
  created_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_help_request_uses_request ON help_request_uses(request_id, status);

-- The public history: one row each time a computer asked for help (asked), or opened an installer
-- that already has alternatives while its owner chose to always share (opened). Nothing here says
-- which computer or person; no IP address is stored anywhere.
CREATE TABLE IF NOT EXISTS installer_events (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  kind TEXT NOT NULL CHECK(kind IN ('asked', 'opened')),
  request_id TEXT REFERENCES help_requests(id) ON DELETE CASCADE,
  software_id TEXT REFERENCES software(id) ON DELETE CASCADE,
  created_at TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_installer_events_created ON installer_events(created_at);
CREATE INDEX IF NOT EXISTS idx_installer_events_software ON installer_events(software_id);

-- Limits for POST /api/installers/report, so one computer cannot flood the list or the counts.
-- who = a hash of the sender's address, a secret and the date: it cannot be turned back into an
-- address and changes every day. what = 'hour:<YYYY-MM-DDTHH>' (a counter) or 'seen:<software>'
-- (counted once a day). Rows older than two days are deleted.
CREATE TABLE IF NOT EXISTS report_limits (
  who TEXT NOT NULL,
  what TEXT NOT NULL,
  count INTEGER NOT NULL DEFAULT 1,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  PRIMARY KEY (who, what)
);
