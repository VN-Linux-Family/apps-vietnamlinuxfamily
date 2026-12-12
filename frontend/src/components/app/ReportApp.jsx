// "Báo cáo app" on an app page (owner 2026-12-12): tell the CaramOS team an app does not install or open, its
// information is wrong, it looks like malware or a scam, or it breaks copyright. Signed in only (VNLF ID); nothing about
// the computer is sent from here: the App Center's own "Báo cáo app" attaches the logs. Never public: only the team
// reads it, and the person sees the status and the reply here (and in the App Center, signed in to the same account).
import { useEffect, useState } from 'react'
import { useLocale } from '../../i18n/useLocale.jsx'
import { useAuth } from '../../hooks/useAuth.jsx'
import { api, signIn } from '../../lib/api'
import { tr, roughTime } from '../../lib/alt'
import { KINDS, MAX_NOTE, kindLabel, statusLabel, webReport } from '../../lib/appReports.js'
import { IconFlag } from '../icons'
import './ReportApp.css'

export default function ReportApp({ app }) {
  const { locale } = useLocale()
  const { isLoggedIn } = useAuth()
  const [open, setOpen] = useState(false)
  const [kind, setKind] = useState('')
  const [note, setNote] = useState('')
  const [sending, setSending] = useState(false)
  const [sent, setSent] = useState(false)
  const [error, setError] = useState('')
  const [mine, setMine] = useState([])

  useEffect(() => {
    if (!isLoggedIn) return
    api.myAppReports().then(r => setMine((r.reports || []).filter(x => x.app_id === app.slug))).catch(() => {})
  }, [isLoggedIn, app.slug, sent])

  const start = () => (isLoggedIn ? setOpen(true) : signIn())
  const send = async (event) => {
    event.preventDefault()
    if (!kind || sending) return
    setSending(true)
    setError('')
    try {
      await api.sendAppReport(webReport(app, kind, note))
      setSent(true)
      setOpen(false)
      setKind('')
      setNote('')
    } catch (err) {
      setError(err.status === 429
        ? tr(locale, 'Hôm nay bạn đã gửi nhiều báo cáo rồi. Mai gửi tiếp nhé.', 'You sent many reports today. Try again tomorrow.')
        : tr(locale, 'Chưa gửi được, thử lại sau nhé.', 'Could not send it; try again later.'))
    } finally {
      setSending(false)
    }
  }

  return (
    <div className="report-app">
      {!open && (
        <button type="button" className="report-app-open" onClick={start}>
          <IconFlag /> {tr(locale, 'Báo cáo app', 'Report this app')}
        </button>
      )}
      {sent && !open && <p className="report-app-done" role="status">{tr(locale, 'Đã gửi cho nhóm CaramOS. Cảm ơn bạn!', 'Sent to the CaramOS team. Thank you!')}</p>}
      {open && (
        <form className="card report-app-form" onSubmit={send}>
          <h3>{tr(locale, `Báo cáo ${app.name}`, `Report ${app.name}`)}</h3>
          <fieldset>
            <legend>{tr(locale, 'Vấn đề là gì?', 'What is wrong?')}</legend>
            {KINDS.map(k => (
              <label key={k} className="report-app-kind">
                <input type="radio" name="report-kind" value={k} checked={kind === k} onChange={() => setKind(k)} />
                {kindLabel(k, locale)}
              </label>
            ))}
          </fieldset>
          {(kind === 'install' || kind === 'broken') && (
            <p className="text-muted report-app-hint">
              {tr(locale, 'Gửi từ App Center (nút "Báo cáo app" trên trang của app) thì báo cáo có kèm nhật ký cài đặt, nhóm sửa nhanh hơn.',
                'Sent from the App Center ("Report this app" on the app\'s page), the report carries the install log, so the team fixes it sooner.')}
            </p>
          )}
          <label className="report-app-note">
            {tr(locale, 'Ghi chú', 'Note')}
            <textarea className="input" rows={4} maxLength={MAX_NOTE} value={note} onChange={e => setNote(e.target.value)}
              placeholder={tr(locale, 'Bạn thấy gì, ở đâu? Có link hay ảnh thì dán vào đây.', 'What did you see, where? Paste links here.')} />
          </label>
          <p className="text-muted report-app-hint">
            {tr(locale, 'Chỉ nhóm CaramOS đọc báo cáo này. Câu trả lời hiện ở đây và trong App Center khi bạn đăng nhập.',
              'Only the CaramOS team reads it. The answer shows here, and in the App Center signed in.')}
          </p>
          {error && <p className="alt-notice" role="alert">{error}</p>}
          <div className="report-app-buttons">
            <button type="submit" className="btn btn-primary btn-sm" disabled={!kind || sending}>
              {sending ? tr(locale, 'Đang gửi…', 'Sending…') : tr(locale, 'Gửi', 'Send')}
            </button>
            <button type="button" className="btn btn-secondary btn-sm" onClick={() => { setOpen(false); setError('') }}>
              {tr(locale, 'Hủy', 'Cancel')}
            </button>
          </div>
        </form>
      )}
      {mine.length > 0 && <p className="text-muted report-app-mine-title">{tr(locale, 'Bạn đã báo cáo app này:', 'Your reports on this app:')}</p>}
      {mine.length > 0 && (
        <ul className="report-app-mine">
          {mine.map(r => (
            <li key={r.id}>
              <span>{kindLabel(r.kind, locale)}</span>
              <span className="text-muted"> · {statusLabel(r.status, locale)} · {roughTime(r.created_at, locale)}</span>
              {r.reply && <p className="report-app-reply">{tr(locale, 'Nhóm CaramOS: ', 'The CaramOS team: ')}{r.reply}</p>}
            </li>
          ))}
        </ul>
      )}
    </div>
  )
}
