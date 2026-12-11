-- Where the CaramOS App Center installs an app that is not on Flathub from: the "Nguồn cài" label
-- of its page here and in the App Center (catalog.json "source"). A Flathub app (flatpak_id) needs
-- none. 'community' is a Linux build that the app's developer did not make: its page says who
-- packages it (packaged_by) and that the developer does not support it.
ALTER TABLE apps ADD COLUMN install_source TEXT CHECK(install_source IN ('vendor-apt', 'vendor-deb',
  'vendor-appimage', 'vendor-archive', 'cli', 'wine', 'ubuntu', 'caramos-package', 'community'));
ALTER TABLE apps ADD COLUMN packaged_by TEXT;

UPDATE apps SET install_source = 'vendor-appimage' WHERE slug = 'chitup-office';
-- Zalo for Linux: the App Center installs it as zalo-full (a Linux build the Vietnam Linux Family
-- community repackages from Zalo's macOS app).
UPDATE apps SET app_center_id = 'zalo-full', install_source = 'community',
  packaged_by = 'Vietnam Linux Family (zalo-for-linux)' WHERE slug = 'zalo-for-linux';
