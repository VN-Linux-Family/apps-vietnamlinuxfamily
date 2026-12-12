// Run: cd frontend && npm test
// "Báo cáo app": the words for kinds, statuses and failures, the Moderation list's filters, a report's facts, and what
// the report form on an app page sends.
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { KINDS, STATUSES, actionLabel, kindLabel, reportFacts, reportsQuery, statusLabel, webReport } from './appReports.js'

test('the six kinds, in plain Vietnamese first', () => {
  assert.deepEqual(KINDS, ['install', 'broken', 'wrong_info', 'malware', 'copyright', 'other'])
  assert.deepEqual(KINDS.map(k => kindLabel(k, 'vi')), [
    'Không cài được / cập nhật hay gỡ bị lỗi',
    'Cài rồi nhưng không mở được hoặc chạy lỗi',
    'Thông tin sai (mô tả, giấy phép, nguồn cài, ảnh)',
    'Nghi có mã độc hoặc lừa đảo',
    'Vi phạm bản quyền hoặc nội dung không phù hợp',
    'Khác',
  ])
  assert.equal(kindLabel('malware', 'en'), 'Looks like malware or a scam')
  assert.equal(kindLabel('odd', 'vi'), 'odd')
})

test('the four statuses, in Vietnamese first', () => {
  assert.deepEqual(STATUSES, ['new', 'looking', 'fixed', 'wont_fix'])
  assert.deepEqual(STATUSES.map(s => statusLabel(s, 'vi')), ['Mới', 'Đang xem', 'Đã sửa', 'Không sửa được'])
  assert.deepEqual(STATUSES.map(s => statusLabel(s, 'en')), ['New', 'Looking at it', 'Fixed', 'Cannot fix'])
  assert.equal(statusLabel('odd', 'vi'), 'odd')
})

test('what failed', () => {
  assert.deepEqual(['install', 'update', 'remove', 'open'].map(a => actionLabel(a, 'vi')),
    ['Không cài được', 'Không cập nhật được', 'Không gỡ được', 'Không mở được'])
  assert.equal(actionLabel('install', 'en'), 'Did not install')
  assert.equal(actionLabel(null, 'vi'), '')
})

test('the filters go in the query only when set', () => {
  assert.equal(reportsQuery({}), '')
  assert.equal(reportsQuery({ status: 'new' }), '?status=new')
  assert.equal(reportsQuery({ status: '', app: '  zalo ' }), '?app=zalo')
  assert.equal(reportsQuery({ status: 'fixed', kind: 'malware', app: 'wps office' }), '?status=fixed&kind=malware&app=wps+office')
})

test('a report\'s facts in one line', () => {
  const r = { via: 'app-center', app_center: '1.4.0', caramos: '1.5.4.7', edition: 'cinnamon', language: 'vi', source: 'deb',
    free_disk_mb: 51712, account: 'Lan' }
  assert.equal(reportFacts(r, 'vi'), 'App Center 1.4.0 · CaramOS 1.5.4.7 Cinnamon · vi · cài từ deb · còn trống 50,5 GB · tài khoản Lan')
  assert.equal(reportFacts({ edition: 'xfce', free_disk_mb: 300 }, 'en'), 'Xfce · 300 MB free')
  assert.equal(reportFacts({ via: 'web', account: 'Lan' }, 'vi'), 'từ trang web · tài khoản Lan')
  assert.equal(reportFacts({}, 'vi'), '')
})

test('the report form sends the kind, the app and the note, nothing else', () => {
  const app = { id: 42, slug: 'zalo', name: 'Zalo', description: 'long text' }
  assert.deepEqual(webReport(app, 'wrong_info', '  Giấy phép ghi sai  '),
    { kind: 'wrong_info', app_id: 'zalo', app_name: 'Zalo', note: 'Giấy phép ghi sai' })
  assert.equal(webReport(app, 'other', 'x'.repeat(1200)).note.length, 1000)
})
