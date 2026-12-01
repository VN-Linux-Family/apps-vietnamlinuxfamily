// Hand-made changes applied to the old list (legacy-alternatives.js) when make-seed.mjs builds
// migrations/0003_alternatives_seed.sql. After the seed, the community edits the list on the site.

// Entries of the old list that are another name of an entry: other name -> main name.
// Their apps are joined; the other name stays as a name of the main one.
export const MERGE = {
  'Photoshop': 'Adobe Photoshop',
  'Lightroom': 'Adobe Lightroom',
  'Illustrator': 'Adobe Illustrator',
  'InDesign': 'Adobe InDesign',
  'After Effects': 'Adobe After Effects',
  'Premiere Pro': 'Adobe Premiere Pro',
  'Adobe Premiere': 'Adobe Premiere Pro',
  'Paint': 'Microsoft Paint',
  'MS Paint': 'Microsoft Paint',
  'Visio': 'Microsoft Visio',
  'Word': 'Microsoft Word',
  'Excel': 'Microsoft Excel',
  'PowerPoint': 'Microsoft PowerPoint',
  'Outlook': 'Microsoft Outlook',
  'Chrome': 'Google Chrome',
  'Edge': 'Microsoft Edge',
  'Teams': 'Microsoft Teams',
  'Messenger': 'Facebook Messenger',
  'IDM': 'Internet Download Manager',
  'VS Code': 'Visual Studio Code',
  'Windows Explorer': 'File Explorer',
  'Search Everything': 'Everything',
  'ChatGPT Desktop': 'ChatGPT',
  'Media Player Classic': 'MPC-HC',
  'YouTube Desktop': 'YouTube',
  'TeX': 'LaTeX',
}

// Left out: Intuit Mint closed in 2024, and the name reads as Linux Mint.
export const DROP = ['Mint']

// More names people use, shown on the page.
export const OTHER_NAMES = {
  'Microsoft Office': ['Office', 'Microsoft 365', 'Office 365', 'Office 2010', 'Office 2013', 'Office 2016', 'Office 2019', 'Office 2021', 'Office 2024'],
  'Microsoft Word': ['WINWORD'],
  'VLC': ['VLC media player'],
  'Firefox': ['Mozilla Firefox'],
  'Foxit Reader': ['Foxit PDF Reader'],
  'Adobe Acrobat': ['Acrobat', 'Adobe Acrobat Pro'],
  'Acrobat Reader': ['Adobe Acrobat Reader', 'Adobe Reader', 'Adobe Acrobat Reader DC'],
  'Zoom': ['Zoom Workplace', 'Zoom Meetings'],
  'Microsoft Teams': ['MS Teams'],
  'AutoCAD': ['Autodesk AutoCAD'],
  'Visual Studio Code': ['VSCode'],
  'Telegram': ['Telegram Desktop'],
}

// Starts of installer file names that do not contain the software's name. Not shown on the page;
// they only let a CaramOS computer recognise the installer.
export const INSTALLER_NAMES = {
  'Notepad++': ['npp'],
  '7-Zip': ['7z'],
  'Internet Download Manager': ['idman'],
  'Acrobat Reader': ['AcroRdrDC', 'AcroRdr'],
  'Visual Studio Code': ['VSCodeUser'],
}

// Who makes it, shown under the name.
export const VENDORS = {
  Adobe: ['Adobe Photoshop', 'Adobe Lightroom', 'Adobe Illustrator', 'Adobe InDesign', 'Adobe After Effects', 'Adobe Premiere Pro', 'Adobe Audition', 'Adobe Acrobat', 'Acrobat Reader', 'Adobe Scan'],
  Microsoft: ['Microsoft Office', 'Microsoft Word', 'Microsoft Excel', 'Microsoft PowerPoint', 'Microsoft Outlook', 'Microsoft Edge', 'Microsoft Teams', 'Microsoft Visio', 'Microsoft Paint', 'Microsoft To Do', 'OneNote', 'OneDrive', 'Publisher', 'Visual Studio', 'Visual Studio Code', 'Windows Media Player', 'Windows Movie Maker', 'Windows Photo Viewer', 'Windows Camera', 'Windows Backup', 'Windows Defender', 'Windows Terminal', 'Windows Dictation', 'Windows Emoji Picker', 'PowerShell', 'Notepad', 'Calculator', 'Task Manager', 'File Explorer', 'Disk Cleanup', 'Hyper-V', 'Remote Desktop', 'Snipping Tool', 'Sticky Notes', 'Internet Explorer', 'Skype', 'Xbox Cloud Gaming'],
  Google: ['Google Chrome', 'Google Docs', 'Google Drive', 'Google Photos', 'Google Keep', 'Google Meet', 'Google Translate', 'Google Authenticator', 'Gmail', 'YouTube', 'YouTube Music', 'Picasa', 'Nearby Share'],
  Apple: ['iTunes', 'Apple Music', 'Apple Podcasts', 'Apple Notes', 'Apple Photos', 'Final Cut Pro', 'iMovie', 'Logic Pro', 'GarageBand', 'Safari', 'Finder', 'Time Machine', 'AirDrop', 'iCloud'],
  Autodesk: ['AutoCAD', '3ds Max', 'Maya', 'Fusion 360'],
  Meta: ['WhatsApp', 'Facebook Messenger'],
  RARLAB: ['WinRAR'],
  Corel: ['CorelDRAW'],
  Trimble: ['SketchUp'],
  'Dassault Systèmes': ['SolidWorks'],
  Valve: ['Steam'],
  Tencent: ['WeChat'],
  Tonec: ['Internet Download Manager'],
  Foxit: ['Foxit Reader'],
  Piriform: ['CCleaner'],
  TeamViewer: ['TeamViewer'],
  'Zoom Communications': ['Zoom'],
  OpenAI: ['ChatGPT'],
}

// Software that people in Vietnam use and the old list did not have. apps are site app ids or slugs.
export const ADDED = [
  { name: 'UniKey', category: 'utility', names: ['UniKeyNT', 'Unikey Toolkit'], apps: ['fcitx5-lotus', 'org.fcitx.Fcitx5'] },
  { name: 'EVKey', category: 'utility', apps: ['fcitx5-lotus', 'org.fcitx.Fcitx5'] },
  { name: 'OpenKey', category: 'utility', apps: ['fcitx5-lotus', 'org.fcitx.Fcitx5'] },
  { name: 'Vietkey', category: 'utility', apps: ['fcitx5-lotus', 'org.fcitx.Fcitx5'] },
  { name: 'GoTiengViet', category: 'utility', names: ['Gõ Tiếng Việt'], apps: ['fcitx5-lotus', 'org.fcitx.Fcitx5'] },
  { name: 'Cốc Cốc', vendor: 'Cốc Cốc', category: 'network', names: ['Coc Coc Browser'], apps: ['org.mozilla.firefox', 'com.google.Chrome', 'org.chromium.Chromium', 'com.brave.Browser'] },
  { name: 'UltraViewer', vendor: 'DucFabulous', category: 'network', apps: ['com.rustdesk.RustDesk', 'com.anydesk.Anydesk'] },
  { name: 'Zalo', vendor: 'VNG', category: 'network', names: ['Zalo PC'], apps: [] },
  { name: 'PhotoScape', vendor: 'MOOII Tech', category: 'graphics', names: ['PhotoScape X'], apps: ['com.github.PintaProject.Pinta', 'io.photoflare.photoflare', 'org.gimp.GIMP'] },
  { name: 'ProShow Producer', vendor: 'Photodex', category: 'audiovideo', names: ['ProShow Gold', 'ProShow'], apps: ['org.kde.kdenlive', 'org.shotcut.Shotcut', 'org.openshot.OpenShot'] },
  { name: 'MathType', vendor: 'Wiris', category: 'office', apps: ['org.libreoffice.LibreOffice', 'org.texstudio.TeXstudio'] },
  { name: "The Geometer's Sketchpad", category: 'education', names: ["Geometer's Sketchpad", 'GSP'], apps: ['org.geogebra.GeoGebra'] },
  { name: 'Cabri', category: 'education', names: ['Cabri Geometry', 'Cabri 3D'], apps: ['org.geogebra.GeoGebra'] },
  { name: 'TypingMaster', category: 'education', names: ['Typing Master'], apps: ['org.kde.ktouch'] },
  { name: 'Scratch', vendor: 'MIT', category: 'education', names: ['Scratch Desktop'], apps: ['edu.mit.Scratch', 'org.turbowarp.TurboWarp'] },
  { name: 'UltraISO', vendor: 'EZB Systems', category: 'system', apps: ['io.gitlab.adhami3310.Impression', 'org.fedoraproject.MediaWriter', 'com.system76.Popsicle'] },
]

// Apps the old list missed, put first: the official Linux version of the software.
export const MORE_APPS = {
  'Spotify': ['com.spotify.Client'],
  'Postman': ['com.getpostman.Postman'],
  'Microsoft Teams': ['com.github.IsmaelMartinez.teams_for_linux'],
}

// The Linux version of that same software, shown first as "Has a Linux version".
// Reviewed by hand from make-seed.mjs --suggest-same; unofficial clients and apps that only share
// the name (Sticky Notes, Calculator) are left out.
export const SAME = {
  'VLC': ['org.videolan.VLC'],
  'OBS Studio': ['com.obsproject.Studio'],
  'Audacity': ['org.audacityteam.Audacity'],
  'Reaper': ['fm.reaper.Reaper'],
  'HandBrake': ['fr.handbrake.ghb'],
  'MakeMKV': ['com.makemkv.MakeMKV'],
  'LosslessCut': ['no.mifi.losslesscut'],
  'MKVToolNix': ['org.bunkus.mkvtoolnix-gui'],
  'Plex': ['tv.plex.PlexDesktop'],
  'Kodi': ['tv.kodi.Kodi'],
  'Jellyfin': ['org.jellyfin.JellyfinDesktop', 'org.jellyfin.JellyfinServer'],
  'Spotify': ['com.spotify.Client'],
  'Zoom': ['us.zoom.Zoom'],
  'GIMP': ['org.gimp.GIMP'],
  'Krita': ['org.kde.krita'],
  'XnView': ['com.xnview.XnViewMP'],
  'Blender': ['org.blender.Blender'],
  'Sweet Home 3D': ['com.sweethome3d.Sweethome3d'],
  'Cura': ['com.ultimaker.cura'],
  'PrusaSlicer': ['com.prusa3d.PrusaSlicer'],
  'BambuStudio': ['com.bambulab.BambuStudio'],
  'draw.io': ['com.jgraph.drawio.desktop'],
  'WPS Office': ['com.wps.Office', 'cn.wps.wps_365'],
  'LibreOffice': ['org.libreoffice.LibreOffice'],
  'Todoist': ['com.todoist.Todoist'],
  'TickTick': ['com.ticktick.TickTick'],
  'calibre': ['com.calibre_ebook.calibre'],
  'XMind': ['net.xmind.XMind'],
  'Typora': ['io.typora.Typora'],
  'Mark Text': ['com.github.marktext.marktext'],
  'FocusWriter': ['org.gottcode.FocusWriter'],
  'Google Chrome': ['com.google.Chrome'],
  'Microsoft Edge': ['com.microsoft.Edge'],
  'Opera': ['com.opera.Opera'],
  'Vivaldi': ['com.vivaldi.Vivaldi'],
  'Brave': ['com.brave.Browser'],
  'Firefox': ['org.mozilla.firefox'],
  'Slack': ['com.slack.Slack'],
  'Discord': ['com.discordapp.Discord'],
  'Telegram': ['org.telegram.desktop'],
  'Signal': ['org.signal.Signal'],
  'Viber': ['com.viber.Viber'],
  'WeChat': ['com.tencent.WeChat'],
  'Rocket.Chat': ['chat.rocket.RocketChat'],
  'Thunderbird': ['org.mozilla.Thunderbird'],
  'qBittorrent': ['org.qbittorrent.qBittorrent'],
  'JDownloader': ['org.jdownloader.JDownloader'],
  'FileZilla': ['org.filezillaproject.Filezilla'],
  'AnyDesk': ['com.anydesk.Anydesk'],
  'Parsec': ['com.parsecgaming.parsec'],
  'RustDesk': ['com.rustdesk.RustDesk'],
  'Visual Studio Code': ['com.visualstudio.code'],
  'Sublime Text': ['com.sublimehq.SublimeText'],
  'Android Studio': ['com.google.AndroidStudio'],
  'Eclipse': ['org.eclipse.Java'],
  'Arduino IDE': ['cc.arduino.arduinoide'],
  'PuTTY': ['uk.org.greenend.chiark.sgtatham.putty'],
  'DBeaver': ['io.dbeaver.DBeaverCommunity'],
  'Wireshark': ['org.wireshark.Wireshark'],
  'Vim': ['org.vim.Vim'],
  'Neovim': ['io.neovim.nvim'],
  'PowerISO': ['com.poweriso.PowerISO'],
  'FurMark': ['com.geeks3d.furmark'],
  '1Password': ['com.onepassword.OnePassword'],
  'Bitwarden': ['com.bitwarden.desktop'],
  'Surfshark': ['com.surfshark.Surfshark'],
  'Mozilla VPN': ['org.mozilla.vpn'],
  'Steam': ['com.valvesoftware.Steam'],
  'RetroArch': ['org.libretro.RetroArch'],
  'Moonlight': ['com.moonlight_stream.Moonlight'],
  'Minecraft Launcher': ['com.mojang.Minecraft'],
  'Wine': ['org.winehq.Wine'],
  'PlayOnLinux': ['com.playonlinux.PlayOnLinux4'],
  'Dropbox': ['com.dropbox.Client'],
  'FreeFileSync': ['org.freefilesync.FreeFileSync'],
  'Anki': ['net.ankiweb.Anki'],
  'Angry IP Scanner': ['org.angryip.ipscan'],
  'Nmap': ['org.nmap.Zenmap'],
  'IntelliJ IDEA': ['com.jetbrains.IntelliJ-IDEA-Community'],
  'PyCharm': ['com.jetbrains.PyCharm-Professional'],
  'Postman': ['com.getpostman.Postman'],
  'Scratch': ['edu.mit.Scratch'],
}

// Category slugs of the old list that differ from the site's categories.
export const CATEGORY = { 'developer-tools': 'development', games: 'game' }
