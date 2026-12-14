-- Pages for the CaramOS App Center's apps that the site had no page for, made by tools/app-center/sync.mjs
-- from catalog.json of CaramOS-app-center f14a1d7 and extra.json. 62 apps.
--   npx wrangler d1 execute vnlf-db --remote --file=tools/app-center/app-center-apps.sql
-- Only adds what is not there (INSERT OR IGNORE, NOT EXISTS): pages already on the site stay as they are.

-- Cốc Cốc (vendor-apt)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'coccoc', 'coccoc', 'Cốc Cốc', 'Trình duyệt Việt Nam', 'Vietnamese web browser',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Tải video, nhạc từ trang web chỉ một cú bấm' || char(10) || '- Chặn quảng cáo có sẵn' || char(10) || '- Giao diện và hỗ trợ khách hàng bằng tiếng Việt' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Bản Linux còn đang thử nghiệm' || char(10) || '- Mã nguồn đóng' || char(10) || '' || char(10) || '**Giấy phép:** Miễn phí nhưng mã nguồn đóng, theo điều khoản của Cốc Cốc.',
  '**Strengths**' || char(10) || '' || char(10) || '- Downloads video and music from web pages in one click' || char(10) || '- Built-in ad blocker' || char(10) || '- Vietnamese interface and customer support' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- The Linux build is still experimental' || char(10) || '- Closed source' || char(10) || '' || char(10) || '**Licence:** Free of charge but closed source, under Cốc Cốc''s terms.',
  'Cốc Cốc', c.id, 'https://coccoc.com/', NULL, NULL, NULL, 'coccoc',
  'vendor-apt', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'network'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'coccoc' OR id = 'coccoc');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'coccoc' AND slug = 'coccoc'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'coccoc');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '6d36b94afe0c7ec538ee88123f225234', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/coccoc/ad7cbf529d0d65e88976d13ca27fcf9b.png', 0 FROM apps WHERE id = 'coccoc' AND slug = 'coccoc'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'coccoc' AND type = 'icon');

-- LINE (wine)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'line', 'line', 'LINE', 'Nhắn tin LINE bằng bản cho Windows của LINE, chạy qua Wine', 'LINE messaging with LINE''s own Windows app, through Wine',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Bản LINE chính hãng cho Windows, tải thẳng từ máy chủ của LINE' || char(10) || '- Vẫn dùng được sau khi LINE ngừng bản cho Chrome ngày 26/1/2027' || char(10) || '- LINE tự cập nhật như trên Windows' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Không chính thức: LINE không hỗ trợ Linux hay Wine, một bản cập nhật của LINE có thể làm nó ngừng chạy' || char(10) || '- Mỗi tài khoản chỉ đăng nhập trên một máy tính cùng lúc' || char(10) || '- Gọi thoại và gọi video chưa được thử' || char(10) || '' || char(10) || '**Giấy phép:** LINE miễn phí nhưng mã nguồn đóng, theo điều khoản của LY Corporation. Phần chạy LINE qua Wine dựa trên line-desktop, giấy phép MIT.' || char(10) || '' || char(10) || '**Trước khi cài: Cài LINE qua Wine?**' || char(10) || '' || char(10) || 'LINE không có bản cho Linux. App Center cài Wine; lần đầu bạn mở LINE, máy tải bản LINE cho Windows từ máy chủ của LINE rồi hiện cửa sổ cài của LINE. Cách này không chính thức: LY Corporation, công ty làm LINE, không hỗ trợ nó. Bọn mình đã thử tới màn hình đăng nhập, chưa thử nhắn tin hay gọi điện.' || char(10) || '' || char(10) || '- Lần đầu mở LINE mất khoảng 2 phút. Khi cửa sổ cài của LINE hiện ra, bạn đánh dấu đồng ý với điều khoản của LINE rồi bấm nút màu xanh lá.' || char(10) || '- LINE chỉ chạy khi các tệp hệ thống của Windows có chữ ký. Vì vậy máy ký các tệp đó của Wine bằng một chứng chỉ tự tạo, chỉ trong thư mục LINE của bạn. Một bản cập nhật của LINE có thể chặn cách này bất cứ lúc nào.' || char(10) || '- Mỗi tài khoản LINE chỉ đăng nhập trên một máy tính cùng lúc. Đăng nhập ở đây thì LINE trên máy tính khác, kể cả LINE cho Chrome, bị đăng xuất.' || char(10) || '- Wine và LINE chiếm khoảng 1,5 GB ổ đĩa.' || char(10) || '' || char(10) || '[Tìm hiểu thêm](https://github.com/michaelyshung/line-desktop)',
  '**Strengths**' || char(10) || '' || char(10) || '- LINE''s own Windows app, downloaded from LINE''s server' || char(10) || '- Keeps working after LINE ends LINE for Chrome on 26/1/2027' || char(10) || '- LINE updates itself as on Windows' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Unofficial: LINE does not support Linux or Wine, and a LINE update may stop it from working' || char(10) || '- An account can be logged in on one computer at a time' || char(10) || '- Voice and video calls have not been tried' || char(10) || '' || char(10) || '**Licence:** LINE is free of charge but closed source, under LY Corporation''s terms. The part that runs it through Wine is based on line-desktop, MIT licence.' || char(10) || '' || char(10) || '**Before you install: Install LINE through Wine?**' || char(10) || '' || char(10) || 'LINE has no Linux app. The App Center installs Wine; the first time you open LINE, the computer downloads LINE''s Windows app from LINE''s server and shows LINE''s installer. This is unofficial: LY Corporation, the company behind LINE, does not support it. We have tried it up to the login screen, not messaging or calls.' || char(10) || '' || char(10) || '- The first time, LINE takes about 2 minutes to open. When LINE''s installer shows, tick that you agree to LINE''s terms and press the green button.' || char(10) || '- LINE only runs when Windows'' system files are signed, so the computer signs Wine''s copies of them with a certificate it makes, only in your LINE folder. A LINE update may block this at any time.' || char(10) || '- A LINE account can be logged in on one computer at a time. Logging in here logs out LINE on another computer, LINE for Chrome included.' || char(10) || '- Wine and LINE take about 1.5 GB of disk space.' || char(10) || '' || char(10) || '[Learn more](https://github.com/michaelyshung/line-desktop)',
  'LY Corporation', c.id, 'https://line.me/', NULL, NULL, NULL, 'line',
  'wine', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'network'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'line' OR id = 'line');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'f734be259f000f4c8aa7162de9de6f6b', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/line/a70ff767fdd34ba4942f14e29e753a02.png', 0 FROM apps WHERE id = 'line' AND slug = 'line'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'line' AND type = 'icon');

-- TeamViewer (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'teamviewer', 'teamviewer', 'TeamViewer', 'Điều khiển máy tính từ xa, dùng chung với TeamViewer trên Windows', 'Remote desktop that works with TeamViewer on Windows',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Người giúp bạn dùng TeamViewer trên Windows, macOS hay điện thoại kết nối được' || char(10) || '- Bản .deb của hãng; khi cài, TeamViewer tự thêm kho phần mềm của nó và cập nhật cùng hệ thống' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Chỉ miễn phí khi dùng cá nhân; dùng cho công việc ở công ty phải mua giấy phép' || char(10) || '- Luôn chạy nền từ khi bật máy để chờ kết nối, kể cả khi đã đóng cửa sổ' || char(10) || '- Kẻ lừa đảo hay nhờ cài TeamViewer: chỉ cho người bạn biết rõ điều khiển máy' || char(10) || '- Cài xong chiếm khoảng 550 MB' || char(10) || '' || char(10) || '**Giấy phép:** TeamViewer ghi rõ: miễn phí cho dùng cá nhân. Công ty, trường học dùng cho công việc cần mua giấy phép. Mã nguồn đóng.',
  '**Strengths**' || char(10) || '' || char(10) || '- Whoever helps you can connect from TeamViewer on Windows, macOS or a phone' || char(10) || '- The developer''s .deb; it adds TeamViewer''s software archive and is updated with the system' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Free for personal use only; work use in a company needs a licence' || char(10) || '- Runs in the background from start-up to wait for connections, also when its window is closed' || char(10) || '- Scammers often ask people to install TeamViewer: only let people you know control your computer' || char(10) || '- Takes about 550 MB once installed' || char(10) || '' || char(10) || '**Licence:** TeamViewer says it is free for personal use. Companies and schools using it for work need a licence. Closed source.',
  'TeamViewer SE', c.id, 'https://www.teamviewer.com/', NULL, NULL, NULL, 'teamviewer',
  'vendor-deb', NULL, 'Miễn phí cho cá nhân, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'network'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'teamviewer' OR id = 'teamviewer');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'teamviewer' AND slug = 'teamviewer'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'teamviewer');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '3d8afac2fe54ca0e1ac921a3a68c0ca7', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/teamviewer/3268e6fb2a35cc5a09f315c3005a4ce8.png', 0 FROM apps WHERE id = 'teamviewer' AND slug = 'teamviewer'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'teamviewer' AND type = 'icon');

-- Webex (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'webex', 'webex', 'Webex', 'Họp video và nhắn tin của Cisco, cho công ty dùng Webex', 'Cisco''s video meetings and messaging, for companies on Webex',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Vào cuộc họp Webex của công ty, đối tác bằng app, chia sẻ màn hình, nhắn tin' || char(10) || '- Gói miễn phí cho họp không giới hạn số lần' || char(10) || '- Bản chính hãng, Cisco làm sẵn cho Ubuntu 24.04' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Gói miễn phí: mỗi cuộc họp tối đa 40 phút và 100 người' || char(10) || '- Bản Linux không cho người khác điều khiển máy từ xa' || char(10) || '- App Center không tự cập nhật Webex' || char(10) || '- Cài xong chiếm khoảng 1 GB; mã nguồn đóng' || char(10) || '' || char(10) || '**Giấy phép:** Miễn phí với gói Webex Free (họp tối đa 40 phút); các gói nhiều hơn phải trả phí. Mã nguồn đóng.',
  '**Strengths**' || char(10) || '' || char(10) || '- Join your company''s or partners'' Webex meetings in the app, share your screen, send messages' || char(10) || '- The free plan has unlimited meetings' || char(10) || '- The official build, made by Cisco for Ubuntu 24.04' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Free plan: up to 40 minutes and 100 people per meeting' || char(10) || '- The Linux app does not let others control your computer' || char(10) || '- The App Center does not update Webex itself' || char(10) || '- Takes about 1 GB once installed; closed source' || char(10) || '' || char(10) || '**Licence:** Free with the Webex Free plan (meetings up to 40 minutes); bigger plans are paid. Closed source.',
  'Cisco', c.id, 'https://www.webex.com/', NULL, NULL, NULL, 'webex',
  'vendor-deb', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'network'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'webex' OR id = 'webex');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'webex' AND slug = 'webex'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'webex');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'c1ad073c4aa3854fca32aa130fb71d88', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/webex/85a36c5eebc47ab5a2264fc05a512acf.png', 0 FROM apps WHERE id = 'webex' AND slug = 'webex'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'webex' AND type = 'icon');

-- MEGA (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'mega', 'mega', 'MEGA', 'Đồng bộ và sao lưu tệp với MEGA, mã hóa trên máy', 'Sync and back up files with MEGA, encrypted on your computer',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Tệp được mã hóa ngay trên máy trước khi tải lên' || char(10) || '- Đồng bộ thư mục, sao lưu máy, tải lên và tải xuống; có giao diện tiếng Việt' || char(10) || '- Bản chính hãng của MEGA, tự lên bản mới cùng các bản cập nhật của máy' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Gói miễn phí có giới hạn dung lượng; muốn nhiều hơn phải trả phí' || char(10) || '- Chưa có biểu tượng trạng thái trong Nemo hay Thunar' || char(10) || '- Cài xong chiếm khoảng 198 MB' || char(10) || '' || char(10) || '**Giấy phép:** Miễn phí, có gói trả phí. Mã nguồn được công bố để xem theo giấy phép riêng của MEGA, không phải mã nguồn mở.',
  '**Strengths**' || char(10) || '' || char(10) || '- Files are encrypted on your computer before they are uploaded' || char(10) || '- Folder sync, computer backup, uploads and downloads; has a Vietnamese interface' || char(10) || '- The official build from MEGA, kept up to date with the computer''s updates' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- The free plan has limited space; more is paid' || char(10) || '- No status icons in Nemo or Thunar' || char(10) || '- Takes about 198 MB once installed' || char(10) || '' || char(10) || '**Licence:** Free, with paid plans. The source code is published for review under MEGA''s own licence, not as open source.',
  'MEGA', c.id, 'https://mega.io/desktop', NULL, NULL, NULL, 'mega',
  'vendor-deb', NULL, 'Miễn phí, giấy phép riêng của MEGA', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'network'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'mega' OR id = 'mega');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'mega' AND slug = 'mega'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'mega');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'bd53312ad91c01d69cc7667a52c6f1a7', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/mega/a6a6c241f199a70c5d29f65213509d89.png', 0 FROM apps WHERE id = 'mega' AND slug = 'mega'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'mega' AND type = 'icon');

-- Seafile (vendor-appimage)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'seafile', 'seafile', 'Seafile', 'Đồng bộ thư mục với máy chủ Seafile của công ty', 'Sync folders with your company''s Seafile server',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Công ty tự giữ máy chủ và dữ liệu' || char(10) || '- Đồng bộ thư mục, chia sẻ thư viện tệp với đồng nghiệp' || char(10) || '- Mã nguồn mở, miễn phí; bản AppImage chính hãng, App Center cập nhật' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Chỉ là app để vào: công ty phải có máy chủ Seafile' || char(10) || '- Cài xong chiếm khoảng 185 MB' || char(10) || '' || char(10) || '**Giấy phép:** App mã nguồn mở (Apache-2.0), miễn phí. Máy chủ Seafile có bản cộng đồng miễn phí và bản Pro trả phí.',
  '**Strengths**' || char(10) || '' || char(10) || '- Your company keeps the server and the data' || char(10) || '- Folder sync, file libraries shared with colleagues' || char(10) || '- Open source, free; the official AppImage, updated by the App Center' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- It is only the app: your company needs a Seafile server' || char(10) || '- Takes about 185 MB once installed' || char(10) || '' || char(10) || '**Licence:** Open source app (Apache-2.0), free. The Seafile server has a free community edition and a paid Pro edition.',
  'Seafile Ltd.', c.id, 'https://www.seafile.com/en/download/', NULL, NULL, NULL, 'seafile',
  'vendor-appimage', NULL, 'Apache-2.0', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'network'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'seafile' OR id = 'seafile');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'appimage' FROM apps WHERE id = 'seafile' AND slug = 'seafile'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'seafile');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '79b63f02a3332983333b5040ee7e393b', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/seafile/243d735afdada275c83b52b99ef32e9e.png', 0 FROM apps WHERE id = 'seafile' AND slug = 'seafile'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'seafile' AND type = 'icon');

-- OneDrive Client for Linux (community)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'onedrive', 'onedrive', 'OneDrive Client for Linux', 'Đồng bộ OneDrive bằng app dòng lệnh do cộng đồng làm', 'Sync OneDrive with a community-made command-line client',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Đồng bộ thư mục ~/OneDrive với OneDrive cá nhân hoặc OneDrive công ty (Microsoft 365)' || char(10) || '- Chạy nền, đồng bộ ngay khi tệp đổi' || char(10) || '- Mã nguồn mở, miễn phí, còn được duy trì; cập nhật cùng hệ thống' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Không có cửa sổ riêng: đăng nhập qua trình duyệt, bật tự đồng bộ bằng một lệnh' || char(10) || '- Microsoft không làm và không hỗ trợ app này' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (GPL-3.0), miễn phí. Cần tài khoản Microsoft có OneDrive.' || char(10) || '' || char(10) || '**Trước khi cài: Cài OneDrive bản cộng đồng?**' || char(10) || '' || char(10) || 'Microsoft không làm OneDrive cho Linux. App này là OneDrive Client for Linux của Alex Braunegg (dự án abraunegg/onedrive trên GitHub); bản cài cho Ubuntu do Norbert Preining làm. Microsoft không hỗ trợ app này: gặp lỗi thì báo cho dự án trên GitHub, đừng báo cho Microsoft.' || char(10) || '' || char(10) || '- Đăng nhập: mở OneDrive trong menu. Một cửa sổ dòng lệnh hiện ra và trình duyệt mở trang đăng nhập của Microsoft. Đăng nhập xong thì app tự nhận, cửa sổ dòng lệnh tự đóng.' || char(10) || '- Bật tự đồng bộ: mở Terminal, gõ systemctl --user enable --now onedrive. Lần đầu, app tải toàn bộ OneDrive về thư mục ~/OneDrive.' || char(10) || '- Cài xong chiếm khoảng 15 MB.' || char(10) || '' || char(10) || '[Tìm hiểu thêm](https://github.com/abraunegg/onedrive/blob/master/docs/usage.md)',
  '**Strengths**' || char(10) || '' || char(10) || '- Syncs the ~/OneDrive folder with personal OneDrive or work OneDrive (Microsoft 365)' || char(10) || '- Runs in the background and syncs as soon as files change' || char(10) || '- Open source, free, still maintained; updated with the system' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- No window of its own: you sign in through the web browser and turn on syncing with one command' || char(10) || '- Microsoft does not make or support this app' || char(10) || '' || char(10) || '**Licence:** Open source (GPL-3.0), free. Needs a Microsoft account with OneDrive.' || char(10) || '' || char(10) || '**Before you install: Install the community OneDrive client?**' || char(10) || '' || char(10) || 'Microsoft makes no OneDrive app for Linux. This is Alex Braunegg''s OneDrive Client for Linux (the abraunegg/onedrive project on GitHub); Norbert Preining makes the version for Ubuntu. Microsoft does not support it: report problems to the project on GitHub, not to Microsoft.' || char(10) || '' || char(10) || '- To sign in, open OneDrive from the menu. A terminal window opens and the web browser shows Microsoft''s sign-in page. Once you sign in, the app picks it up and the terminal window closes.' || char(10) || '- To sync on its own, open Terminal and type systemctl --user enable --now onedrive. The first time, the app downloads your whole OneDrive into ~/OneDrive.' || char(10) || '- Takes about 15 MB once installed.' || char(10) || '' || char(10) || '[Learn more](https://github.com/abraunegg/onedrive/blob/master/docs/usage.md)',
  'Alex Braunegg (dự án abraunegg/onedrive)', c.id, 'https://github.com/abraunegg/onedrive', NULL, NULL, NULL, 'onedrive',
  'community', 'Alex Braunegg và Norbert Preining', 'GPL-3.0', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'network'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'onedrive' OR id = 'onedrive');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'd12b96fb80ef9aab32412e451ad436a4', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/onedrive/bfb8ab12aa48efbff7c0f375320c6c89.png', 0 FROM apps WHERE id = 'onedrive' AND slug = 'onedrive'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'onedrive' AND type = 'icon');

-- Vibe (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'vibe', 'vibe', 'Vibe', 'Chép lời ghi âm và video thành chữ, chạy ngay trên máy', 'Turn recordings and videos into text, right on this computer',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Chép lời bằng Whisper chạy trên máy: âm thanh không gửi lên mạng' || char(10) || '- Chép tiếng Việt tốt (đã thử) và nhiều thứ tiếng khác; xuất phụ đề SRT, VTT, văn bản, DOCX' || char(10) || '- Mã nguồn mở (MIT), miễn phí; App Center cập nhật' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Lần đầu mở, app tự tải mô hình chép lời khoảng 1,6 GB' || char(10) || '- Cần khoảng 2 GB RAM trống. Máy yếu chép lời chậm: 20 giây ghi âm mất 4 phút trên máy thử 2 nhân, 2 phút trên máy 4 nhân' || char(10) || '- App gửi số liệu dùng app ẩn danh cho nhóm làm Vibe; tắt ở Cài đặt, mục Dữ liệu ẩn danh' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (MIT), miễn phí.',
  '**Strengths**' || char(10) || '' || char(10) || '- Transcribes with Whisper on this computer: no audio goes online' || char(10) || '- Transcribes Vietnamese well (tried) and many other languages; exports SRT, VTT subtitles, text, DOCX' || char(10) || '- Open source (MIT), free; updated by the App Center' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- The first time, it downloads a speech model of about 1.6 GB on its own' || char(10) || '- Needs about 2 GB of free memory. Slow on a weak computer: 20 seconds of speech took 4 minutes on our 2-core test machine, 2 minutes on a 4-core one' || char(10) || '- The app sends anonymous usage data to the Vibe team; turn it off in Settings, Anonymous analytics' || char(10) || '' || char(10) || '**Licence:** Open source (MIT), free.',
  'thewh1teagle', c.id, 'https://thewh1teagle.github.io/vibe/', NULL, NULL, NULL, 'vibe',
  'vendor-deb', NULL, 'MIT', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'audiovideo'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'vibe' OR id = 'vibe');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'vibe' AND slug = 'vibe'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'vibe');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '8353493393e65350af6e77f774fbdbc4', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/vibe/1fa47f64260ea73a867a6c443cc25e39.png', 0 FROM apps WHERE id = 'vibe' AND slug = 'vibe'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'vibe' AND type = 'icon');

-- Pinokio (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'pinokio', 'pinokio', 'Pinokio', 'Cài và chạy app AI mã nguồn mở bằng một cú bấm', 'Install and run open-source AI apps in one click',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Có sẵn danh sách app AI (tạo ảnh, giọng nói, chat) để cài một chạm' || char(10) || '- Mỗi app nằm trong thư mục riêng, gỡ dễ' || char(10) || '- Mã nguồn mở (MIT), miễn phí; App Center cập nhật' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Nhiều app trong đó cần card đồ họa NVIDIA mạnh và hàng chục GB ổ đĩa' || char(10) || '- Các script cài app trong Pinokio do cộng đồng viết; Pinokio và CaramOS không kiểm chúng' || char(10) || '- Cài xong chiếm khoảng 445 MB, chưa kể các app AI' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (MIT), miễn phí. Mỗi app AI cài trong Pinokio có giấy phép riêng.',
  '**Strengths**' || char(10) || '' || char(10) || '- A list of AI apps (images, voice, chat) to install in one click' || char(10) || '- Each app lives in its own folder and is easy to delete' || char(10) || '- Open source (MIT), free; updated by the App Center' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Many of its apps need a strong NVIDIA graphics card and tens of GB of disk' || char(10) || '- The install scripts in Pinokio are written by its community; neither Pinokio nor CaramOS checks them' || char(10) || '- Takes about 445 MB once installed, not counting the AI apps' || char(10) || '' || char(10) || '**Licence:** Open source (MIT), free. Each AI app installed in Pinokio has its own licence.',
  'Pinokio', c.id, 'https://pinokio.co/', NULL, NULL, NULL, 'pinokio',
  'vendor-deb', NULL, 'MIT', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'utility'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'pinokio' OR id = 'pinokio');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'pinokio' AND slug = 'pinokio'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'pinokio');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '49e207fc878b0aeff9eec7baf2bd6826', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/pinokio/abf6594277e870bd9837da67d4025f51.png', 0 FROM apps WHERE id = 'pinokio' AND slug = 'pinokio'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'pinokio' AND type = 'icon');

-- Microsoft Core Fonts (ubuntu)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'ms-fonts', 'ms-fonts', 'Microsoft Core Fonts', 'Times New Roman, Arial, Verdana...', 'Times New Roman, Arial, Verdana...',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- File Word, Excel gửi từ Windows hiển thị đúng phông' || char(10) || '- Dùng cho mọi bộ văn phòng và trình duyệt' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Không có Calibri, Cambria (phông của Office mới)' || char(10) || '' || char(10) || '**Giấy phép:** Miễn phí nhưng mã nguồn đóng, theo điều khoản của Microsoft. Được dùng, không được bán lại.',
  '**Strengths**' || char(10) || '' || char(10) || '- Word and Excel files from Windows show the right fonts' || char(10) || '- Works for every office suite and browser' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Does not include Calibri or Cambria (newer Office fonts)' || char(10) || '' || char(10) || '**Licence:** Free of charge but closed source, under Microsoft''s terms. They may be used, not resold.',
  'Microsoft', c.id, 'https://packages.ubuntu.com/noble/ttf-mscorefonts-installer', NULL, NULL, NULL, 'ms-fonts',
  'ubuntu', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'utility'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'ms-fonts' OR id = 'ms-fonts');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'ms-fonts' AND slug = 'ms-fonts'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'ms-fonts');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '6684c89016c8f4390f3be7def834e4cd', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/ms-fonts/42358113d3d6dcc74d5a8e3eeb6201bd.svg', 0 FROM apps WHERE id = 'ms-fonts' AND slug = 'ms-fonts'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'ms-fonts' AND type = 'icon');

-- Ventoy (vendor-archive)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'ventoy', 'ventoy', 'Ventoy', 'Tạo USB cài Windows, Linux: chép file ISO vào USB là khởi động được, như Rufus', 'Makes a USB stick that installs Windows or Linux: copy ISO files onto it and boot, like Rufus',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Một USB chứa được nhiều file ISO, lúc bật máy chọn file muốn dùng' || char(10) || '- Thêm hay bớt ISO chỉ cần chép hoặc xóa file, không phải tạo lại USB' || char(10) || '- Miễn phí, mã nguồn mở' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Lần tạo đầu xóa sạch dữ liệu đang có trên USB' || char(10) || '- Cửa sổ tiếng Anh, hỏi mật khẩu quản trị mỗi lần mở' || char(10) || '- Không tự cập nhật: cài lại trong App Center để có bản mới' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (GPLv3), dùng miễn phí, kể cả trong công ty.',
  '**Strengths**' || char(10) || '' || char(10) || '- One USB stick holds many ISO files; pick one when the computer starts' || char(10) || '- Add or remove an ISO by copying or deleting the file, without making the stick again' || char(10) || '- Free and open source' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Making the stick the first time erases everything on it' || char(10) || '- English window; asks for the administrator password every time it opens' || char(10) || '- Does not update itself: install it again from the App Center for a newer version' || char(10) || '' || char(10) || '**Licence:** Open source (GPLv3), free to use, also in companies.',
  'longpanda (Ventoy)', c.id, 'https://www.ventoy.net/', NULL, NULL, NULL, 'ventoy',
  'vendor-archive', NULL, 'GPL-3.0', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'system'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'ventoy' OR id = 'ventoy');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '00098496762abb014a799f9148d0ce58', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/ventoy/48e37bc4212d610252cd9504de2e1587.png', 0 FROM apps WHERE id = 'ventoy' AND slug = 'ventoy'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'ventoy' AND type = 'icon');

-- OpenConnect (ubuntu)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'openconnect', 'openconnect', 'OpenConnect', 'Kết nối VPN Cisco AnyConnect của cơ quan, trường học', 'Connects to Cisco AnyConnect VPNs at work or school',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Thêm VPN Cisco AnyConnect (nay là Cisco Secure Client) ngay trong phần cài đặt mạng, không cần phần mềm của Cisco' || char(10) || '- Vào được các trang chỉ mở trong mạng của cơ quan, như cổng thông tin cho cán bộ, công chức' || char(10) || '- Cũng kết nối được VPN GlobalProtect, Fortinet, Pulse Secure' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần địa chỉ máy chủ VPN và tài khoản do cơ quan cấp' || char(10) || '- VPN bắt máy cài phần mềm kiểm tra của Cisco (HostScan) có thể không vào được' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở, dùng miễn phí, kể cả trong công ty.',
  '**Strengths**' || char(10) || '' || char(10) || '- Adds a Cisco AnyConnect VPN (now Cisco Secure Client) right in the network settings, without Cisco''s software' || char(10) || '- Reaches pages that only open inside your workplace''s network, such as portals for civil servants' || char(10) || '- Also connects to GlobalProtect, Fortinet and Pulse Secure VPNs' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs the VPN server''s address and an account from your workplace' || char(10) || '- A VPN that requires Cisco''s HostScan check on the computer may not let it in' || char(10) || '' || char(10) || '**Licence:** Open source, free to use, also in companies.',
  'Dự án OpenConnect', c.id, 'https://www.infradead.org/openconnect/', NULL, 'sudo apt install openconnect network-manager-openconnect-gnome', NULL, 'openconnect',
  'ubuntu', NULL, 'Mã nguồn mở', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'network'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'openconnect' OR id = 'openconnect');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'openconnect' AND slug = 'openconnect'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'openconnect');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'baab698d8717280d75cb26a53bfffdd3', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/openconnect/6f73b8ec1e69164b6d54a043655f313d.svg', 0 FROM apps WHERE id = 'openconnect' AND slug = 'openconnect'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'openconnect' AND type = 'icon');

-- Bộ gõ tiếng Trung (ubuntu)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'chinese-input', 'chinese-input', 'Bộ gõ tiếng Trung', 'Gõ chữ Hán bằng phiên âm Pinyin', 'Type Chinese characters with Pinyin',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Gõ phiên âm Pinyin rồi chọn chữ Hán trong danh sách gợi ý' || char(10) || '- Có cả chữ giản thể và phồn thể: Ctrl+Shift+F để chuyển' || char(10) || '- Đổi giữa Pinyin và Lotus: bấm chuột phải vào biểu tượng bộ gõ trên thanh tác vụ, chọn Pinyin hoặc Lotus' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cài xong phải tự thêm Pinyin: đăng xuất rồi đăng nhập lại, mở Cấu hình Fcitx 5, bỏ chọn ô “Only Show Current Language” (cửa sổ này chưa có tiếng Việt), tìm Pinyin rồi thêm vào danh sách bên trái' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở, dùng miễn phí, kể cả trong công ty.',
  '**Strengths**' || char(10) || '' || char(10) || '- Type the Pinyin, then pick the characters from the suggestions' || char(10) || '- Simplified and traditional characters: Ctrl+Shift+F switches between them' || char(10) || '- Switch between Pinyin and Lotus: right-click the input method icon on the taskbar, then pick one' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- After installing, add Pinyin yourself: log out and back in, open Fcitx 5 Configuration, untick “Only Show Current Language”, find Pinyin and add it to the list on the left' || char(10) || '' || char(10) || '**Licence:** Open source, free to use, also in companies.',
  'Fcitx', c.id, 'https://gh.ali360.cloudns.ch/fcitx/fcitx5-chinese-addons', NULL, 'sudo apt install --no-install-recommends fcitx5-chinese-addons fcitx5-pinyin fcitx5-table fcitx5-module-chttrans fcitx5-module-fullwidth fcitx5-module-pinyinhelper', NULL, 'chinese-input',
  'ubuntu', NULL, 'Mã nguồn mở', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'utility'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'chinese-input' OR id = 'chinese-input');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'chinese-input' AND slug = 'chinese-input'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'chinese-input');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'd000ac25ea0018fb1f2a73fd0e9a2196', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/chinese-input/8cfa2432e29ef4c3c59fdd0bfb469f6b.svg', 0 FROM apps WHERE id = 'chinese-input' AND slug = 'chinese-input'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'chinese-input' AND type = 'icon');

-- Klavaro (ubuntu)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'klavaro', 'klavaro', 'Klavaro', 'Luyện gõ bàn phím bằng 10 ngón', 'Touch typing tutor',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Luyện từ hàng phím cơ sở đến gõ nhanh' || char(10) || '- Có bài luyện bằng chữ tiếng Việt' || char(10) || '- Rất nhẹ, chạy tốt trên máy cũ' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở, dùng miễn phí, kể cả trong công ty.',
  '**Strengths**' || char(10) || '' || char(10) || '- From the home row to typing fast' || char(10) || '- Has exercises with Vietnamese text' || char(10) || '- Very light, runs well on old computers' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- English interface' || char(10) || '' || char(10) || '**Licence:** Open source, free to use, also in companies.',
  'Felipe Castro', c.id, 'https://klavaro.sourceforge.io/', NULL, 'sudo apt install klavaro', NULL, 'klavaro',
  'ubuntu', NULL, 'Mã nguồn mở', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'education'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'klavaro' OR id = 'klavaro');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'klavaro' AND slug = 'klavaro'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'klavaro');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'fa083ef56cb448cda9bc266be2cdea27', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/klavaro/ffd2b41e30ab285c0cc2c54f146e9809.png', 0 FROM apps WHERE id = 'klavaro' AND slug = 'klavaro'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'klavaro' AND type = 'icon');

-- KTurtle (ubuntu)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'kturtle', 'kturtle', 'KTurtle', 'Lập trình đầu tiên: ra lệnh cho chú rùa vẽ hình', 'First programming: give orders to a turtle that draws',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Câu lệnh đơn giản kiểu Logo, thấy ngay kết quả' || char(10) || '- Hợp làm quen với câu lệnh, vòng lặp' || char(10) || '- Miễn phí, mã nguồn mở' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Giao diện tiếng Anh' || char(10) || '- Cài thêm vài thư viện của KDE' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở, dùng miễn phí, kể cả trong công ty.',
  '**Strengths**' || char(10) || '' || char(10) || '- Simple Logo-like commands with instant results' || char(10) || '- A gentle start with commands and loops' || char(10) || '- Free and open source' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- English interface' || char(10) || '- Installs some KDE libraries' || char(10) || '' || char(10) || '**Licence:** Open source, free to use, also in companies.',
  'KDE', c.id, 'https://apps.kde.org/kturtle/', NULL, 'sudo apt install kturtle', NULL, 'kturtle',
  'ubuntu', NULL, 'Mã nguồn mở', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'education'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'kturtle' OR id = 'kturtle');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'kturtle' AND slug = 'kturtle'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'kturtle');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '3e0a8854925e0e3c96e82b42892375fa', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/kturtle/a65202ab148c1d5aa34db19eec1740b7.png', 0 FROM apps WHERE id = 'kturtle' AND slug = 'kturtle'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'kturtle' AND type = 'icon');

-- Klickety (ubuntu)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'klickety', 'klickety', 'Klickety', 'Bấm chuột xóa các nhóm ô cùng màu, như trò Clickomania', 'Click away groups of blocks of one colour, like Clickomania',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Thay cho Clickomania trong các bài tập dùng chuột ở tiết Tin học tiểu học' || char(10) || '- Luật chơi đơn giản, mỗi ván chỉ vài phút' || char(10) || '- Miễn phí, mã nguồn mở' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Giao diện tiếng Anh' || char(10) || '- Cài thêm vài thư viện của KDE' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở, dùng miễn phí, kể cả trong công ty.',
  '**Strengths**' || char(10) || '' || char(10) || '- Replaces Clickomania in the mouse exercises of primary school computer lessons' || char(10) || '- Simple rules, a game takes a few minutes' || char(10) || '- Free and open source' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- English interface' || char(10) || '- Installs some KDE libraries' || char(10) || '' || char(10) || '**Licence:** Open source, free to use, also in companies.',
  'KDE', c.id, 'https://apps.kde.org/klickety/', NULL, 'sudo apt install klickety', NULL, 'klickety',
  'ubuntu', NULL, 'Mã nguồn mở', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'game'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'klickety' OR id = 'klickety');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'klickety' AND slug = 'klickety'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'klickety');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'ff8cc570ed912be86dffeab4035209b4', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/klickety/1c32fed33f8d4a5e898a1dcbf1c9eee9.png', 0 FROM apps WHERE id = 'klickety' AND slug = 'klickety'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'klickety' AND type = 'icon');

-- Tux Typing (ubuntu)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'tuxtype', 'tuxtype', 'Tux Typing', 'Trò chơi luyện gõ phím với chim cánh cụt Tux, cho học sinh tiểu học', 'A typing game with Tux the penguin, for primary school pupils',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Gõ đúng chữ để Tux bắt cá rơi: các em vừa chơi vừa nhớ vị trí phím' || char(10) || '- Có bài học chỉ vị trí từng phím' || char(10) || '- Rất nhẹ, chạy tốt trên máy cũ' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Giao diện và từ luyện bằng tiếng Anh' || char(10) || '- Đồ hoạ đơn giản, kiểu cũ' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở, dùng miễn phí, kể cả trong công ty.',
  '**Strengths**' || char(10) || '' || char(10) || '- Type the right letters so Tux catches the falling fish: pupils learn the keys as they play' || char(10) || '- Lessons that show where each key is' || char(10) || '- Very light, runs well on old computers' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- English interface and words' || char(10) || '- Plain, old-style graphics' || char(10) || '' || char(10) || '**Licence:** Open source, free to use, also in companies.',
  'Tux4Kids', c.id, 'https://github.com/tux4kids/tuxtype', NULL, 'sudo apt install tuxtype', NULL, 'tuxtype',
  'ubuntu', NULL, 'Mã nguồn mở', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'education'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'tuxtype' OR id = 'tuxtype');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'tuxtype' AND slug = 'tuxtype'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'tuxtype');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '155ddd1626a5ba82b3a2c8e7e4a05bab', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/tuxtype/a5c82a3480c1f225d4474d60143757c5.svg', 0 FROM apps WHERE id = 'tuxtype' AND slug = 'tuxtype'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'tuxtype' AND type = 'icon');

-- MiniMouse (website)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'minimouse', 'minimouse', 'MiniMouse', 'Trò chơi tập dùng chuột cho trẻ nhỏ, trên trang minimouse.us', 'Mouse practice games for young children, on minimouse.us',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Các trò chơi ngắn tập di chuột, bấm và kéo thả' || char(10) || '- Mở trong cửa sổ riêng, không có quảng cáo của trang' || char(10) || '- Không cần tài khoản' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần mạng Internet' || char(10) || '- Trang tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Trang web miễn phí, theo điều khoản của MiniMouse.',
  '**Strengths**' || char(10) || '' || char(10) || '- Short games to practise moving, clicking and dragging' || char(10) || '- Opens in its own window, without the site''s ads' || char(10) || '- No account needed' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs the Internet' || char(10) || '- The site is in English' || char(10) || '' || char(10) || '**Licence:** A free website, under MiniMouse''s terms.',
  'MiniMouse', c.id, 'https://www.minimouse.us/', NULL, NULL, NULL, 'minimouse',
  'website', NULL, 'Trang web miễn phí', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'education'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'minimouse' OR id = 'minimouse');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '22564e6ef3bcc57f80dbd74d128f7da7', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/minimouse/5295d1c2ed0eb18a78441d8aae6d0e63.svg', 0 FROM apps WHERE id = 'minimouse' AND slug = 'minimouse'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'minimouse' AND type = 'icon');

-- TheColor.com (website)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'thecolor', 'thecolor', 'TheColor.com', 'Tô màu tranh trên mạng: con vật, lễ hội, nhân vật hoạt hình', 'Colour pictures online: animals, holidays, cartoon characters',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Hàng nghìn tranh tô màu, chỉ cần bấm chuột để tô' || char(10) || '- Mở trong cửa sổ riêng, không có quảng cáo của trang' || char(10) || '- In được tranh để tô ở lớp' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần mạng Internet' || char(10) || '- Trang tiếng Anh' || char(10) || '- Không lưu tranh về máy: điều khoản của trang không cho phép' || char(10) || '' || char(10) || '**Giấy phép:** Trang web miễn phí, theo điều khoản của TheColor.com.',
  '**Strengths**' || char(10) || '' || char(10) || '- Thousands of pictures, coloured with mouse clicks' || char(10) || '- Opens in its own window, without the site''s ads' || char(10) || '- Pictures can be printed to colour in class' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs the Internet' || char(10) || '- The site is in English' || char(10) || '- Pictures cannot be saved to the computer: the site''s terms forbid it' || char(10) || '' || char(10) || '**Licence:** A free website, under TheColor.com''s terms.',
  'TheColor.com', c.id, 'https://www.thecolor.com/', NULL, NULL, NULL, 'thecolor',
  'website', NULL, 'Trang web miễn phí', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'education'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'thecolor' OR id = 'thecolor');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'a88a2710ff525539ff865402088a2c12', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/thecolor/a2934fb4cbee0a66f08cd4464c16c990.svg', 0 FROM apps WHERE id = 'thecolor' AND slug = 'thecolor'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'thecolor' AND type = 'icon');

-- Tangram (Polypad) (website)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'polypad-tangram', 'polypad-tangram', 'Tangram (Polypad)', 'Xếp hình tangram trên trang Polypad của Amplify, mở bằng trình duyệt', 'Tangram puzzles on Amplify''s Polypad website, in your web browser',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Ghép bảy mảnh thành con vật, đồ vật theo hình mẫu; xoay, lật mảnh bằng chuột' || char(10) || '- Rèn tư duy hình học và không gian' || char(10) || '- Biểu tượng trong menu Start mở thẳng trang xếp hình, không cần tài khoản' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần mạng Internet' || char(10) || '- Trang tiếng Anh' || char(10) || '- Mở trong trình duyệt như mọi trang web, theo điều khoản của Amplify' || char(10) || '' || char(10) || '**Giấy phép:** Miễn phí cho cá nhân, học tập và dùng phi thương mại, theo điều khoản của Amplify.',
  '**Strengths**' || char(10) || '' || char(10) || '- Put seven pieces together into animals and objects; turn and flip them with the mouse' || char(10) || '- Builds geometry and spatial thinking' || char(10) || '- A Start menu icon opens the tangram page directly, no account needed' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs the Internet' || char(10) || '- The site is in English' || char(10) || '- Opens in the web browser like any website, as Amplify''s terms ask' || char(10) || '' || char(10) || '**Licence:** Free for personal, educational and non-commercial use, under Amplify''s terms.',
  'Amplify', c.id, 'https://polypad.amplify.com/tangram', NULL, NULL, NULL, 'polypad-tangram',
  'website', NULL, 'Miễn phí cho cá nhân và học tập', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'education'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'polypad-tangram' OR id = 'polypad-tangram');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '74a91ed8a4f28166c7dca133d5767fcf', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/polypad-tangram/4a0f597503b4a5c508549103625e7519.svg', 0 FROM apps WHERE id = 'polypad-tangram' AND slug = 'polypad-tangram'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'polypad-tangram' AND type = 'icon');

-- eXeLearning (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'exelearning', 'exelearning', 'eXeLearning', 'Soạn bài giảng điện tử và xuất ra SCORM, như iSpring', 'Make e-lessons and export them as SCORM, like iSpring',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Soạn trang nội dung, câu hỏi trắc nghiệm, bài tập kéo thả, chèn video mà không cần lập trình' || char(10) || '- Xuất gói SCORM để đưa lên Moodle và các hệ thống học trực tuyến, hoặc thành trang web mở trên mọi máy' || char(10) || '- Miễn phí, mã nguồn mở, tự cập nhật cùng hệ thống' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Giao diện tiếng Anh, chưa có tiếng Việt' || char(10) || '- Không chuyển được bài PowerPoint như iSpring' || char(10) || '- Tải khoảng 125 MB' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở, dùng miễn phí, kể cả trong công ty.',
  '**Strengths**' || char(10) || '' || char(10) || '- Content pages, quizzes, drag-and-drop exercises and videos, without programming' || char(10) || '- Exports SCORM packages for Moodle and other learning platforms, or a website that opens anywhere' || char(10) || '- Free and open source, updated with the system' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- English interface, no Vietnamese yet' || char(10) || '- Cannot turn PowerPoint slides into lessons like iSpring' || char(10) || '- About 125 MB to download' || char(10) || '' || char(10) || '**Licence:** Open source, free to use, also in companies.',
  'eXeLearning (INTEF)', c.id, 'https://exelearning.net/', NULL, NULL, NULL, 'exelearning',
  'vendor-deb', NULL, 'Mã nguồn mở', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'education'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'exelearning' OR id = 'exelearning');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'exelearning' AND slug = 'exelearning'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'exelearning');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'f20f81b57116b57eb04ab9acce3883ca', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/exelearning/11f48a409879268f42b3bbd7182ce01c.png', 0 FROM apps WHERE id = 'exelearning' AND slug = 'exelearning'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'exelearning' AND type = 'icon');

-- Veyon 4.11 (bản mới) (caramos-package)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'veyon-4-11', 'veyon-4-11', 'Veyon 4.11 (bản mới)', 'Bản Veyon mới cho Phòng máy, dùng từ CaramOS 1.5.2: xem, khóa, chiếu màn hình máy học sinh', 'The new Veyon for Computer Lab, used since CaramOS 1.5.2: watch, lock and show screens on students'' computers',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Có các sửa lỗi của Veyon 4.11: chiếu màn hình toàn màn hình (Demo) chạy được, hỏi lại trước khi tắt cả phòng' || char(10) || '- Máy giáo viên có nối máy chiếu thì mặc định chiếu màn hình chính' || char(10) || '- Máy đang dùng bản cũ thì cài mục này là chuyển sang bản mới. Mã phòng và máy đã ghép giữ nguyên' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Veyon trên máy đó khởi động lại vài giây khi đổi bản, nên làm lúc không có tiết' || char(10) || '- Máy chưa có Veyon thì được cài đủ bộ, cả Veyon Master. Thiết lập phòng vẫn làm trong Phòng máy' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (GPL), dùng miễn phí, kể cả trong công ty.',
  '**Strengths**' || char(10) || '' || char(10) || '- The fixes of Veyon 4.11: full-screen Demo works, and powering down the whole room asks first' || char(10) || '- On a teacher''s computer with a projector, Demo shows the main screen by default' || char(10) || '- On a computer with the old version, installing this moves it to the new one. The room code and paired computers stay' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Veyon on that computer restarts for a few seconds when the version changes, so do it between lessons' || char(10) || '- A computer without Veyon gets all of it, Veyon Master too. The room is still set up in Computer Lab' || char(10) || '' || char(10) || '**Licence:** Open source (GPL), free to use, also in companies.',
  'Veyon Solutions', c.id, 'https://veyon.io/', NULL, NULL, NULL, 'veyon-4-11',
  'caramos-package', NULL, 'GPL-2.0', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'education'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'veyon-4-11' OR id = 'veyon-4-11');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'veyon-4-11' AND slug = 'veyon-4-11'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'veyon-4-11');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'e18d5d2c13c1a4578e374da1cb8c7aa5', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/veyon-4-11/153f1e15243038c7d3def01928d1ab04.png', 0 FROM apps WHERE id = 'veyon-4-11' AND slug = 'veyon-4-11'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'veyon-4-11' AND type = 'icon');

-- Veyon 4.7 (bản cũ) (ubuntu)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'veyon-4-7', 'veyon-4-7', 'Veyon 4.7 (bản cũ)', 'Bản Veyon của CaramOS 1.4, cho phòng máy nào chạy ổn hơn với bản này', 'The Veyon of CaramOS 1.4, for a computer lab that runs better with it',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Là bản Veyon mà Phòng máy dùng tới CaramOS 1.5.1, lấy từ kho phần mềm của Ubuntu' || char(10) || '- Đổi riêng máy giáo viên hay cả phòng đều được: bản cũ và bản mới vẫn kết nối được với nhau' || char(10) || '- Mã phòng, máy đã ghép và thiết lập của Phòng máy giữ nguyên. Muốn về bản mới thì cài Veyon 4.11' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Không có các sửa lỗi của bản 4.11. Ở một phòng máy, chiếu màn hình toàn màn hình (Demo) từng không chạy với bản này' || char(10) || '- Veyon trên máy đó khởi động lại vài giây khi đổi bản, nên làm lúc không có tiết' || char(10) || '- Máy giữ ở bản 4.7.5, không tự lên bản mới cho tới khi cài Veyon 4.11' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (GPL), dùng miễn phí, kể cả trong công ty.' || char(10) || '' || char(10) || '**Trước khi cài: Đưa Veyon về bản 4.7.5?**' || char(10) || '' || char(10) || 'Chỉ nên dùng khi Phòng máy chạy không ổn với Veyon mới, ví dụ máy học sinh hay rớt khỏi Veyon Master. Máy sẽ dùng Veyon 4.7.5 của Ubuntu, như CaramOS 1.4, và giữ ở bản đó.' || char(10) || '' || char(10) || '- Veyon trên máy sẽ khởi động lại vài giây trong lúc cài, nên làm lúc không có tiết.' || char(10) || '- Mã phòng, máy đã ghép và thiết lập của Phòng máy giữ nguyên.' || char(10) || '- Có thể chỉ đổi máy giáo viên, hoặc cả phòng. Bản cũ và bản mới vẫn kết nối được với nhau.' || char(10) || '- Muốn về lại bản mới thì cài Veyon 4.11 (bản mới) trong App Center.' || char(10) || '' || char(10) || '[Tìm hiểu thêm](https://caramos.vietnamlinuxfamily.net/#release-notes)',
  '**Strengths**' || char(10) || '' || char(10) || '- The Veyon that Computer Lab used up to CaramOS 1.5.1, from Ubuntu''s software archive' || char(10) || '- Change only the teacher''s computer or the whole room: the old and new versions still connect to each other' || char(10) || '- The room code, paired computers and Computer Lab settings stay. Install Veyon 4.11 to go back to the new version' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- None of the fixes of 4.11. In one school''s lab, full-screen Demo did not work with this version' || char(10) || '- Veyon on that computer restarts for a few seconds when the version changes, so do it between lessons' || char(10) || '- The computer stays on 4.7.5 and does not move to newer versions until Veyon 4.11 is installed' || char(10) || '' || char(10) || '**Licence:** Open source (GPL), free to use, also in companies.' || char(10) || '' || char(10) || '**Before you install: Go back to Veyon 4.7.5?**' || char(10) || '' || char(10) || 'Use this only when Computer Lab does not run well with the new Veyon, for example when students'' computers keep dropping out of Veyon Master. This computer then uses Ubuntu''s Veyon 4.7.5, as in CaramOS 1.4, and stays on it.' || char(10) || '' || char(10) || '- Veyon on this computer restarts for a few seconds during the install, so do it between lessons.' || char(10) || '- The room code, paired computers and Computer Lab settings stay.' || char(10) || '- You can change only the teacher''s computer, or the whole room. The old and new versions still connect to each other.' || char(10) || '- To go back to the new version, install Veyon 4.11 (new) in the App Center.' || char(10) || '' || char(10) || '[Learn more](https://caramos.vietnamlinuxfamily.net/en/#release-notes)',
  'Veyon Solutions', c.id, 'https://veyon.io/', NULL, NULL, NULL, 'veyon-4-7',
  'ubuntu', NULL, 'GPL-2.0', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'education'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'veyon-4-7' OR id = 'veyon-4-7');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'veyon-4-7' AND slug = 'veyon-4-7'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'veyon-4-7');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '00c4a8cb8cd3657cce2b0145bfa7490d', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/veyon-4-7/153f1e15243038c7d3def01928d1ab04.png', 0 FROM apps WHERE id = 'veyon-4-7' AND slug = 'veyon-4-7'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'veyon-4-7' AND type = 'icon');

-- CaramOS Doanh nghiệp (caramos-package)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'caramos-business', 'caramos-business', 'CaramOS Doanh nghiệp', 'Quản lý máy nhân viên từ một máy, trong mạng của công ty', 'Manage staff computers from one computer on the office network',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Đặt hình nền, trình duyệt, máy in, Wi-Fi và USB cho cả công ty hoặc từng phòng ban' || char(10) || '- Tự kiểm kê máy và phần mềm; nhân viên bấm Nhờ IT hỗ trợ, IT giúp từ xa khi nhân viên đồng ý' || char(10) || '- Chạy trong mạng LAN, không qua đám mây; không chụp màn hình, không ghi phím' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần một máy CaramOS làm máy quản lý, bật trong giờ làm việc' || char(10) || '- Chỉ quản lý máy chạy CaramOS, cùng mạng nội bộ của công ty' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở. Đang dùng thử miễn phí; sau này có thể thu phí cho doanh nghiệp, sẽ báo trước.',
  '**Strengths**' || char(10) || '' || char(10) || '- Sets the wallpaper, browsers, printers, Wi-Fi and USB rules for the whole company or each department' || char(10) || '- Takes stock of computers and software; staff ask IT for help, and IT helps remotely once they accept' || char(10) || '- Runs on the company''s own network, with no cloud; no screenshots, no keylogging' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs one CaramOS computer as the admin computer, on during office hours' || char(10) || '- Manages only computers running CaramOS on the company''s network' || char(10) || '' || char(10) || '**Licence:** Open source. Free during the trial; it may become paid for companies later, with notice.',
  'Việt Nam Linux Family', c.id, 'https://caramos.vietnamlinuxfamily.net', NULL, NULL, NULL, 'caramos-business',
  'caramos-package', NULL, 'Mã nguồn mở', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'system'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'caramos-business' OR id = 'caramos-business');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'caramos-business' AND slug = 'caramos-business'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'caramos-business');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '3ef8c4ba559d34773ec62f44b7ed422f', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/caramos-business/52b5ecadefc35ad174a960905af3d3ef.svg', 0 FROM apps WHERE id = 'caramos-business' AND slug = 'caramos-business'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'caramos-business' AND type = 'icon');

-- Ký số CaramOS (caramos-package)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'caramos-ky-so', 'caramos-ky-so', 'Ký số CaramOS', 'Ký file PDF bằng USB token và kiểm tra chữ ký số trong file PDF', 'Sign PDF files with a USB token and check the digital signatures in PDF files',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Kiểm tra chữ ký PDF: ai ký, còn nguyên vẹn không, có dấu thời gian không, có dẫn về chứng thư gốc của Việt Nam không' || char(10) || '- Ký PDF bằng USB token, có dấu thời gian, giữ nguyên chữ ký của người ký trước; file gốc không bị ghi đè' || char(10) || '- Gõ sai mã PIN là dừng ngay, không tự thử lại (lần sai đó token vẫn tính)' || char(10) || '- Cài kèm phần mềm đọc token (pcscd, OpenSC có thêm bản vá lấy từ dự án OpenSC để đọc token Feitian ePass2003, loại phần lớn nhà cung cấp ở Việt Nam phát)' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Không ký được trên cổng thuế, BHXH, hải quan hay hóa đơn: các cổng đó cần chương trình ký riêng' || char(10) || '- Token Longmai, Bit4id (của Ban Cơ yếu) và SafeNet vẫn cần driver của hãng' || char(10) || '- Mới thử với token giả lập (kể cả token ePass2003 giả lập qua cổng USB ảo), chưa thử với USB token thật nào. Với token ePass2003 kiểu của Feitian, chưa đọc được số lần thử mã PIN còn lại' || char(10) || '- Kết quả kiểm tra chỉ để tham khảo, không thay cho xác thực chính thức và không có giá trị pháp lý' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (GPL-3.0 trở lên), dùng miễn phí, kể cả trong công ty.',
  '**Strengths**' || char(10) || '' || char(10) || '- Check PDF signatures: who signed, whether the file is intact, whether it has a timestamp, whether the certificate leads to a Vietnamese root' || char(10) || '- Sign PDF files with a USB token, with a timestamp, keeping earlier signatures intact; the original is never overwritten' || char(10) || '- A wrong PIN stops at once, with no second try (the token still counts that wrong try)' || char(10) || '- Installs the token software too (pcscd, and an OpenSC with patches from the OpenSC project that read the Feitian ePass2003 tokens most Vietnamese providers issue)' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- It cannot sign on the tax, social insurance, customs or e-invoice portals: they need their own signing programs' || char(10) || '- Longmai, Bit4id (from the Government Cipher Committee) and SafeNet tokens still need the maker''s driver' || char(10) || '- Tried only with emulated tokens so far (an emulated ePass2003 on a virtual USB port too), not with a real USB token. With ePass2003 tokens in Feitian’s layout, it cannot read how many PIN tries are left yet' || char(10) || '- The check is for reference only: it does not replace an official validation and has no legal value' || char(10) || '' || char(10) || '**Licence:** Open source (GPL-3.0 or later), free to use, also in companies.',
  'Việt Nam Linux Family', c.id, 'https://caramos.vietnamlinuxfamily.net/chu-ky-so/#ky-so-caramos', NULL, NULL, NULL, 'caramos-ky-so',
  'caramos-package', NULL, 'GPL-3.0+', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'office'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'caramos-ky-so' OR id = 'caramos-ky-so');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'caramos-ky-so' AND slug = 'caramos-ky-so'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'caramos-ky-so');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '233544d548a604d986b9d1c495fbb24a', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/caramos-ky-so/65b7bf5a8244f68251d81c6d8befe399.svg', 0 FROM apps WHERE id = 'caramos-ky-so' AND slug = 'caramos-ky-so'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'caramos-ky-so' AND type = 'icon');

-- VGCA_XeOnline (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'vgca-xeonline', 'vgca-xeonline', 'VGCA_XeOnline', 'Ký file PDF bằng USB token, một dự án cá nhân trên GitHub', 'Signs PDF files with a USB token; a personal project on GitHub',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Ký file PDF bằng token cắm vào máy, có hình con dấu trên trang' || char(10) || '- Ký được nhiều file một lần' || char(10) || '- Mã nguồn công khai trên GitHub' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Không phải phần mềm của Ban Cơ yếu Chính phủ, dù tên có chữ VGCA. Trong menu, nó có tên VGCA Token Signing Tool' || char(10) || '- Chưa ký được trên các cổng hay trong hệ thống quản lý văn bản. Chữ ký không có dấu thời gian' || char(10) || '- Ký vào file đã có chữ ký thì chữ ký cũ bị hỏng. Ký nhiều file một lần mà gõ sai PIN thì token có thể bị khóa' || char(10) || '- Cần driver của hãng token (Bit4id, SafeNet). Dự án không được cập nhật từ tháng 7/2026' || char(10) || '' || char(10) || '**Giấy phép:** README ghi giấy phép MIT nhưng kho mã không có file giấy phép. Bản cài có kèm thư viện PyMuPDF (AGPL).' || char(10) || '' || char(10) || '**Trước khi cài: Cài VGCA\_XeOnline?**' || char(10) || '' || char(10) || 'Đây là dự án cá nhân trên GitHub, không phải phần mềm của Ban Cơ yếu Chính phủ hay của CaramOS. Bọn mình chưa thử nó với token thật. Các điểm dưới đây là phân tích chủ quan của Vietnam Linux Family, có thể đã cũ.' || char(10) || '' || char(10) || '- Dùng để ký file PDF bằng token cắm vào máy. Chưa ký được trên các cổng hay trong hệ thống quản lý văn bản.' || char(10) || '- Bạn cần tự cài driver của hãng token trước, ví dụ Bit4id hay SafeNet.' || char(10) || '- Chữ ký không có dấu thời gian. Nếu ký vào file đã có chữ ký, chữ ký cũ bị hỏng.' || char(10) || '- Nếu ký nhiều file một lần mà gõ sai PIN, token có thể bị khóa.' || char(10) || '- Dự án không được cập nhật từ tháng 7/2026.' || char(10) || '' || char(10) || '[Tìm hiểu thêm](https://caramos.vietnamlinuxfamily.net/chu-ky-so/#vgca-xeonline)',
  '**Strengths**' || char(10) || '' || char(10) || '- Signs PDF files with a token plugged into this computer, with a seal image on the page' || char(10) || '- Signs several files at once' || char(10) || '- Its source code is public on GitHub' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Not software from the Government Cipher Committee (Ban Cơ yếu Chính phủ), though its name says VGCA. In the menu it is called VGCA Token Signing Tool' || char(10) || '- It cannot sign on portals or in document management systems yet. Signatures have no timestamp' || char(10) || '- Signing a file that already has a signature breaks the earlier one. Signing several files at once with a wrong PIN may lock the token' || char(10) || '- Needs the token maker''s driver (Bit4id, SafeNet). The project has not been updated since July 2026' || char(10) || '' || char(10) || '**Licence:** The README says MIT, but the repository has no licence file. It comes with the PyMuPDF library (AGPL).' || char(10) || '' || char(10) || '**Before you install: Install VGCA\_XeOnline?**' || char(10) || '' || char(10) || 'This is a personal project on GitHub, not software from the Government Cipher Committee (Ban Cơ yếu Chính phủ) or from CaramOS. We have not tried it with a real token. The points below are Vietnam Linux Family''s own analysis and may be out of date.' || char(10) || '' || char(10) || '- It signs PDF files with a token plugged into this computer. It cannot sign on portals or in document management systems yet.' || char(10) || '- You need to install the token maker''s driver first, for example Bit4id or SafeNet.' || char(10) || '- Signatures have no timestamp. If you sign a file that already has a signature, the earlier signature breaks.' || char(10) || '- If you sign several files at once and type a wrong PIN, the token may get locked.' || char(10) || '- The project has not been updated since July 2026.' || char(10) || '' || char(10) || '[Learn more](https://caramos.vietnamlinuxfamily.net/en/digital-signatures/#vgca-xeonline)',
  'Trần Mạnh Hùng (TranManhHungDNO)', c.id, 'https://github.com/TranManhHungDNO/VGCA_XeOnline', NULL, NULL, NULL, 'vgca-xeonline',
  'vendor-deb', NULL, 'Chưa rõ (README ghi MIT)', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'office'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'vgca-xeonline' OR id = 'vgca-xeonline');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'vgca-xeonline' AND slug = 'vgca-xeonline'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'vgca-xeonline');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'f28ce2ebb02b607eed676738479fbb57', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/vgca-xeonline/573ed0fd1d5fd6339cd61b821c1a106b.svg', 0 FROM apps WHERE id = 'vgca-xeonline' AND slug = 'vgca-xeonline'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'vgca-xeonline' AND type = 'icon');

-- Ký số đa năng (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'ky-so-da-nang', 'ky-so-da-nang', 'Ký số đa năng', 'Phần mềm của Công ty FlyGo để ký trên cổng thuế, hóa đơn, BHXH và hải quan bằng USB token', 'FlyGo''s software for signing on the tax, e-invoice, social insurance and customs portals with a USB token',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Theo FlyGo: thay chương trình ký chỉ có trên Windows của cổng thuế, hóa đơn điện tử, kê khai BHXH (EFY, VNPT), nộp thuế hải quan 24/7, MISA meInvoice và M-Invoice' || char(10) || '- Nói chuyện thẳng với token qua pcscd, không cần driver của hãng token' || char(10) || '- Có bản cho Linux, Windows và macOS' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Chỉ nhận USB token ePass2003 của MISA-CA, FPT-CA và VNPT-CA' || char(10) || '- Bản beta theo trang của FlyGo, mã nguồn đóng; bọn mình chưa thấy điều khoản sử dụng. Bọn mình chưa thử với token và tài khoản thật' || char(10) || '- Tiện ích cho Chrome phải tự cài theo hướng dẫn của FlyGo. Khi ký trên một số cổng, nó thêm một chứng thư gốc vào máy' || char(10) || '- Có phần gửi số liệu sử dụng về máy chủ của FlyGo, và tự cập nhật' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn đóng. Bọn mình chưa thấy FlyGo công bố giấy phép, điều khoản sử dụng hay bảng giá.' || char(10) || '' || char(10) || '**Trước khi cài: Cài Ký số đa năng?**' || char(10) || '' || char(10) || 'Đây là phần mềm của Công ty TNHH Công nghệ FlyGo, không phải của CaramOS. Bọn mình chưa thử nó với token thật. Các điểm dưới đây là phân tích chủ quan của Vietnam Linux Family, có thể đã cũ.' || char(10) || '' || char(10) || '- Chỉ dùng được với USB token ePass2003 của MISA-CA, FPT-CA và VNPT-CA.' || char(10) || '- Khi ký trên một số cổng, nó thêm một chứng thư gốc vào máy. Nếu bạn gỡ bằng App Center, chứng thư này được gỡ theo.' || char(10) || '- Nó có phần gửi số liệu sử dụng về máy chủ của FlyGo, và nó tự cập nhật.' || char(10) || '- Nếu bạn cho người khác ký bằng token của mình, mọi chữ ký đều được tính là của bạn.' || char(10) || '' || char(10) || '[Tìm hiểu thêm](https://caramos.vietnamlinuxfamily.net/chu-ky-so/#ky-so-da-nang)',
  '**Strengths**' || char(10) || '' || char(10) || '- According to FlyGo: it replaces the Windows-only signing programs of the tax portals, e-invoices, social insurance filing (EFY, VNPT), customs payments (24/7), MISA meInvoice and M-Invoice' || char(10) || '- Talks to the token directly through pcscd, without the token maker''s driver' || char(10) || '- Has versions for Linux, Windows and macOS' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Takes only ePass2003 USB tokens from MISA-CA, FPT-CA and VNPT-CA' || char(10) || '- A beta, FlyGo''s page says, closed source; we found no terms of use. We have not tried it with a real token and real accounts' || char(10) || '- Its Chrome extension has to be added by hand, following FlyGo''s guide. When you sign on some portals, it adds a root certificate to this computer' || char(10) || '- It includes a component that sends usage data to FlyGo''s server, and it updates itself' || char(10) || '' || char(10) || '**Licence:** Closed source. We found no licence, terms of use or prices published by FlyGo.' || char(10) || '' || char(10) || '**Before you install: Install Ký số đa năng?**' || char(10) || '' || char(10) || 'This is software from FlyGo Technology Co., Ltd., not from CaramOS. We have not tried it with a real token. The points below are Vietnam Linux Family''s own analysis and may be out of date.' || char(10) || '' || char(10) || '- It works only with ePass2003 USB tokens from MISA-CA, FPT-CA and VNPT-CA.' || char(10) || '- When you sign on some portals, it adds a root certificate to this computer. If you remove it with the App Center, that certificate is removed too.' || char(10) || '- It includes a component that sends usage data to FlyGo''s server, and it updates itself.' || char(10) || '- If you let other people sign with your token, every signature counts as yours.' || char(10) || '' || char(10) || '[Learn more](https://caramos.vietnamlinuxfamily.net/en/digital-signatures/#ky-so-da-nang)',
  'FlyGo', c.id, 'https://signer.flygo.vn/', NULL, NULL, NULL, 'ky-so-da-nang',
  'vendor-deb', NULL, 'Chưa rõ giấy phép', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'office'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'ky-so-da-nang' OR id = 'ky-so-da-nang');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'ky-so-da-nang' AND slug = 'ky-so-da-nang'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'ky-so-da-nang');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'b89fdc94d7b94adf5c39e045466f5f9d', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/ky-so-da-nang/a9d202e1f45dc30572db4f20db4c6007.svg', 0 FROM apps WHERE id = 'ky-so-da-nang' AND slug = 'ky-so-da-nang'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'ky-so-da-nang' AND type = 'icon');

-- LM Studio (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'lm-studio', 'lm-studio', 'LM Studio', 'Tải mô hình AI về và trò chuyện với nó ngay trên máy, không cần mạng', 'Download AI models and chat with them on this computer, offline',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Chọn mô hình mở như Llama, Qwen, Gemma ngay trong app, tải về rồi trò chuyện không cần mạng' || char(10) || '- Cuộc trò chuyện nằm trên máy bạn, không gửi đi đâu' || char(10) || '- Bản .deb của hãng; App Center báo khi có bản mới, app cũng tự cập nhật được' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần máy mạnh: nên có từ 16 GB RAM, máy yếu chạy rất chậm' || char(10) || '- Mỗi mô hình nặng vài GB' || char(10) || '- Mã nguồn đóng, giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Miễn phí, mã nguồn đóng. Điều khoản của LM Studio cho dùng cá nhân và dùng nội bộ trong công ty, không cho phân phối lại.',
  '**Strengths**' || char(10) || '' || char(10) || '- Pick open models such as Llama, Qwen or Gemma in the app, download them and chat offline' || char(10) || '- Your chats stay on your computer' || char(10) || '- The developer''s own .deb; the App Center tells you about new versions, and the app can update itself' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs a strong computer: 16 GB of RAM or more; slow on weaker ones' || char(10) || '- Each model takes a few GB' || char(10) || '- Closed source, English interface' || char(10) || '' || char(10) || '**Licence:** Free of charge, closed source. LM Studio''s terms allow personal use and internal use in a company, not redistribution.',
  'Element Labs (LM Studio)', c.id, 'https://lmstudio.ai/', NULL, NULL, NULL, 'lm-studio',
  'vendor-deb', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'utility'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'lm-studio' OR id = 'lm-studio');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'lm-studio' AND slug = 'lm-studio'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'lm-studio');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '94ad1c77b7ee2936e9aad8844bf89b71', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/lm-studio/0526d45be0b35ab4b52dbe8e9564ea92.png', 0 FROM apps WHERE id = 'lm-studio' AND slug = 'lm-studio'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'lm-studio' AND type = 'icon');

-- AnythingLLM (vendor-appimage)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'anythingllm', 'anythingllm', 'AnythingLLM', 'Hỏi đáp với tài liệu của bạn bằng AI chạy trên máy hoặc dịch vụ AI trên mạng', 'Ask questions about your documents, with AI on this computer or an online AI service',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Đưa PDF, Word, trang web vào rồi hỏi về nội dung của chúng' || char(10) || '- Dùng AI chạy trên máy (không cần mạng) hoặc API key của OpenAI, Anthropic và nhiều hãng khác' || char(10) || '- Mã nguồn mở, miễn phí; App Center báo khi có bản mới' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Chạy AI trên máy cần máy mạnh: hãng gợi ý 16 GB RAM và CPU 8 nhân' || char(10) || '- Lần đầu chạy AI trên máy, app còn tải thêm phần chạy mô hình và mô hình, nặng vài GB' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (MIT), dùng miễn phí, kể cả trong công ty.',
  '**Strengths**' || char(10) || '' || char(10) || '- Add PDFs, Word files or web pages, then ask about what they say' || char(10) || '- Uses AI on this computer (offline) or an API key from OpenAI, Anthropic and many others' || char(10) || '- Free and open source; the App Center tells you about new versions' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- AI on this computer needs a strong one: the developer suggests 16 GB of RAM and an 8-core CPU' || char(10) || '- The first time you use AI on this computer, the app also downloads the model runner and a model, a few GB' || char(10) || '' || char(10) || '**Licence:** Open source (MIT), free to use, also in companies.',
  'Mintplex Labs', c.id, 'https://anythingllm.com/', NULL, NULL, NULL, 'anythingllm',
  'vendor-appimage', NULL, 'MIT', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'utility'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'anythingllm' OR id = 'anythingllm');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'appimage' FROM apps WHERE id = 'anythingllm' AND slug = 'anythingllm'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'anythingllm');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'cebff5f5be4836afea2ab2a52678c450', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/anythingllm/19cf8443346d4ae256faebec380f206e.png', 0 FROM apps WHERE id = 'anythingllm' AND slug = 'anythingllm'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'anythingllm' AND type = 'icon');

-- Chatbox (vendor-appimage)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'chatbox', 'chatbox', 'Chatbox', 'Trò chuyện với ChatGPT, Claude, Gemini và mô hình trên máy bằng khóa API của bạn', 'Chat with ChatGPT, Claude, Gemini and local models using your own API keys',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Một cửa sổ cho nhiều dịch vụ AI và mô hình chạy trên máy qua Ollama' || char(10) || '- Lịch sử trò chuyện nằm trên máy' || char(10) || '- App Center cập nhật' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Bản tải từ trang Chatbox là bản chính, mã nguồn đóng; bản cộng đồng mã nguồn mở trên GitHub không có bản dựng sẵn cho Linux' || char(10) || '- Các dịch vụ AI tính tiền theo khóa API của bạn; dịch vụ Chatbox AI có sẵn trong app phải trả phí' || char(10) || '- Giao diện chưa có tiếng Việt; cài xong chiếm khoảng 200 MB' || char(10) || '' || char(10) || '**Giấy phép:** App miễn phí, mã nguồn đóng, theo điều khoản của Chatbox; dịch vụ Chatbox AI trong app trả phí. Bản cộng đồng trên GitHub là mã nguồn mở (GPL-3.0).',
  '**Strengths**' || char(10) || '' || char(10) || '- One window for many AI services and local models through Ollama' || char(10) || '- Chat history stays on this computer' || char(10) || '- Updated by the App Center' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- The download from Chatbox''s site is the main build, closed source; the open-source community edition on GitHub has no ready-made Linux build' || char(10) || '- AI services charge you through your API keys; the built-in Chatbox AI service is paid' || char(10) || '- No Vietnamese interface yet; takes about 200 MB once installed' || char(10) || '' || char(10) || '**Licence:** The app is free, closed source, under Chatbox''s terms; the Chatbox AI service in it is paid. The community edition on GitHub is open source (GPL-3.0).',
  'Chatbox AI', c.id, 'https://chatboxai.app/', NULL, NULL, NULL, 'chatbox',
  'vendor-appimage', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'utility'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'chatbox' OR id = 'chatbox');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'appimage' FROM apps WHERE id = 'chatbox' AND slug = 'chatbox'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'chatbox');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'e7d728b089fcc72b5f617da270a2821a', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/chatbox/16620a33e95ed25c05396d7503640616.png', 0 FROM apps WHERE id = 'chatbox' AND slug = 'chatbox'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'chatbox' AND type = 'icon');

-- Open WebUI (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'open-webui', 'open-webui', 'Open WebUI', 'Chạy Open WebUI ngay trên máy bạn, giao diện trò chuyện AI giống ChatGPT', 'Install and run Open WebUI on this computer, a ChatGPT-like AI chat interface',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Bấm Get Started là app tự cài Open WebUI trên máy và mở nó; Open WebUI có giao diện tiếng Việt' || char(10) || '- Dùng với mô hình trên máy qua Ollama hoặc dịch vụ AI bằng khóa API; có kho tài liệu để hỏi đáp' || char(10) || '- Mã nguồn mở, miễn phí; App Center cập nhật app, app tự cập nhật Open WebUI' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Bấm Get Started là app tải Open WebUI về thư mục nhà, khoảng 7,5 GB, mất 5 đến 10 phút' || char(10) || '- Open WebUI chạy nền chiếm khoảng 1,2 GB RAM: máy 4 GB chạy được, máy thử 2 GB thì không mở nổi' || char(10) || '- Muốn chạy AI trên máy thì bật llama.cpp lúc cài (còn thử nghiệm) hoặc cài Ollama, rồi tải mô hình; máy yếu chạy rất chậm' || char(10) || '- Muốn vào máy chủ Open WebUI có sẵn thì dùng trình duyệt, app này chỉ chạy bản trên máy' || char(10) || '' || char(10) || '**Giấy phép:** App mã nguồn mở (AGPL-3.0), miễn phí. Open WebUI mà app cài theo giấy phép Open WebUI: dùng miễn phí, nhưng muốn bỏ tên và logo Open WebUI khi cho hơn 50 người dùng thì cần giấy phép doanh nghiệp.',
  '**Strengths**' || char(10) || '' || char(10) || '- Click Get Started and the app installs Open WebUI on this computer and opens it; Open WebUI has a Vietnamese interface' || char(10) || '- Works with local models through Ollama or AI services with API keys; has a document library to ask questions about' || char(10) || '- Open source, free; the App Center updates the app, the app updates Open WebUI' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Get Started downloads Open WebUI into your home folder: about 7.5 GB, 5 to 10 minutes' || char(10) || '- Open WebUI takes about 1.2 GB of memory while it runs: fine with 4 GB, our 2 GB test machine could not start it' || char(10) || '- Running AI on this computer needs llama.cpp (an experimental option at setup) or Ollama, and a model; very slow on a weak computer' || char(10) || '- To use an existing Open WebUI server, use the web browser: this app runs only its own local copy' || char(10) || '' || char(10) || '**Licence:** The app is open source (AGPL-3.0), free. The Open WebUI it installs is under the Open WebUI License: free to use, but removing the Open WebUI name and logo for more than 50 users needs an enterprise licence.',
  'Open WebUI', c.id, 'https://openwebui.com/', NULL, NULL, NULL, 'open-webui',
  'vendor-deb', NULL, 'AGPL-3.0', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'utility'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'open-webui' OR id = 'open-webui');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'open-webui' AND slug = 'open-webui'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'open-webui');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '39d5c7da048a82169de7afc314babdd4', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/open-webui/6995a14afbfa36973030bce9df587bce.png', 0 FROM apps WHERE id = 'open-webui' AND slug = 'open-webui'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'open-webui' AND type = 'icon');

-- Msty Studio (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'msty-studio', 'msty-studio', 'Msty Studio', 'Trò chuyện với mô hình AI trên máy và trên mạng trong một app', 'Chat with local and online AI models in one app',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Chạy mô hình trên máy (Ollama, llama.cpp đi kèm) hoặc dùng dịch vụ AI bằng khóa API' || char(10) || '- Kho tài liệu để hỏi đáp, so sánh câu trả lời của nhiều mô hình' || char(10) || '- App Center cập nhật' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Bản Free chỉ có các tính năng chính cho làm việc cá nhân; Aurum 149 USD một năm hoặc 349 USD trọn đời' || char(10) || '- Mã nguồn đóng; cài xong chiếm khoảng 1,1 GB, chưa kể mô hình' || char(10) || '' || char(10) || '**Giấy phép:** Bản Free miễn phí; các gói Aurum và Teams trả phí. Mã nguồn đóng.',
  '**Strengths**' || char(10) || '' || char(10) || '- Runs models on this computer (Ollama, llama.cpp included) or uses AI services with API keys' || char(10) || '- Document libraries to ask questions about, compare answers from several models' || char(10) || '- Updated by the App Center' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- The Free plan has only the core features for individual work; Aurum is 149 USD a year or 349 USD for life' || char(10) || '- Closed source; takes about 1.1 GB once installed, not counting models' || char(10) || '' || char(10) || '**Licence:** The Free plan costs nothing; the Aurum and Teams plans are paid. Closed source.',
  'Msty', c.id, 'https://msty.ai/', NULL, NULL, NULL, 'msty-studio',
  'vendor-deb', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'utility'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'msty-studio' OR id = 'msty-studio');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'msty-studio' AND slug = 'msty-studio'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'msty-studio');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '128eebae69d07170be046369cc328373', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/msty-studio/c4d015271badcc58fe9e1aa4af5e4a00.png', 0 FROM apps WHERE id = 'msty-studio' AND slug = 'msty-studio'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'msty-studio' AND type = 'icon');

-- Stability Matrix (vendor-archive)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'stability-matrix', 'stability-matrix', 'Stability Matrix', 'Cài và chạy ComfyUI, Forge và các công cụ tạo ảnh AI khác trên máy', 'Install and run ComfyUI, Forge and other AI image tools on your computer',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Cài ComfyUI, Forge, Fooocus, InvokeAI, SwarmUI và nhiều công cụ khác bằng vài cú bấm, không phải tự cài Python hay Git' || char(10) || '- Một kho mô hình dùng chung cho mọi công cụ; tìm và tải mô hình từ CivitAI, Hugging Face ngay trong app' || char(10) || '- Miễn phí; App Center báo khi có bản mới' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần card đồ họa rời, tốt nhất là NVIDIA, từ 12 GB bộ nhớ đồ họa cho các mô hình hiện nay, và 16 GB RAM; máy không có card rời thì tạo ảnh rất chậm' || char(10) || '- Mỗi công cụ tải về vài GB, mỗi mô hình vài GB tới hàng chục GB; kho mô hình dễ lên hàng trăm GB' || char(10) || '- Lần đầu mở phải bỏ chọn Portable Mode; mỗi lần mở, app tự thêm một mục nữa vào menu (xem hộp hỏi lúc cài)' || char(10) || '- Stability Matrix tự báo có bản mới nhưng không tự cài được; cập nhật ở mục Cập nhật của App Center' || char(10) || '- Lần đầu mở, app hỏi có gửi dữ liệu sử dụng ẩn danh cho Lykos AI không (sau đổi được trong Settings); giao diện chưa có tiếng Việt' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (AGPL-3.0), nhưng bản dựng sẵn của Lykos AI dùng theo thỏa thuận người dùng (EULA) riêng của Lykos. Miễn phí; một vài tính năng trên mạng như Prompt Amplifier cần tài khoản, có gói thành viên trả phí. Mỗi công cụ và mô hình tải về có giấy phép riêng.' || char(10) || '' || char(10) || '**Trước khi cài: Cài Stability Matrix?**' || char(10) || '' || char(10) || 'Stability Matrix tải các công cụ tạo ảnh AI và mô hình về máy, nên cần card đồ họa mạnh và nhiều chỗ trống trên ổ đĩa. App làm ra để chạy từ thư mục của người dùng; App Center cài nó cho cả máy, nên có vài điểm khác:' || char(10) || '' || char(10) || '- Lần đầu mở, ở bước chọn thư mục dữ liệu (Data Directory), bỏ dấu chọn Portable Mode rồi bấm Continue. Dữ liệu sẽ nằm trong ~/StabilityMatrix. Để nguyên dấu chọn thì app báo lỗi không ghi được vào /opt/caramos-apps.' || char(10) || '- Mỗi lần mở, app tự thêm một mục Stability Matrix của nó vào menu, nên menu có hai mục giống nhau; mở mục nào cũng được. Gỡ app xong, muốn mục đó biến mất thì xóa tệp ~/.local/share/applications/stabilitymatrix-app.desktop.' || char(10) || '- App tự báo có bản mới nhưng không tự cài được; cập nhật ở mục Cập nhật của App Center.' || char(10) || '' || char(10) || '[Tìm hiểu thêm](https://github.com/LykosAI/StabilityMatrix/blob/main/docs/getting-started/data-directory.md)',
  '**Strengths**' || char(10) || '' || char(10) || '- Installs ComfyUI, Forge, Fooocus, InvokeAI, SwarmUI and many other tools in a few clicks, without setting up Python or Git yourself' || char(10) || '- One model library shared by every tool; find and download models from CivitAI and Hugging Face inside the app' || char(10) || '- Free; the App Center tells you about new versions' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs a dedicated graphics card, ideally NVIDIA, with 12 GB of video memory for current models, and 16 GB of RAM; without one, making images is very slow' || char(10) || '- Each tool downloads several GB and each model several GB to tens of GB; a model library easily reaches hundreds of GB' || char(10) || '- On first start you must untick Portable Mode; every time it starts, the app adds a second entry to the menu (see the question when you install)' || char(10) || '- Stability Matrix finds new versions but cannot install them itself; update it in the App Center''s Updates' || char(10) || '- On first start it asks whether to send anonymous usage data to Lykos AI (you can change it later in Settings); no Vietnamese interface yet' || char(10) || '' || char(10) || '**Licence:** The source is open (AGPL-3.0), but Lykos AI''s ready-made builds come under Lykos''s own End User License Agreement. Free; a few online features such as Prompt Amplifier need an account, with paid memberships. Each tool and model you download has its own licence.' || char(10) || '' || char(10) || '**Before you install: Install Stability Matrix?**' || char(10) || '' || char(10) || 'Stability Matrix downloads AI image tools and models to this computer, so it needs a strong graphics card and plenty of free disk space. The app is made to run from a user''s own folder; the App Center installs it for the whole computer, so a few things differ:' || char(10) || '' || char(10) || '- On first start, at the data folder step (Data Directory), untick Portable Mode and click Continue. Your data then goes to ~/StabilityMatrix. With the box left ticked, the app says it cannot write to /opt/caramos-apps.' || char(10) || '- Every time it starts, the app adds its own Stability Matrix entry to the menu, so the menu shows two of them; either one opens it. After you remove the app, delete ~/.local/share/applications/stabilitymatrix-app.desktop to make that entry go too.' || char(10) || '- The app finds new versions but cannot install them itself; update it in the App Center''s Updates.' || char(10) || '' || char(10) || '[Learn more](https://github.com/LykosAI/StabilityMatrix/blob/main/docs/getting-started/data-directory.md)',
  'Lykos AI', c.id, 'https://lykos.ai/', NULL, NULL, NULL, 'stability-matrix',
  'vendor-archive', NULL, 'Miễn phí, theo EULA của Lykos AI', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'graphics'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'stability-matrix' OR id = 'stability-matrix');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '5cbe7aa648931b2a3af4dd48569dc90e', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/stability-matrix/a58340c3683d3b2552c9d3605319559f.png', 0 FROM apps WHERE id = 'stability-matrix' AND slug = 'stability-matrix'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'stability-matrix' AND type = 'icon');

-- Claude Code (vendor-apt)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'claude-code', 'claude-code', 'Claude Code', 'Trợ lý lập trình AI của Anthropic, chạy trong cửa sổ dòng lệnh', 'Anthropic''s AI coding assistant, in a terminal window',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Đọc, sửa mã và chạy lệnh trong thư mục dự án khi bạn nhờ' || char(10) || '- Bản chính hãng từ kho phần mềm của Anthropic, cập nhật cùng hệ thống' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Phải có gói Claude trả phí (Pro, Max, Team, Enterprise) hoặc API key; gói miễn phí không dùng được' || char(10) || '- Mở từ menu thì nó làm việc trong thư mục nhà; với một dự án, mở Terminal ở thư mục dự án rồi gõ claude' || char(10) || '- Mã nguồn đóng, giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Phần mềm của Anthropic, mã nguồn đóng. Cài miễn phí nhưng phải có gói Claude trả phí hoặc API key mới dùng được.',
  '**Strengths**' || char(10) || '' || char(10) || '- Reads and edits code and runs commands in your project folder when you ask' || char(10) || '- The official build from Anthropic''s software archive, updated with the system' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs a paid Claude plan (Pro, Max, Team, Enterprise) or an API key; the free plan does not work' || char(10) || '- Opened from the menu it works in your home folder; for a project, open a terminal in the project folder and type claude' || char(10) || '- Closed source, English interface' || char(10) || '' || char(10) || '**Licence:** Anthropic''s software, closed source. Free to install, but it only works with a paid Claude plan or an API key.',
  'Anthropic', c.id, 'https://code.claude.com/docs/en/overview', NULL, NULL, NULL, 'claude-code',
  'vendor-apt', NULL, 'Mã nguồn đóng, cần gói Claude trả phí', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'claude-code' OR id = 'claude-code');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'claude-code' AND slug = 'claude-code'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'claude-code');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'e12288a6af96d6512160d65781ef1496', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/claude-code/d61304e1909156ca557a2019c37b7a7a.png', 0 FROM apps WHERE id = 'claude-code' AND slug = 'claude-code'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'claude-code' AND type = 'icon');

-- Codex CLI (cli)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'codex', 'codex', 'Codex CLI', 'Trợ lý lập trình AI của OpenAI, chạy trong cửa sổ dòng lệnh', 'OpenAI''s AI coding assistant, in a terminal window',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Đọc, sửa mã và chạy lệnh trong thư mục dự án khi bạn nhờ' || char(10) || '- Mã nguồn mở, tải thẳng từ trang GitHub của OpenAI; App Center báo khi có bản mới' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Phải có gói ChatGPT Plus trở lên hoặc API key của OpenAI; gói Free và Go không dùng được' || char(10) || '- Mở từ menu thì nó làm việc trong thư mục nhà; với một dự án, mở Terminal ở thư mục dự án rồi gõ codex' || char(10) || '- Giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (Apache-2.0). Muốn dùng phải có gói ChatGPT Plus trở lên hoặc API key của OpenAI.',
  '**Strengths**' || char(10) || '' || char(10) || '- Reads and edits code and runs commands in your project folder when you ask' || char(10) || '- Open source, downloaded from OpenAI''s GitHub page; the App Center tells you about new versions' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs ChatGPT Plus or higher, or an OpenAI API key; the Free and Go plans do not work' || char(10) || '- Opened from the menu it works in your home folder; for a project, open a terminal in the project folder and type codex' || char(10) || '- English interface' || char(10) || '' || char(10) || '**Licence:** Open source (Apache-2.0). Using it needs ChatGPT Plus or higher, or an OpenAI API key.',
  'OpenAI', c.id, 'https://github.com/openai/codex', NULL, NULL, NULL, 'codex',
  'cli', NULL, 'Apache-2.0', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'codex' OR id = 'codex');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'f0652e90ec6eac2b5a1d1ef7d7f333d6', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/codex/8d137110af35f40fc814f0de895b4243.png', 0 FROM apps WHERE id = 'codex' AND slug = 'codex'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'codex' AND type = 'icon');

-- Claude Desktop (vendor-apt)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'claude-desktop', 'claude-desktop', 'Claude Desktop', 'App Claude của Anthropic: trò chuyện với AI, làm việc với tệp và lập trình', 'Anthropic''s Claude app: chat with AI, work with files and code',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Bản chính hãng từ kho apt của Anthropic, cập nhật cùng hệ thống' || char(10) || '- Gói Free dùng được phần trò chuyện' || char(10) || '- Có sẵn Claude Code trong app, có cửa sổ xem thay đổi của mã' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Bản Linux còn thử nghiệm (beta)' || char(10) || '- Claude Code và Cowork trong app cần gói Pro trở lên (trả phí)' || char(10) || '- Chưa có Computer Use và nhập bằng giọng nói trên Linux' || char(10) || '- Cần mạng và tài khoản Claude; cài kèm QEMU cho Cowork nên khá nặng' || char(10) || '' || char(10) || '**Giấy phép:** Tải và cài miễn phí. Trang tải của Anthropic ghi: trò chuyện dùng được với mọi gói, kể cả Free; Claude Code và Cowork cần gói Pro, Max, Ultra, Team hoặc Enterprise.',
  '**Strengths**' || char(10) || '' || char(10) || '- Anthropic''s own build from its apt repository, updated with the system' || char(10) || '- Chat works on the Free plan' || char(10) || '- Claude Code is built in, with a window to review code changes' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- The Linux app is still in beta' || char(10) || '- Claude Code and Cowork in the app need Pro or higher (paid)' || char(10) || '- No Computer Use and no dictation on Linux yet' || char(10) || '- Needs the internet and a Claude account; it also installs QEMU for Cowork, so it is large' || char(10) || '' || char(10) || '**Licence:** Free to download and install. Anthropic''s download page says chat works on every plan, Free included; Claude Code and Cowork need Pro, Max, Ultra, Team or Enterprise.',
  'Anthropic', c.id, 'https://claude.com/download', NULL, NULL, NULL, 'claude-desktop',
  'vendor-apt', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'utility'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'claude-desktop' OR id = 'claude-desktop');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'claude-desktop' AND slug = 'claude-desktop'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'claude-desktop');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'aa90b0c475dbf9e727d948012d385cd7', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/claude-desktop/5bcd5014bdc683554d8d159d5d94739c.png', 0 FROM apps WHERE id = 'claude-desktop' AND slug = 'claude-desktop'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'claude-desktop' AND type = 'icon');

-- ChatGPT (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'chatgpt', 'chatgpt', 'ChatGPT', 'App ChatGPT của OpenAI cho Linux: trò chuyện, làm việc với tệp và Codex', 'OpenAI''s ChatGPT app for Linux: chat, work with files, and Codex',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Bản chính hãng: tệp .deb của OpenAI, cài xong tự thêm kho apt của OpenAI để cập nhật cùng hệ thống' || char(10) || '- Trò chuyện, dự án, tệp trên máy và Codex trong một app' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Bản Linux còn là bản xem trước (preview, từ 11/8/2026)' || char(10) || '- Trang hướng dẫn không nói gói Free dùng được những gì trên Linux' || char(10) || '- Chưa có Computer Use trên Linux' || char(10) || '- Cài xong chiếm khoảng 1,6 GB ổ đĩa; cần mạng và tài khoản ChatGPT' || char(10) || '' || char(10) || '**Giấy phép:** Tải miễn phí, cần tài khoản ChatGPT. Mã nguồn đóng.',
  '**Strengths**' || char(10) || '' || char(10) || '- OpenAI''s own .deb; it adds OpenAI''s apt repository, so it updates with the system' || char(10) || '- Chat, projects, local files and Codex in one app' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- The Linux app is a preview (since 11 August 2026)' || char(10) || '- The guide does not say what the Free plan can do on Linux' || char(10) || '- No Computer Use on Linux yet' || char(10) || '- Takes about 1.6 GB of disk space; needs the internet and a ChatGPT account' || char(10) || '' || char(10) || '**Licence:** Free to download, needs a ChatGPT account. Closed source.',
  'OpenAI', c.id, 'https://learn.chatgpt.com/docs/linux/linux-app', NULL, NULL, NULL, 'chatgpt',
  'vendor-deb', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'utility'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'chatgpt' OR id = 'chatgpt');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'chatgpt' AND slug = 'chatgpt'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'chatgpt');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '6710fce89ee3c1a985a7ae47e8a419ca', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/chatgpt/a938d31cdf6ff3c2107c5ecebe3ba4bd.png', 0 FROM apps WHERE id = 'chatgpt' AND slug = 'chatgpt'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'chatgpt' AND type = 'icon');

-- Grok Build (Cursor) (vendor-apt)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'cursor', 'cursor', 'Grok Build (Cursor)', 'Trình soạn mã có AI viết và sửa mã, trước đây tên là Cursor', 'A code editor where AI writes and edits code, formerly called Cursor',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Bản chính hãng từ kho apt của hãng, cập nhật cùng hệ thống' || char(10) || '- Dựa trên VS Code: quen tay, dùng được phần lớn tiện ích mở rộng của VS Code' || char(10) || '- AI đọc cả dự án, sửa nhiều tệp một lúc theo yêu cầu' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần tài khoản; gói miễn phí giới hạn và giá các gói trả phí: chưa rõ (trang giá của hãng không mở được khi kiểm tra ngày 12/12/2026)' || char(10) || '- Năm 2026 đổi tên thành Grok Build và đổi chủ (SpaceX); trong menu app có tên Grok Build' || char(10) || '- Mã nguồn đóng, cài xong chiếm khoảng 724 MB' || char(10) || '' || char(10) || '**Giấy phép:** Tải miễn phí, cần tài khoản. Mã nguồn đóng; phần AI dùng nhiều phải trả phí.',
  '**Strengths**' || char(10) || '' || char(10) || '- The developer''s own build from its apt repository, updated with the system' || char(10) || '- Based on VS Code: familiar, and most VS Code extensions work' || char(10) || '- The AI reads the whole project and edits many files at once when you ask' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs an account; the free plan''s limits and the paid prices are unclear (the developer''s pricing page would not open when checked on 12 December 2026)' || char(10) || '- Renamed Grok Build in 2026, under a new owner (SpaceX); the menu calls it Grok Build' || char(10) || '- Closed source, takes about 724 MB' || char(10) || '' || char(10) || '**Licence:** Free to download, needs an account. Closed source; heavy AI use is paid.',
  'Anysphere (Cursor)', c.id, 'https://cursor.com/download', NULL, NULL, NULL, 'cursor',
  'vendor-apt', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'cursor' OR id = 'cursor');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'cursor' AND slug = 'cursor'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'cursor');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '5f7f3040260aacb88d71b61b4659444e', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/cursor/e2c648947dcba5865ae1ac026f65c532.png', 0 FROM apps WHERE id = 'cursor' AND slug = 'cursor'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'cursor' AND type = 'icon');

-- Warp (vendor-apt)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'warp', 'warp', 'Warp', 'Cửa sổ dòng lệnh hiện đại, có trợ lý AI giúp gõ và sửa lệnh', 'A modern terminal with an AI agent that helps write and fix commands',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Bản chính hãng từ kho apt của Warp, cập nhật cùng hệ thống' || char(10) || '- Mã nguồn mở (AGPL-3.0); dùng terminal không cần đăng nhập' || char(10) || '- Gói Free 0 đồng có trợ lý AI; dùng được API key riêng của OpenAI, Anthropic, Google' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Hãng ghi cần card đồ họa hỗ trợ OpenGL ES 3.0 hoặc Vulkan; máy quá cũ có thể không mở được, máy không có card rời thì chạy chậm hơn' || char(10) || '- Lần đầu mở cần mạng' || char(10) || '- AI dùng nhiều phải trả thêm' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (AGPL-3.0). Gói Free 0 đồng; AI dùng nhiều trả theo mức dùng hoặc dùng API key riêng.',
  '**Strengths**' || char(10) || '' || char(10) || '- Warp''s own build from its apt repository, updated with the system' || char(10) || '- Open source (AGPL-3.0); the terminal works without signing in' || char(10) || '- The $0 Free plan includes the AI agent; you can also use your own OpenAI, Anthropic or Google API key' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- The developer says it needs OpenGL ES 3.0 or Vulkan graphics; very old computers may not open it, and it is slower without a real graphics card' || char(10) || '- Needs the internet the first time' || char(10) || '- Heavy AI use costs extra' || char(10) || '' || char(10) || '**Licence:** Open source (AGPL-3.0). Free plan at $0; heavier AI use is pay as you go, or use your own API key.',
  'Warp', c.id, 'https://www.warp.dev/', NULL, NULL, NULL, 'warp',
  'vendor-apt', NULL, 'AGPL-3.0', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'warp' OR id = 'warp');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'warp' AND slug = 'warp'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'warp');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'd703b27b5c05f2f94f31eb291a24b097', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/warp/7c0471e6d78a5d01856e6cad83813f99.png', 0 FROM apps WHERE id = 'warp' AND slug = 'warp'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'warp' AND type = 'icon');

-- Sublime Merge (vendor-apt)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'sublime-merge', 'sublime-merge', 'Sublime Merge', 'App quản lý Git có giao diện, xem lịch sử và gộp nhánh dễ dàng', 'A Git app with a window: browse history and merge branches easily',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Bản chính hãng, chung kho apt của Sublime HQ với Sublime Text, cập nhật cùng hệ thống' || char(10) || '- Nhẹ, nhanh, xem thay đổi rõ ràng' || char(10) || '- Dùng thử miễn phí, hiện không giới hạn thời gian' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Dùng lâu dài phải mua giấy phép' || char(10) || '- Mã nguồn đóng, giao diện tiếng Anh' || char(10) || '- Cần biết Git cơ bản' || char(10) || '' || char(10) || '**Giấy phép:** Phần mềm trả phí: tải và dùng thử miễn phí (hiện không giới hạn thời gian), dùng lâu dài phải mua giấy phép.',
  '**Strengths**' || char(10) || '' || char(10) || '- Sublime HQ''s own build, from the same apt repository as Sublime Text, updated with the system' || char(10) || '- Light and fast, with clear diffs' || char(10) || '- Free to evaluate, with no enforced time limit for now' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Continued use needs a licence' || char(10) || '- Closed source, English interface' || char(10) || '- You need to know basic Git' || char(10) || '' || char(10) || '**Licence:** Paid software: free to download and evaluate (no enforced time limit for now), continued use needs a licence.',
  'Sublime HQ', c.id, 'https://www.sublimemerge.com/', NULL, NULL, NULL, 'sublime-merge',
  'vendor-apt', NULL, 'Trả phí, dùng thử miễn phí', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'sublime-merge' OR id = 'sublime-merge');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'sublime-merge' AND slug = 'sublime-merge'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'sublime-merge');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '6904c879b95c0694e406b59f16c1a155', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/sublime-merge/e851947e4d2ad000e5d5e7139b331583.png', 0 FROM apps WHERE id = 'sublime-merge' AND slug = 'sublime-merge'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'sublime-merge' AND type = 'icon');

-- Crush (vendor-apt)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'crush', 'crush', 'Crush', 'Trợ lý lập trình AI của Charm, chạy trong cửa sổ dòng lệnh', 'Charm''s AI coding assistant, in a terminal window',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Bản chính hãng từ kho apt của Charm, cập nhật cùng hệ thống' || char(10) || '- Dùng được nhiều hãng AI (OpenAI, Anthropic, Google...) hoặc mô hình chạy trên máy như Ollama' || char(10) || '- Đọc, sửa mã và chạy lệnh trong thư mục dự án khi bạn nhờ' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần API key hoặc tài khoản của một hãng AI; dùng nhiều thì tốn tiền theo hãng đó' || char(10) || '- Mở từ menu thì nó làm việc trong thư mục nhà; với một dự án, mở Terminal ở thư mục dự án rồi gõ crush' || char(10) || '- Giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn công khai theo giấy phép FSL-1.1-MIT: dùng miễn phí, kể cả trong công ty, chỉ không được làm sản phẩm cạnh tranh với Charm; mỗi bản thành MIT sau 2 năm.',
  '**Strengths**' || char(10) || '' || char(10) || '- Charm''s own build from its apt repository, updated with the system' || char(10) || '- Works with many AI providers (OpenAI, Anthropic, Google...) or local models such as Ollama' || char(10) || '- Reads and edits code and runs commands in your project folder when you ask' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs an API key or an account of an AI provider; heavy use costs what that provider charges' || char(10) || '- Opened from the menu it works in your home folder; for a project, open a terminal in the project folder and type crush' || char(10) || '- English interface' || char(10) || '' || char(10) || '**Licence:** Source available under FSL-1.1-MIT: free to use, also in companies, except to build a competing product; each version becomes MIT after 2 years.',
  'Charm', c.id, 'https://crush.charm.land/', NULL, NULL, NULL, 'crush',
  'vendor-apt', NULL, 'FSL-1.1-MIT', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'crush' OR id = 'crush');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'crush' AND slug = 'crush'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'crush');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '89e71e1c28c51e93181b4cf0836ffc45', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/crush/eda1ece53348dbdad172f9ed3691394d.png', 0 FROM apps WHERE id = 'crush' AND slug = 'crush'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'crush' AND type = 'icon');

-- Devin Desktop (Windsurf) (vendor-apt)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'devin-desktop', 'devin-desktop', 'Devin Desktop (Windsurf)', 'Trình soạn mã có AI viết và sửa mã, trước đây tên là Windsurf', 'A code editor where AI writes and edits code, formerly called Windsurf',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Bản chính hãng từ kho apt của hãng, cập nhật cùng hệ thống' || char(10) || '- Dựa trên VS Code: quen tay, dùng được phần lớn tiện ích mở rộng của VS Code' || char(10) || '- Gói Free 0 đồng: gợi ý mã (Tab) và sửa nhanh không giới hạn, trợ lý AI có hạn mức nhỏ' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần tài khoản; dùng AI nhiều cần gói Pro 20 USD/tháng' || char(10) || '- Mã nguồn đóng, cài xong chiếm khoảng 1,2 GB' || char(10) || '- Giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Tải miễn phí, cần tài khoản. Gói Free 0 đồng có hạn mức nhỏ; gói Pro 20 USD/tháng. Mã nguồn đóng.',
  '**Strengths**' || char(10) || '' || char(10) || '- The developer''s own build from its apt repository, updated with the system' || char(10) || '- Based on VS Code: familiar, and most VS Code extensions work' || char(10) || '- The $0 Free plan: unlimited Tab completions and inline edits, a small quota for the AI agent' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs an account; heavier AI use needs Pro at 20 USD a month' || char(10) || '- Closed source, takes about 1.2 GB' || char(10) || '- English interface' || char(10) || '' || char(10) || '**Licence:** Free to download, needs an account. The $0 Free plan has a small quota; Pro is 20 USD a month. Closed source.',
  'Cognition', c.id, 'https://devin.ai/', NULL, NULL, NULL, 'devin-desktop',
  'vendor-apt', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'devin-desktop' OR id = 'devin-desktop');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'devin-desktop' AND slug = 'devin-desktop'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'devin-desktop');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'a63fc26b79c49e475ec62cd19da7f962', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/devin-desktop/2dd925e92dae79be044c97463c5bdc05.png', 0 FROM apps WHERE id = 'devin-desktop' AND slug = 'devin-desktop'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'devin-desktop' AND type = 'icon');

-- Devin CLI (vendor-apt)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'devin-cli', 'devin-cli', 'Devin CLI', 'Trợ lý lập trình AI Devin, chạy trong cửa sổ dòng lệnh', 'The Devin AI coding agent, in a terminal window',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Bản chính hãng, chung kho apt với Devin Desktop, cập nhật cùng hệ thống' || char(10) || '- Đọc, sửa mã và chạy lệnh trong thư mục dự án khi bạn nhờ' || char(10) || '- Dùng chung tài khoản và gói với Devin Desktop' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần tài khoản Devin; dùng nhiều cần gói trả phí' || char(10) || '- Mở từ menu thì nó làm việc trong thư mục nhà; với một dự án, mở Terminal ở thư mục dự án rồi gõ devin' || char(10) || '- Mã nguồn đóng, giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Tải miễn phí, cần tài khoản Devin (gói Free có hạn mức nhỏ). Mã nguồn đóng.',
  '**Strengths**' || char(10) || '' || char(10) || '- The developer''s own build, from the same apt repository as Devin Desktop, updated with the system' || char(10) || '- Reads and edits code and runs commands in your project folder when you ask' || char(10) || '- Uses the same account and plan as Devin Desktop' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs a Devin account; heavier use needs a paid plan' || char(10) || '- Opened from the menu it works in your home folder; for a project, open a terminal in the project folder and type devin' || char(10) || '- Closed source, English interface' || char(10) || '' || char(10) || '**Licence:** Free to download, needs a Devin account (the Free plan has a small quota). Closed source.',
  'Cognition', c.id, 'https://docs.devin.ai/', NULL, NULL, NULL, 'devin-cli',
  'vendor-apt', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'devin-cli' OR id = 'devin-cli');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'devin-cli' AND slug = 'devin-cli'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'devin-cli');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'fa0388ef2f580ccb5b791f8f2b1a707b', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/devin-cli/2dd925e92dae79be044c97463c5bdc05.png', 0 FROM apps WHERE id = 'devin-cli' AND slug = 'devin-cli'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'devin-cli' AND type = 'icon');

-- Kiro (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'kiro', 'kiro', 'Kiro', 'Trình soạn mã có AI của AWS, lên kế hoạch trước rồi mới viết mã', 'AWS''s AI code editor: it plans the work first, then writes the code',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Bản .deb chính hãng của AWS; App Center báo khi có bản mới' || char(10) || '- Viết yêu cầu, thiết kế và danh sách việc trước khi sửa mã, dễ theo dõi' || char(10) || '- Gói Free 0 đồng có 50 lượt dùng AI mỗi tháng' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần tài khoản; dùng nhiều cần gói Pro từ 20 USD/tháng' || char(10) || '- Mã nguồn đóng, cài xong chiếm khoảng 1 GB' || char(10) || '- Giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Tải miễn phí, cần tài khoản. Gói Free 50 lượt/tháng; Pro 20 USD, Pro+ 40 USD mỗi tháng. Mã nguồn đóng.',
  '**Strengths**' || char(10) || '' || char(10) || '- AWS''s own .deb; the App Center tells you about new versions' || char(10) || '- Writes requirements, a design and a task list before it edits code, so the work is easy to follow' || char(10) || '- The $0 Free plan has 50 AI credits a month' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs an account; heavier use needs Pro, from 20 USD a month' || char(10) || '- Closed source, takes about 1 GB' || char(10) || '- English interface' || char(10) || '' || char(10) || '**Licence:** Free to download, needs an account. Free plan: 50 credits a month; Pro 20 USD, Pro+ 40 USD a month. Closed source.',
  'Amazon Web Services', c.id, 'https://kiro.dev/', NULL, NULL, NULL, 'kiro',
  'vendor-deb', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'kiro' OR id = 'kiro');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'kiro' AND slug = 'kiro'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'kiro');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '18cc72ba35c42d3c1e3b1d8a7b098c85', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/kiro/b4dbd5fb90780b5cdc058d525db2edc2.png', 0 FROM apps WHERE id = 'kiro' AND slug = 'kiro'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'kiro' AND type = 'icon');

-- Goose (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'goose', 'goose', 'Goose', 'Trợ lý AI mã nguồn mở làm việc trên máy: lập trình, chạy lệnh, tự động hóa việc', 'An open-source AI agent on your computer: coding, running commands, automating tasks',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Mã nguồn mở (Apache-2.0), miễn phí; bản .deb chính hãng, App Center báo khi có bản mới' || char(10) || '- Dùng được nhiều hãng AI hoặc mô hình chạy trên máy như Ollama' || char(10) || '- Thêm công cụ qua MCP' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần API key hoặc tài khoản của một hãng AI, hoặc máy đủ mạnh để chạy mô hình trên máy' || char(10) || '- Cài xong chiếm khoảng 489 MB' || char(10) || '- Giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (Apache-2.0), dùng miễn phí, kể cả trong công ty. Chi phí AI tính theo hãng AI bạn dùng.',
  '**Strengths**' || char(10) || '' || char(10) || '- Open source (Apache-2.0) and free; the developer''s own .deb, the App Center tells you about new versions' || char(10) || '- Works with many AI providers or local models such as Ollama' || char(10) || '- Add tools through MCP' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs an API key or account of an AI provider, or a computer strong enough for local models' || char(10) || '- Takes about 489 MB' || char(10) || '- English interface' || char(10) || '' || char(10) || '**Licence:** Open source (Apache-2.0), free, also in companies. AI costs are what your AI provider charges.',
  'Block', c.id, 'https://goose-docs.ai/', NULL, NULL, NULL, 'goose',
  'vendor-deb', NULL, 'Apache-2.0', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'goose' OR id = 'goose');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'goose' AND slug = 'goose'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'goose');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'e4e9e0d870ca04f8b8e6eb91d8a87f9c', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/goose/b1a513f06097158dd4007e8762aafbeb.png', 0 FROM apps WHERE id = 'goose' AND slug = 'goose'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'goose' AND type = 'icon');

-- OpenCode (cli)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'opencode', 'opencode', 'OpenCode', 'Trợ lý lập trình AI mã nguồn mở, chạy trong cửa sổ dòng lệnh', 'An open-source AI coding agent, in a terminal window',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Mã nguồn mở (MIT), tải thẳng từ trang GitHub của hãng; App Center báo khi có bản mới' || char(10) || '- Dùng được rất nhiều hãng AI, cả gói Claude, ChatGPT, Copilot sẵn có, hoặc mô hình chạy trên máy' || char(10) || '- Đọc, sửa mã và chạy lệnh trong thư mục dự án khi bạn nhờ' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần API key hoặc tài khoản của một hãng AI' || char(10) || '- Mở từ menu thì nó làm việc trong thư mục nhà; với một dự án, mở Terminal ở thư mục dự án rồi gõ opencode' || char(10) || '- Giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (MIT), dùng miễn phí. Chi phí AI tính theo hãng AI bạn dùng.',
  '**Strengths**' || char(10) || '' || char(10) || '- Open source (MIT), downloaded from the developer''s GitHub page; the App Center tells you about new versions' || char(10) || '- Works with many AI providers, existing Claude, ChatGPT or Copilot plans, or local models' || char(10) || '- Reads and edits code and runs commands in your project folder when you ask' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs an API key or account of an AI provider' || char(10) || '- Opened from the menu it works in your home folder; for a project, open a terminal in the project folder and type opencode' || char(10) || '- English interface' || char(10) || '' || char(10) || '**Licence:** Open source (MIT), free. AI costs are what your AI provider charges.',
  'OpenCode', c.id, 'https://opencode.ai/', NULL, NULL, NULL, 'opencode',
  'cli', NULL, 'MIT', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'opencode' OR id = 'opencode');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '772be36229be8f05786e2ba0bd05ba45', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/opencode/9ce9345f889e0908b9ab208190bef8f1.png', 0 FROM apps WHERE id = 'opencode' AND slug = 'opencode'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'opencode' AND type = 'icon');

-- OpenCode Desktop (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'opencode-desktop', 'opencode-desktop', 'OpenCode Desktop', 'Trợ lý lập trình AI mã nguồn mở OpenCode, bản có cửa sổ', 'The open-source OpenCode AI coding agent, as a desktop app',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Mã nguồn mở (MIT); bản .deb chính hãng trên trang GitHub của hãng, tự cập nhật (hỏi mật khẩu), App Center cũng báo bản mới' || char(10) || '- Dùng được rất nhiều hãng AI hoặc mô hình chạy trên máy' || char(10) || '- Không cần quen dòng lệnh' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần API key hoặc tài khoản của một hãng AI' || char(10) || '- Cài xong chiếm khoảng 789 MB' || char(10) || '- Giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (MIT), dùng miễn phí. Chi phí AI tính theo hãng AI bạn dùng.',
  '**Strengths**' || char(10) || '' || char(10) || '- Open source (MIT); the developer''s own .deb from its GitHub page; it updates itself (asks for your password), and the App Center tells you about new versions too' || char(10) || '- Works with many AI providers or local models' || char(10) || '- No terminal needed' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs an API key or account of an AI provider' || char(10) || '- Takes about 789 MB' || char(10) || '- English interface' || char(10) || '' || char(10) || '**Licence:** Open source (MIT), free. AI costs are what your AI provider charges.',
  'OpenCode', c.id, 'https://opencode.ai/download', NULL, NULL, NULL, 'opencode-desktop',
  'vendor-deb', NULL, 'MIT', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'opencode-desktop' OR id = 'opencode-desktop');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'opencode-desktop' AND slug = 'opencode-desktop'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'opencode-desktop');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '02be8d4450fc56597d8254693aed77b4', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/opencode-desktop/9ce9345f889e0908b9ab208190bef8f1.png', 0 FROM apps WHERE id = 'opencode-desktop' AND slug = 'opencode-desktop'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'opencode-desktop' AND type = 'icon');

-- GitHub Copilot CLI (cli)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'copilot-cli', 'copilot-cli', 'GitHub Copilot CLI', 'Trợ lý lập trình AI GitHub Copilot, chạy trong cửa sổ dòng lệnh', 'The GitHub Copilot AI coding agent, in a terminal window',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Bản chính hãng, tải thẳng từ trang GitHub của hãng; App Center báo khi có bản mới' || char(10) || '- Gói Copilot Free 0 đồng dùng được, có hạn mức' || char(10) || '- Đọc, sửa mã, chạy lệnh và làm việc với kho GitHub của bạn khi bạn nhờ' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần tài khoản GitHub; dùng nhiều cần gói Copilot Pro 10 USD/tháng trở lên' || char(10) || '- Mở từ menu thì nó làm việc trong thư mục nhà; với một dự án, mở Terminal ở thư mục dự án rồi gõ copilot' || char(10) || '- Mã nguồn đóng, giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Tải miễn phí, cần tài khoản GitHub. Gói Copilot Free 0 đồng có hạn mức; Pro 10 USD, Pro+ 39 USD mỗi tháng. Mã nguồn đóng.',
  '**Strengths**' || char(10) || '' || char(10) || '- The developer''s own build, downloaded from GitHub''s release page; the App Center tells you about new versions' || char(10) || '- Works with the $0 Copilot Free plan, within its limits' || char(10) || '- Reads and edits code, runs commands and works with your GitHub repositories when you ask' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs a GitHub account; heavier use needs Copilot Pro, from 10 USD a month' || char(10) || '- Opened from the menu it works in your home folder; for a project, open a terminal in the project folder and type copilot' || char(10) || '- Closed source, English interface' || char(10) || '' || char(10) || '**Licence:** Free to download, needs a GitHub account. The $0 Copilot Free plan has limits; Pro is 10 USD, Pro+ 39 USD a month. Closed source.',
  'GitHub', c.id, 'https://github.com/features/copilot/cli', NULL, NULL, NULL, 'copilot-cli',
  'cli', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'copilot-cli' OR id = 'copilot-cli');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '9e950a809a1a2a9cb26f960c3d9583ed', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/copilot-cli/867aa297842f2fd07f51023393b3ae3f.png', 0 FROM apps WHERE id = 'copilot-cli' AND slug = 'copilot-cli'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'copilot-cli' AND type = 'icon');

-- Kilo Code CLI (cli)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'kilo', 'kilo', 'Kilo Code CLI', 'Trợ lý lập trình AI mã nguồn mở Kilo Code, chạy trong cửa sổ dòng lệnh', 'The open-source Kilo Code AI coding agent, in a terminal window',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Mã nguồn mở (MIT), tải thẳng từ trang GitHub của hãng; App Center báo khi có bản mới' || char(10) || '- Dùng được rất nhiều hãng AI qua API key, hoặc tài khoản Kilo' || char(10) || '- Đọc, sửa mã và chạy lệnh trong thư mục dự án khi bạn nhờ' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần API key của một hãng AI hoặc tài khoản Kilo; chi phí AI tính theo hãng' || char(10) || '- Mở từ menu thì nó làm việc trong thư mục nhà; với một dự án, mở Terminal ở thư mục dự án rồi gõ kilo' || char(10) || '- Giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (MIT), dùng miễn phí. Chi phí AI tính theo hãng AI bạn dùng.',
  '**Strengths**' || char(10) || '' || char(10) || '- Open source (MIT), downloaded from the developer''s GitHub page; the App Center tells you about new versions' || char(10) || '- Works with many AI providers through an API key, or a Kilo account' || char(10) || '- Reads and edits code and runs commands in your project folder when you ask' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs an AI provider''s API key or a Kilo account; AI costs are what the provider charges' || char(10) || '- Opened from the menu it works in your home folder; for a project, open a terminal in the project folder and type kilo' || char(10) || '- English interface' || char(10) || '' || char(10) || '**Licence:** Open source (MIT), free. AI costs are what your AI provider charges.',
  'Kilo Code', c.id, 'https://kilo.ai/cli', NULL, NULL, NULL, 'kilo',
  'cli', NULL, 'MIT', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'kilo' OR id = 'kilo');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'a3274e57211308e826b028e4013a9a48', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/kilo/633cb2e38913885be65fe5db03c3efd7.png', 0 FROM apps WHERE id = 'kilo' AND slug = 'kilo'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'kilo' AND type = 'icon');

-- Cline CLI (cli)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'cline', 'cline', 'Cline CLI', 'Trợ lý lập trình AI mã nguồn mở Cline, chạy trong cửa sổ dòng lệnh', 'The open-source Cline AI coding agent, in a terminal window',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Mã nguồn mở (Apache-2.0), cài từ npm, nơi Cline phát hành chính thức; App Center báo khi có bản mới' || char(10) || '- Dùng được tài khoản Cline hoặc API key của nhiều hãng AI' || char(10) || '- Đọc, sửa mã và chạy lệnh trong thư mục dự án khi bạn nhờ' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Cần tài khoản Cline hoặc API key của một hãng AI; chi phí AI tính theo hãng' || char(10) || '- Mở từ menu thì nó làm việc trong thư mục nhà; với một dự án, mở Terminal ở thư mục dự án rồi gõ cline' || char(10) || '- Giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (Apache-2.0), dùng miễn phí. Chi phí AI tính theo hãng AI bạn dùng.',
  '**Strengths**' || char(10) || '' || char(10) || '- Open source (Apache-2.0), installed from npm, where Cline publishes it; the App Center tells you about new versions' || char(10) || '- Works with a Cline account or an API key from many AI providers' || char(10) || '- Reads and edits code and runs commands in your project folder when you ask' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs a Cline account or an AI provider''s API key; AI costs are what the provider charges' || char(10) || '- Opened from the menu it works in your home folder; for a project, open a terminal in the project folder and type cline' || char(10) || '- English interface' || char(10) || '' || char(10) || '**Licence:** Open source (Apache-2.0), free. AI costs are what your AI provider charges.',
  'Cline', c.id, 'https://cline.bot/cli', NULL, NULL, NULL, 'cline',
  'cli', NULL, 'Apache-2.0', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'cline' OR id = 'cline');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '61b7f79dd3dbd4718598ddeaa69e62ac', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/cline/4f2167ffb43c1ae32a37377093732772.png', 0 FROM apps WHERE id = 'cline' AND slug = 'cline'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'cline' AND type = 'icon');

-- Antigravity CLI (cli)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'antigravity-cli', 'antigravity-cli', 'Antigravity CLI', 'Trợ lý lập trình AI Antigravity của Google, chạy trong cửa sổ dòng lệnh', 'Google''s Antigravity AI coding agent, in a terminal window',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Bản chính hãng của Google, tải từ đúng nơi bộ cài của Google tải về, có kiểm tra sha512; App Center báo khi có bản mới' || char(10) || '- Dùng tài khoản Google cá nhân, gói miễn phí có hạn mức' || char(10) || '- Đọc, sửa mã và chạy lệnh trong thư mục dự án khi bạn nhờ' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Tài khoản Google của trường, công ty (Workspace) không mua được gói Pro, Ultra: dùng tài khoản cá nhân, trả theo mức dùng qua Google Cloud hoặc mua gói Gemini Enterprise' || char(10) || '- Mở từ menu thì nó làm việc trong thư mục nhà; với một dự án, mở Terminal ở thư mục dự án rồi gõ agy' || char(10) || '- Mã nguồn đóng, giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Tải miễn phí, cần tài khoản Google. Gói Free 0 đồng có hạn mức; gói Google AI Pro, Ultra trả phí và chỉ dành cho tài khoản cá nhân. Mã nguồn đóng.',
  '**Strengths**' || char(10) || '' || char(10) || '- Google''s own build, downloaded from where Google''s installer gets it, sha512 checked; the App Center tells you about new versions' || char(10) || '- Uses a personal Google account; the free plan has limits' || char(10) || '- Reads and edits code and runs commands in your project folder when you ask' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Work and school Google accounts (Workspace) cannot get Pro or Ultra: use a personal account, pay as you go through Google Cloud, or Gemini Enterprise' || char(10) || '- Opened from the menu it works in your home folder; for a project, open a terminal in the project folder and type agy' || char(10) || '- Closed source, English interface' || char(10) || '' || char(10) || '**Licence:** Free to download, needs a Google account. The $0 Free plan has limits; Google AI Pro and Ultra are paid, for personal accounts only. Closed source.',
  'Google', c.id, 'https://antigravity.google/docs/cli', NULL, NULL, NULL, 'antigravity-cli',
  'cli', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'antigravity-cli' OR id = 'antigravity-cli');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'b48d577d86b750bea10baf0073841268', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/antigravity-cli/4ba3d2b5f9e2942d9fa83a24225d9489.png', 0 FROM apps WHERE id = 'antigravity-cli' AND slug = 'antigravity-cli'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'antigravity-cli' AND type = 'icon');

-- Antigravity IDE (vendor-archive)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'antigravity-ide', 'antigravity-ide', 'Antigravity IDE', 'Trình soạn mã có AI của Google, dựa trên VS Code', 'Google''s AI code editor, based on VS Code',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Bản 2.x chính hãng từ máy chủ của Google, có kiểm tra sha256; App Center báo khi có bản mới' || char(10) || '- Dựa trên VS Code: quen tay, có trợ lý AI tự lên kế hoạch và sửa mã' || char(10) || '- Dùng tài khoản Google cá nhân, gói miễn phí có hạn mức' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Tài khoản Google của trường, công ty (Workspace) không mua được gói Pro, Ultra: dùng tài khoản cá nhân, trả theo mức dùng qua Google Cloud hoặc mua gói Gemini Enterprise' || char(10) || '- Mã nguồn đóng, cài xong chiếm khoảng 625 MB' || char(10) || '- Giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Tải miễn phí, cần tài khoản Google. Gói Free 0 đồng có hạn mức; gói Google AI Pro, Ultra trả phí và chỉ dành cho tài khoản cá nhân. Mã nguồn đóng.',
  '**Strengths**' || char(10) || '' || char(10) || '- Google''s own 2.x build from Google''s server, sha256 checked; the App Center tells you about new versions' || char(10) || '- Based on VS Code: familiar, with an AI agent that plans and edits code' || char(10) || '- Uses a personal Google account; the free plan has limits' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Work and school Google accounts (Workspace) cannot get Pro or Ultra: use a personal account, pay as you go through Google Cloud, or Gemini Enterprise' || char(10) || '- Closed source, takes about 625 MB' || char(10) || '- English interface' || char(10) || '' || char(10) || '**Licence:** Free to download, needs a Google account. The $0 Free plan has limits; Google AI Pro and Ultra are paid, for personal accounts only. Closed source.',
  'Google', c.id, 'https://antigravity.google/', NULL, NULL, NULL, 'antigravity-ide',
  'vendor-archive', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'antigravity-ide' OR id = 'antigravity-ide');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '3b1f40f03cdfde715e8ab8e55582f526', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/antigravity-ide/4ba3d2b5f9e2942d9fa83a24225d9489.png', 0 FROM apps WHERE id = 'antigravity-ide' AND slug = 'antigravity-ide'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'antigravity-ide' AND type = 'icon');

-- Ollama (cli)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'ollama', 'ollama', 'Ollama', 'Chạy mô hình AI ngay trên máy, không cần gửi dữ liệu lên mạng', 'Run AI models on your own computer, without sending your data online',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Mã nguồn mở (MIT), bản chính hãng từ trang GitHub của Ollama, cài như hướng dẫn cài tay của hãng; App Center báo khi có bản mới' || char(10) || '- Chạy mô hình AI trên máy: dữ liệu không rời máy, không cần tài khoản' || char(10) || '- Nhiều app khác dùng được (Goose, OpenCode, AnythingLLM...), qua địa chỉ localhost:11434' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Nặng: tải về 1,7 GB, cài xong khoảng 2,7 GB; mỗi mô hình tải thêm từ vài trăm MB tới vài chục GB' || char(10) || '- Mô hình lớn cần nhiều RAM và card đồ họa NVIDIA; không có thì chỉ chạy được mô hình nhỏ, chậm. Card AMD cần thêm phần ROCm, App Center chưa cài được' || char(10) || '- Dùng bằng dòng lệnh, giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (MIT), dùng miễn phí. Mỗi mô hình có giấy phép riêng.',
  '**Strengths**' || char(10) || '' || char(10) || '- Open source (MIT), Ollama''s own build from its GitHub page, set up as the developer''s manual install says; the App Center tells you about new versions' || char(10) || '- Runs AI models on your computer: your data stays on it, no account needed' || char(10) || '- Many other apps can use it (Goose, OpenCode, AnythingLLM...) at localhost:11434' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Heavy: a 1.7 GB download, about 2.7 GB installed; each model adds from a few hundred MB to tens of GB' || char(10) || '- Big models need a lot of RAM and an NVIDIA graphics card; without one only small models run, slowly. AMD cards also need ROCm, which the App Center cannot install yet' || char(10) || '- Used from the command line, English interface' || char(10) || '' || char(10) || '**Licence:** Open source (MIT), free. Each model has its own licence.',
  'Ollama', c.id, 'https://ollama.com/', NULL, NULL, NULL, 'ollama',
  'cli', NULL, 'MIT', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'ollama' OR id = 'ollama');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '4d4162c4b5a3ca98ba19871dd73829b3', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/ollama/58938325dca119cbf1054f6e3e29c658.png', 0 FROM apps WHERE id = 'ollama' AND slug = 'ollama'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'ollama' AND type = 'icon');

-- Notion (vendor-flatpak)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'notion', 'notion', 'Notion', 'Ghi chú, tài liệu và quản lý công việc cho cá nhân và nhóm', 'Notes, documents and task boards for you and your team',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Ghi chú, wiki, bảng công việc ở một chỗ, đồng bộ với điện thoại và trình duyệt' || char(10) || '- Bản chính thức của Notion, từ kho Flatpak riêng của Notion, không phải Flathub' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Dữ liệu nằm trên máy chủ của Notion: cần mạng và tài khoản' || char(10) || '- Bản cho Linux mới ra (7.46.0, cuối tháng 11/2026), trang tải của Notion chưa nhắc tới' || char(10) || '- Mã nguồn đóng; nhóm và công ty cần trả phí cho nhiều tính năng' || char(10) || '' || char(10) || '**Giấy phép:** App miễn phí, mã nguồn đóng. Notion có gói miễn phí cho cá nhân; nhóm và công ty cần trả phí cho nhiều tính năng.',
  '**Strengths**' || char(10) || '' || char(10) || '- Notes, wikis and task boards in one place, in sync with your phone and browser' || char(10) || '- Notion''s own app, from Notion''s own Flatpak repository, not Flathub' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Your data is on Notion''s servers: needs the internet and an account' || char(10) || '- The Linux app is new (7.46.0, end of November 2026) and Notion''s download page does not mention it yet' || char(10) || '- Closed source; teams and companies pay for many features' || char(10) || '' || char(10) || '**Licence:** Free app, closed source. Notion has a free plan for individuals; teams and companies pay for many features.',
  'Notion Labs', c.id, 'https://www.notion.com/', NULL, NULL, NULL, 'notion',
  'vendor-flatpak', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'office'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'notion' OR id = 'notion');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'flatpak' FROM apps WHERE id = 'notion' AND slug = 'notion'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'notion');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '04b43f62b8b144becb229d51c7599437', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/notion/af499f50a1439449b46406f435febb52.png', 0 FROM apps WHERE id = 'notion' AND slug = 'notion'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'notion' AND type = 'icon');

-- HeidiSQL (vendor-archive)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'heidisql', 'heidisql', 'HeidiSQL', 'App nhẹ để làm việc với MySQL, MariaDB, PostgreSQL, SQL Server và SQLite', 'A light app for MySQL, MariaDB, PostgreSQL, SQL Server and SQLite',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Nhẹ: cài xong khoảng 40 MB, mở nhanh cả trên máy yếu' || char(10) || '- Quen thuộc với người từng dùng HeidiSQL trên Windows; có tiếng Việt' || char(10) || '- Mã nguồn mở, miễn phí; App Center báo khi có bản mới' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Bản cho Linux mới có từ năm 2025, hãng vẫn đang chuyển dần tính năng từ bản Windows sang' || char(10) || '- Bản cài thông thường của hãng không chạy được trên CaramOS, nên App Center cài bản nén, cũng của hãng; dùng như nhau' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (GPL-2.0), dùng miễn phí, kể cả trong công ty.',
  '**Strengths**' || char(10) || '' || char(10) || '- Light: about 40 MB installed, opens fast even on slow computers' || char(10) || '- Familiar if you used HeidiSQL on Windows; has a Vietnamese translation' || char(10) || '- Free and open source; the App Center tells you about new versions' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- The Linux version is new since 2025; the developer is still moving features over from the Windows version' || char(10) || '- The developer''s usual installer does not run on CaramOS, so the App Center installs the developer''s archive instead; it works the same' || char(10) || '' || char(10) || '**Licence:** Open source (GPL-2.0), free to use, also in companies.',
  'Ansgar Becker', c.id, 'https://www.heidisql.com/', NULL, NULL, NULL, 'heidisql',
  'vendor-archive', NULL, 'GPL-2.0', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'heidisql' OR id = 'heidisql');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '1b4214c54c71f7b859d899f902f483d6', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/heidisql/f1305409e96183dbf267b9a57a9fa361.png', 0 FROM apps WHERE id = 'heidisql' AND slug = 'heidisql'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'heidisql' AND type = 'icon');

-- Navicat Premium Lite (vendor-flatpak)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'navicat-premium-lite', 'navicat-premium-lite', 'Navicat Premium Lite', 'Bản miễn phí của Navicat: kết nối MySQL, PostgreSQL, SQL Server, Oracle, MongoDB, Redis', 'The free edition of Navicat: connect to MySQL, PostgreSQL, SQL Server, Oracle, MongoDB, Redis',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Quen thuộc với người từng dùng Navicat trên Windows hay macOS' || char(10) || '- Nhiều loại cơ sở dữ liệu trong một app, cả MongoDB và Redis' || char(10) || '- Bản của hãng, từ kho Flatpak riêng của Navicat, cập nhật cùng các app Flatpak khác' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Phải tạo tài khoản Navicat ID và đăng nhập thì mới dùng được' || char(10) || '- Dùng cho công việc thì tối đa 5 người trong một tổ chức, Navicat ghi vậy trong app' || char(10) || '- Lần cài đầu tải thêm bộ nền KDE của Flathub, khoảng 1,1 GB, nếu máy chưa có' || char(10) || '- Mã nguồn đóng, giao diện tiếng Anh; app được đọc ghi cả thư mục nhà, không cách ly như phần lớn app Flatpak' || char(10) || '' || char(10) || '**Giấy phép:** Miễn phí nhưng phải có tài khoản Navicat ID, mã nguồn đóng. Dùng cho công việc thì tối đa 5 người trong một tổ chức; đông hơn thì cần bản trả phí.',
  '**Strengths**' || char(10) || '' || char(10) || '- Familiar if you used Navicat on Windows or macOS' || char(10) || '- Many kinds of databases in one app, MongoDB and Redis too' || char(10) || '- The developer''s own app, from Navicat''s own Flatpak repository, updated with the other Flatpak apps' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- You need a Navicat ID account and must sign in before you can use it' || char(10) || '- For work use, at most 5 users per organization, as Navicat says in the app' || char(10) || '- The first install also downloads Flathub''s KDE runtime, about 1.1 GB, if the computer does not have it' || char(10) || '- Closed source, English interface; the app can read and write the whole home folder, unlike most Flatpak apps' || char(10) || '' || char(10) || '**Licence:** Free but needs a Navicat ID account, closed source. For work use, at most 5 users per organization; more need a paid edition.',
  'PremiumSoft CyberTech', c.id, 'https://www.navicat.com/en/products/navicat-premium-lite', NULL, NULL, NULL, 'navicat-premium-lite',
  'vendor-flatpak', NULL, 'Miễn phí, cần tài khoản Navicat ID', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'navicat-premium-lite' OR id = 'navicat-premium-lite');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'flatpak' FROM apps WHERE id = 'navicat-premium-lite' AND slug = 'navicat-premium-lite'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'navicat-premium-lite');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '6ede75147d9c4c1c15fe7c71537614da', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/navicat-premium-lite/0ea512d970c5334b6f1370d91a61845f.png', 0 FROM apps WHERE id = 'navicat-premium-lite' AND slug = 'navicat-premium-lite'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'navicat-premium-lite' AND type = 'icon');

-- TablePlus (vendor-apt)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'tableplus', 'tableplus', 'TablePlus', 'App nhanh, gọn để làm việc với MySQL, PostgreSQL, SQLite, SQL Server, Redis', 'A fast, tidy app for MySQL, PostgreSQL, SQLite, SQL Server and Redis',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Viết bằng mã máy, không chạy trên nền trình duyệt, nên mở nhanh và nhẹ' || char(10) || '- Kết nối qua SSH, sửa dữ liệu ngay trong bảng' || char(10) || '- Bản của hãng, từ kho phần mềm của TablePlus, cập nhật cùng hệ thống' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Phần mềm trả phí: chưa mua thì chỉ mở được 2 tab, 2 cửa sổ và 2 bộ lọc một lúc; giấy phép từ 99 USD, mua một lần' || char(10) || '- Mã nguồn đóng, giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** Phần mềm trả phí, mã nguồn đóng. Dùng thử không hết hạn nhưng giới hạn 2 tab, 2 cửa sổ; giấy phép từ 99 USD, dùng chung cho Windows, macOS và Linux.',
  '**Strengths**' || char(10) || '' || char(10) || '- Native code, not built on a browser engine, so it opens fast and stays light' || char(10) || '- Connects over SSH; edit data right in the table' || char(10) || '- The developer''s own build, from TablePlus''s software archive, updated with the system' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Paid software: until you buy it, only 2 tabs, 2 windows and 2 filters at a time; licences from 99 USD, bought once' || char(10) || '- Closed source, English interface' || char(10) || '' || char(10) || '**Licence:** Paid, closed source. The trial does not expire but allows 2 tabs and 2 windows; licences from 99 USD, shared across Windows, macOS and Linux.',
  'TablePlus', c.id, 'https://tableplus.com/', NULL, NULL, NULL, 'tableplus',
  'vendor-apt', NULL, 'Trả phí, dùng thử có giới hạn', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'tableplus' OR id = 'tableplus');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'tableplus' AND slug = 'tableplus'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'tableplus');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '214dce37a74fe0cadc7112930a640ef7', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/tableplus/c56c13306148d1bd33b9ff095e0623c1.png', 0 FROM apps WHERE id = 'tableplus' AND slug = 'tableplus'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'tableplus' AND type = 'icon');

-- Docker Engine (vendor-apt)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'docker', 'docker', 'Docker Engine', 'Chạy phần mềm trong container: Docker Engine, lệnh docker và Docker Compose', 'Run software in containers: Docker Engine, the docker command and Docker Compose',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Bản chính thức từ kho phần mềm của Docker cho Ubuntu 24.04, cập nhật cùng hệ thống' || char(10) || '- Có sẵn docker compose và docker buildx: đúng những phần hướng dẫn của Docker cài' || char(10) || '- Mã nguồn mở, miễn phí, kể cả trong công ty' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Chỉ có lệnh trong Terminal, không có cửa sổ hay biểu tượng trong menu' || char(10) || '- Lúc đầu phải gõ sudo trước lệnh docker. Muốn bỏ sudo: mở Terminal, gõ sudo usermod -aG docker $USER, rồi đăng xuất và đăng nhập lại. Người trong nhóm docker có quyền ngang root trên máy' || char(10) || '- Cổng mà container mở ra ngoài đi thẳng qua tường lửa ufw' || char(10) || '- Docker không chính thức hỗ trợ các bản dựa trên Ubuntu như Linux Mint và CaramOS, dù thường vẫn chạy được' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (Apache-2.0), dùng miễn phí, kể cả trong công ty. Gói trả phí của Docker là cho Docker Desktop, một app khác.' || char(10) || '' || char(10) || '**Trước khi cài: Cài Docker Engine?**' || char(10) || '' || char(10) || 'Docker chạy một dịch vụ nền với quyền root, tự bật cùng máy, và thêm luật tường lửa của riêng nó. App Center cài đúng những phần hướng dẫn của Docker cho Ubuntu cài và không thêm ai vào nhóm docker.' || char(10) || '' || char(10) || '- Lúc đầu phải gõ sudo trước lệnh docker. Muốn bỏ sudo, mở Terminal, gõ sudo usermod -aG docker $USER, rồi đăng xuất và đăng nhập lại.' || char(10) || '- Ai trong nhóm docker cũng có quyền ngang root trên máy. Chỉ thêm tài khoản của chính bạn, đừng thêm tài khoản dùng chung.' || char(10) || '- Cổng mà container mở ra ngoài (docker run -p) đi thẳng qua tường lửa ufw, máy khác trong mạng vào được.' || char(10) || '- Nếu máy bạn phát Wi-Fi hay chia sẻ mạng cho máy khác, Docker có thể chặn việc đó.' || char(10) || '- Nếu máy đã có Docker của Ubuntu (docker.io), containerd, runc hoặc podman-docker, App Center dừng lại và không gỡ chúng. Gỡ chúng trước rồi cài lại.' || char(10) || '' || char(10) || '[Tìm hiểu thêm](https://docs.docker.com/engine/install/linux-postinstall/)',
  '**Strengths**' || char(10) || '' || char(10) || '- Docker''s official build from its software archive for Ubuntu 24.04, updated with the system' || char(10) || '- Comes with docker compose and docker buildx: what Docker''s install guide installs' || char(10) || '- Free and open source, also in companies' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Terminal commands only: no window and no menu icon' || char(10) || '- At first docker needs sudo. To drop sudo: open a terminal, type sudo usermod -aG docker $USER, then log out and back in. Members of the docker group have root-level power on this computer' || char(10) || '- Ports that containers open to the outside go straight past the ufw firewall' || char(10) || '- Docker does not officially support Ubuntu-based systems such as Linux Mint and CaramOS, though it usually works' || char(10) || '' || char(10) || '**Licence:** Open source (Apache-2.0), free to use, also in companies. Docker''s paid plans are for Docker Desktop, a different app.' || char(10) || '' || char(10) || '**Before you install: Install Docker Engine?**' || char(10) || '' || char(10) || 'Docker runs a background service as root that starts with the computer, and adds firewall rules of its own. The App Center installs what Docker''s guide for Ubuntu installs and adds nobody to the docker group.' || char(10) || '' || char(10) || '- At first docker needs sudo. To drop sudo, open a terminal, type sudo usermod -aG docker $USER, then log out and back in.' || char(10) || '- Everyone in the docker group has root-level power on this computer. Add only your own account, never a shared one.' || char(10) || '- Ports that containers open to the outside (docker run -p) go straight past the ufw firewall; other computers on the network can reach them.' || char(10) || '- If this computer shares Wi-Fi or its network with other computers, Docker may block that.' || char(10) || '- If Ubuntu''s Docker (docker.io), containerd, runc or podman-docker is installed, the App Center stops and does not remove them. Remove them first, then install again.' || char(10) || '' || char(10) || '[Learn more](https://docs.docker.com/engine/install/linux-postinstall/)',
  'Docker', c.id, 'https://docs.docker.com/engine/', NULL, NULL, NULL, 'docker',
  'vendor-apt', NULL, 'Apache-2.0', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'docker' OR id = 'docker');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'docker' AND slug = 'docker'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'docker');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '802c3446df8c8c9069b5bee6c2c2b4a0', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/docker/afe8cad140a95a62f6bb5cd4a62cdfb3.png', 0 FROM apps WHERE id = 'docker' AND slug = 'docker'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'docker' AND type = 'icon');

-- Hoppscotch (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'hoppscotch', 'hoppscotch', 'Hoppscotch', 'Thử API gọn nhẹ, mã nguồn mở, thay cho Postman', 'Light open-source API testing, an alternative to Postman',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Nhẹ: cài xong khoảng 76 MB' || char(10) || '- Có tiếng Việt; dùng được không cần tài khoản, bộ sưu tập lưu trên máy' || char(10) || '- Thử REST, GraphQL, WebSocket, SSE và MQTT' || char(10) || '- Mã nguồn mở, miễn phí; App Center báo khi có bản mới' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Đồng bộ giữa các máy và làm việc nhóm cần tài khoản Hoppscotch; gói Business khoảng 6 USD/người/tháng' || char(10) || '- Lần mở đầu tiên cửa sổ trắng khoảng nửa phút trong lúc app chuẩn bị giao diện' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (MIT), dùng miễn phí, kể cả trong công ty. Hãng còn có gói trả phí cho nhóm.',
  '**Strengths**' || char(10) || '' || char(10) || '- Light: about 76 MB installed' || char(10) || '- Has a Vietnamese interface; works without an account, collections stay on this computer' || char(10) || '- Tests REST, GraphQL, WebSocket, SSE and MQTT' || char(10) || '- Free and open source; the App Center tells you about new versions' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Sync between computers and teamwork need a Hoppscotch account; the Business plan is about 6 USD per person a month' || char(10) || '- The first time, the window stays blank for about half a minute while the app sets up its interface' || char(10) || '' || char(10) || '**Licence:** Open source (MIT), free to use, also in companies. The developer also sells team plans.',
  'Hoppscotch', c.id, 'https://hoppscotch.com/', NULL, NULL, NULL, 'hoppscotch',
  'vendor-deb', NULL, 'MIT', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'hoppscotch' OR id = 'hoppscotch');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'hoppscotch' AND slug = 'hoppscotch'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'hoppscotch');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT '350395682af4ab1b25bf44867d9c529e', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/hoppscotch/ca0042b9781bbea1e5de25373cccbff4.png', 0 FROM apps WHERE id = 'hoppscotch' AND slug = 'hoppscotch'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'hoppscotch' AND type = 'icon');

-- Tabby (vendor-appimage)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'tabby', 'tabby', 'Tabby', 'Cửa sổ dòng lệnh có tab, kết nối SSH, SFTP và cổng nối tiếp, giống MobaXterm', 'A terminal with tabs, SSH, SFTP and serial connections, like MobaXterm',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Lưu danh sách máy chủ SSH, mật khẩu và khóa trong kho có mật khẩu chủ' || char(10) || '- Kéo thả tệp qua SFTP, chia đôi cửa sổ, nhiều giao diện màu' || char(10) || '- Mã nguồn mở, miễn phí; App Center báo khi có bản mới' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Lần đầu mở, Tabby bật sẵn phím Ctrl+Space cho cả máy (ẩn hiện cửa sổ Tabby) và gửi số liệu dùng ẩn danh; tắt được ngay ở màn hình chào' || char(10) || '- Nặng hơn Terminal có sẵn: khoảng 160 MB, mở chậm hơn' || char(10) || '- Không có tiếng Việt' || char(10) || '' || char(10) || '**Giấy phép:** Mã nguồn mở (MIT), dùng miễn phí, kể cả trong công ty.',
  '**Strengths**' || char(10) || '' || char(10) || '- Keeps your SSH servers, passwords and keys in a vault with a master password' || char(10) || '- Drag-and-drop file transfer over SFTP, split panes, many colour themes' || char(10) || '- Free and open source; the App Center tells you about new versions' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- The first time, Tabby turns on Ctrl+Space for the whole computer (shows and hides Tabby) and anonymous usage statistics; switch them off on its welcome screen' || char(10) || '- Heavier than the built-in Terminal: about 160 MB, slower to open' || char(10) || '- No Vietnamese translation' || char(10) || '' || char(10) || '**Licence:** Open source (MIT), free to use, also in companies.',
  'Eugene Pankov', c.id, 'https://tabby.sh/', NULL, NULL, NULL, 'tabby',
  'vendor-appimage', NULL, 'MIT', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'development'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'tabby' OR id = 'tabby');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'appimage' FROM apps WHERE id = 'tabby' AND slug = 'tabby'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'tabby');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'cd7dd6332b8f20db09e1029e6343dcae', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/tabby/219d4b6f1241307a7e8f5a74a07cea51.png', 0 FROM apps WHERE id = 'tabby' AND slug = 'tabby'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'tabby' AND type = 'icon');

-- AFFiNE (vendor-deb)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'affine', 'affine', 'AFFiNE', 'Ghi chú, tài liệu và bảng trắng trong một app, dữ liệu lưu trên máy', 'Notes, documents and whiteboards in one app, with your data on your computer',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Viết tài liệu, vẽ bảng trắng và lập bảng dữ liệu ở một chỗ, giống Notion kết hợp Miro' || char(10) || '- Dùng không cần tài khoản: dữ liệu lưu trên máy, không giới hạn' || char(10) || '- Mã nguồn mở; tải từ trang GitHub của hãng, có kiểm tra mã sha256; App Center báo khi có bản mới' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Đồng bộ và làm việc chung cần tài khoản AFFiNE: miễn phí 10 GB và 3 người mỗi không gian; gói Pro khoảng 6,75 USD/tháng, Team 10 USD/người/tháng; trợ lý AI trong app phải trả thêm' || char(10) || '- Không có tiếng Việt' || char(10) || '- Khoảng 430 MB sau khi cài' || char(10) || '' || char(10) || '**Giấy phép:** App miễn phí, mã nguồn mở theo MIT (phần máy chủ dùng giấy phép riêng). Lưu trên đám mây nhiều hơn thì trả phí.',
  '**Strengths**' || char(10) || '' || char(10) || '- Documents, whiteboards and tables in one place, like Notion and Miro together' || char(10) || '- No account needed: your data stays on your computer, without limits' || char(10) || '- Open source; downloaded from the developer''s GitHub page and checked against its sha256; the App Center tells you about new versions' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Sync and teamwork need an AFFiNE account: free for 10 GB and 3 people per workspace; Pro is about 6.75 USD a month, Team 10 USD per person a month; the AI assistant inside costs extra' || char(10) || '- No Vietnamese translation' || char(10) || '- About 430 MB installed' || char(10) || '' || char(10) || '**Licence:** Free app, open source under MIT (the server part has its own licence). More cloud storage costs money.',
  'Toeverything', c.id, 'https://affine.pro/', NULL, NULL, NULL, 'affine',
  'vendor-deb', NULL, 'MIT', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'office'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'affine' OR id = 'affine');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'deb' FROM apps WHERE id = 'affine' AND slug = 'affine'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'affine');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'd01d122d9aa9c1b95f23ec1ce286297e', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/affine/59cd87aedbb01b520cc441d18d9fdd0c.png', 0 FROM apps WHERE id = 'affine' AND slug = 'affine'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'affine' AND type = 'icon');

-- ClickUp (vendor-appimage)

INSERT OR IGNORE INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en,
  developer_name, category_id, website_url, download_url, install_command, flatpak_id, app_center_id, install_source,
  packaged_by, license, is_verified, user_id)
SELECT 'clickup', 'clickup', 'ClickUp', 'Quản lý công việc và dự án của nhóm', 'Tasks and projects for your team',
  '**Điểm mạnh**' || char(10) || '' || char(10) || '- Giao việc, theo dõi tiến độ, bảng Kanban, lịch, tài liệu và trò chuyện nhóm trong một app' || char(10) || '- Gói miễn phí không giới hạn số người và số việc' || char(10) || '- Bản của hãng; App Center báo khi có bản mới' || char(10) || '' || char(10) || '**Cần biết**' || char(10) || '' || char(10) || '- Phải có tài khoản ClickUp; dữ liệu nằm trên máy chủ của ClickUp, cần mạng' || char(10) || '- Gói miễn phí chỉ có 60 MB cho tệp đính kèm và giới hạn nhiều tính năng; gói trả phí từ khoảng 9 USD/người/tháng (trả theo năm)' || char(10) || '- Đóng cửa sổ thì ClickUp vẫn chạy, biểu tượng nằm trên thanh tác vụ; muốn tắt hẳn thì bấm chuột phải vào biểu tượng ClickUp, chọn Quit' || char(10) || '- Mã nguồn đóng, giao diện tiếng Anh' || char(10) || '' || char(10) || '**Giấy phép:** App miễn phí, mã nguồn đóng. ClickUp có gói miễn phí; nhóm cần nhiều dung lượng và tính năng hơn thì trả phí.',
  '**Strengths**' || char(10) || '' || char(10) || '- Assign tasks, follow progress, Kanban boards, calendars, docs and team chat in one app' || char(10) || '- The free plan has no limit on people or tasks' || char(10) || '- The developer''s own build; the App Center tells you about new versions' || char(10) || '' || char(10) || '**Good to know**' || char(10) || '' || char(10) || '- Needs a ClickUp account; your data is on ClickUp''s servers, so it needs the internet' || char(10) || '- The free plan has only 60 MB for attachments and limits many features; paid plans start at about 9 USD per person a month (paid yearly)' || char(10) || '- Closing the window leaves ClickUp running in the system tray; to quit, right-click its icon there and choose Quit' || char(10) || '- Closed source, English interface' || char(10) || '' || char(10) || '**Licence:** Free app, closed source. ClickUp has a free plan; teams that need more storage and features pay.',
  'ClickUp', c.id, 'https://clickup.com/', NULL, NULL, NULL, 'clickup',
  'vendor-appimage', NULL, 'Miễn phí, mã nguồn đóng', 0, 'flathub-bot'
FROM categories c WHERE c.slug = 'office'
  AND NOT EXISTS (SELECT 1 FROM apps WHERE slug = 'clickup' OR id = 'clickup');

INSERT OR IGNORE INTO app_package_types (app_id, package_type)
SELECT id, 'appimage' FROM apps WHERE id = 'clickup' AND slug = 'clickup'
  AND user_id = 'flathub-bot' AND NOT EXISTS (SELECT 1 FROM app_package_types WHERE app_id = 'clickup');

INSERT OR IGNORE INTO app_media (id, app_id, type, image_url, sort_order)
SELECT 'a684098a91a774b76aa2b095988171ed', id, 'icon', 'https://apps-media.vietnamlinuxfamily.net/icons/clickup/e8a1f581bd3d5d90c0627e2c06a10678.png', 0 FROM apps WHERE id = 'clickup' AND slug = 'clickup'
  AND NOT EXISTS (SELECT 1 FROM app_media WHERE app_id = 'clickup' AND type = 'icon');
