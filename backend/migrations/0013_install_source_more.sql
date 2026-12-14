-- 0013: three more install sources, the rest of the CaramOS App Center's (caramos_app_center/catalog.py App.source),
-- for the pages tools/app-center/sync.mjs makes for every App Center app: vendor-flatpak (the developer's own Flatpak
-- repository, not Flathub: Notion), website (a website the App Center opens as an app: MiniMouse) and caramos (comes
-- with CaramOS).
--   npx wrangler d1 execute vnlf-db --remote --file=migrations/0013_install_source_more.sql
-- SQLite cannot change a CHECK, so the column is made again with the longer list and the values are copied over. The
-- apps table itself stays (rebuilding it would delete the reviews and pictures that point to it). Run it once.
ALTER TABLE apps ADD COLUMN install_source_new TEXT CHECK(install_source_new IN ('vendor-apt', 'vendor-deb',
  'vendor-appimage', 'vendor-archive', 'vendor-flatpak', 'cli', 'wine', 'ubuntu', 'caramos-package', 'caramos',
  'website', 'community'));
UPDATE apps SET install_source_new = install_source WHERE install_source IS NOT NULL;
ALTER TABLE apps DROP COLUMN install_source;
ALTER TABLE apps RENAME COLUMN install_source_new TO install_source;
