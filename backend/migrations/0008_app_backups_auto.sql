-- Automatic backups (App Center "Tự động sao lưu", owner 2026-12-12): after each change of a computer's apps the
-- App Center saves the list again. auto = 1 marks those; device is a hash the App Center makes from the computer's
-- machine id (never the id itself), so each computer keeps one automatic backup, replaced by the next.
ALTER TABLE app_backups ADD COLUMN auto INTEGER NOT NULL DEFAULT 0;
ALTER TABLE app_backups ADD COLUMN device TEXT NOT NULL DEFAULT '';
