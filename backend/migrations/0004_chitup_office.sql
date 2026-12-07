-- 0004: CHITUP Office, an office suite made in Vietnam (AppImage), in Office and as the 2nd
-- alternative to Microsoft Office, Word, Excel and PowerPoint until votes reorder the list.
--   npx wrangler d1 execute vnlf-db --remote --file=migrations/0004_chitup_office.sql
-- Run after 0003_alternatives_seed.sql. Running it again changes nothing: the app and the
-- alternatives are INSERT OR IGNORE, and the older alternatives are moved down by one only for a
-- software that does not have CHITUP yet (the UPDATE runs before the INSERT and checks for it).
-- install_command stays NULL: the site shows the download page, not a command.

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, license,
  is_verified, user_id)
VALUES (
  '5c8d1f0a7b3e4a29b6d4e1c2f9a30b71', 'chitup-office', 'CHITUP Office',
  'Bộ văn phòng của người Việt: văn bản, bảng tính, trình chiếu và PDF',
  'An office suite made in Vietnam: documents, spreadsheets, slides and PDF',
  'Bộ văn phòng do người Việt làm, chạy không cần mạng và không cần tài khoản. Có văn bản, bảng tính, trình chiếu và PDF trong một ứng dụng, mở được tệp DOC, DOCX, XLSX và PPTX. Bản cho Linux là AppImage.' || char(10) || char(10) ||
  'Cần biết trước: ứng dụng còn mới, bản cho Linux 0.8.0 ra ngày 27/11/2026. Mã nguồn đóng; mỗi máy kích hoạt miễn phí cho cá nhân. Giá cho doanh nghiệp chưa công bố.',
  'An office suite made by Vietnamese people. It works offline and needs no account. Documents, spreadsheets, slides and PDF are in one app, and it opens DOC, DOCX, XLSX and PPTX files. The Linux version is an AppImage.' || char(10) || char(10) ||
  'Good to know: the app is new, the Linux version 0.8.0 came out on 27/11/2026. It is closed source; free activation for personal use, per computer. No price for companies announced yet.',
  'CHITUP', (SELECT id FROM categories WHERE slug = 'office'),
  'https://chitup.com/', 'https://chitup.com/download/', NULL, NULL,
  'Mã nguồn đóng, miễn phí cho cá nhân (kích hoạt cho 1 máy)',
  0, 'flathub-bot'
);

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'appimage' FROM apps WHERE slug = 'chitup-office';

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '0c2e7a94d1b64f58a3e9b7d6c5f12a80', id, 'icon', 'https://chitup.com/images/logo.svg', 0
FROM apps WHERE slug = 'chitup-office';

-- Make room: for each software that does not have CHITUP yet, alternatives at rank 2 or lower move down by one.
UPDATE alternatives SET seed_rank = seed_rank + 1
WHERE seed_rank >= 2
  AND software_id IN (SELECT id FROM software WHERE slug IN ('microsoft-office', 'microsoft-word', 'microsoft-excel', 'microsoft-powerpoint'))
  AND NOT EXISTS (
    SELECT 1 FROM alternatives c JOIN apps a ON a.id = c.app_id
    WHERE c.software_id = alternatives.software_id AND a.slug = 'chitup-office')
  AND EXISTS (SELECT 1 FROM apps WHERE slug = 'chitup-office');

INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank)
SELECT
  lower(hex(randomblob(16))), s.id, a.id, 0, 2
FROM software s JOIN apps a ON a.slug = 'chitup-office'
WHERE s.slug IN ('microsoft-office', 'microsoft-word', 'microsoft-excel', 'microsoft-powerpoint');
