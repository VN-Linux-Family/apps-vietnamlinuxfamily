-- "Nhờ tìm app" (CaramOS App Center): a computer asks for any app it could not find, not only for a
-- Windows installer. The requests use help_requests and its moderation, with a kind.
--   kind 'installer': a Windows installer opened on CaramOS (POST /api/installers/report), as before;
--   kind 'app': a name typed in the App Center (POST /api/app-requests); file_name holds that name.
-- An app request is answered by a moderator: outcome 'found' with the app of this site (app_id), or
-- 'no_linux' when the app has no Linux version. status stays pending -> open -> resolved | hidden.
ALTER TABLE help_requests ADD COLUMN kind TEXT NOT NULL DEFAULT 'installer' CHECK(kind IN ('installer', 'app'));
ALTER TABLE help_requests ADD COLUMN app_id TEXT REFERENCES apps(id) ON DELETE SET NULL;
ALTER TABLE help_requests ADD COLUMN outcome TEXT CHECK(outcome IN ('found', 'no_linux'));
CREATE INDEX IF NOT EXISTS idx_help_requests_kind_status ON help_requests(kind, status);

-- The CaramOS App Center's own id for an app it installs without Flathub (its recipes):
-- caramos-app://install/<app_center_id>. NULL for Flathub apps, whose link carries flatpak_id.
ALTER TABLE apps ADD COLUMN app_center_id TEXT;
UPDATE apps SET app_center_id = 'chitup-office' WHERE slug = 'chitup-office';
