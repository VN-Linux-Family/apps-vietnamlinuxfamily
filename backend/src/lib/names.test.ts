// Run: cd backend && yarn test
// The CaramOS App Center keeps the same cases for its copy of these rules.
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { nameKey, lookupKeys, installerKeys, groupKey, slugify, baseName } from './names.ts'

test('nameKey folds case, accents, spaces and punctuation', () => {
  assert.equal(nameKey('Microsoft Office'), 'microsoftoffice')
  assert.equal(nameKey('Notepad++'), 'notepad++')
  assert.equal(nameKey('Cốc Cốc'), 'coccoc')
  assert.equal(nameKey('Đồ hoạ'), 'dohoa')
  assert.equal(nameKey('7-Zip'), '7zip')
})

test('installer file names', () => {
  const cases: [string, string][] = [
    ['ZaloSetup-24.9.1.exe', 'zalo'],
    ['UniKeyNT.exe', 'unikeynt'],
    ['EVKey64.exe', 'evkey'],
    ['7z2408-x64.exe', '7z'],
    ['npp.8.6.4.Installer.x64.exe', 'npp'],
    ['Firefox Setup 133.0.exe', 'firefox'],
    ['vlc-3.0.21-win64.exe', 'vlc'],
    ['UltraViewer_setup_6.6_vi.exe', 'ultraviewer'],
    ['TeamViewer_Setup_x64.exe', 'teamviewer'],
    ['OfficeSetup.exe', 'office'],
    ['CocCocSetup.exe', 'coccoc'],
    ['GoogleDriveSetup.exe', 'googledrive'],
    ['idman642build25.exe', 'idman'],
    ['AcroRdrDC2300820360_en_US.exe', 'acrordrdc'],
    ['FoxitPDFReader20232_enu_Setup_Prom.exe', 'foxitpdfreader'],
    ['LibreOffice_24.2.0_Win_x86-64.msi', 'libreoffice'],
    ['OBS-Studio-30.0-Full-Installer-x64.exe', 'obsstudio'],
  ]
  for (const [file, key] of cases) {
    assert.ok(lookupKeys(file).includes(key), `${file} -> ${lookupKeys(file).join(', ')}`)
  }
})

test('longer keys come before shorter ones', () => {
  const keys = lookupKeys('Microsoft 365 Apps for business')
  assert.ok(keys.indexOf('microsoft365') < keys.indexOf('microsoft'))
  assert.equal(keys[0], 'microsoft365appsforbusiness')
})

test('a bare setup.exe gives no key; the product name still does', () => {
  assert.deepEqual(lookupKeys('setup.exe'), [])
  assert.deepEqual(installerKeys('setup.exe', 'Zalo'), ['zalo'])
  assert.equal(installerKeys('ZaloSetup-24.9.1.exe', 'Zalo')[0], 'zalo')
})

test('groupKey stops at the first version number', () => {
  assert.equal(groupKey('ZaloSetup-24.9.1.exe'), 'zalo')
  assert.equal(groupKey('ZaloSetup-24.10.0.exe'), 'zalo')
  assert.equal(groupKey('app2.exe'), 'app')
  assert.equal(groupKey('OpenKey64-v2.0.5.exe'), 'openkey')
  assert.equal(groupKey('Phần mềm Kế toán X 2.1'), 'phanmemketoanx')
  assert.equal(groupKey('7-Zip 24.08 (x64)'), '7zip')
})

test('slugify and baseName', () => {
  assert.equal(slugify('Notepad++'), 'notepad-plus-plus')
  assert.equal(slugify('Cốc Cốc'), 'coc-coc')
  assert.equal(slugify('Microsoft Office'), 'microsoft-office')
  assert.equal(baseName('C:\\Users\\a\\Downloads\\app2.exe'), 'app2.exe')
  assert.equal(baseName('/home/a/Tải về/app2.exe'), 'app2.exe')
})
