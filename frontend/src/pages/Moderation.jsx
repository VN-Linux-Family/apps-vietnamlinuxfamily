import { useCallback, useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { useLocale } from '../i18n/useLocale.jsx'
import { useAuth } from '../hooks/useAuth.jsx'
import { api } from '../lib/api'
import { roughTime, tr } from '../lib/alt'
import { KINDS, STATUSES, actionLabel, kindLabel, reportFacts, statusLabel } from '../lib/appReports.js'
import { Loading } from '../components/alt/parts'
import { SignInNow } from '../components/SignIn'
import './Alternatives.css'

const TABS = ['apps', 'comments', 'reports', 'requests', 'software', 'notes', 'uses']

export default function Moderation() {
  const { locale } = useLocale()
  const { user, isLoggedIn } = useAuth()
  const [queue, setQueue] = useState(null)
  const [tab, setTab] = useState('apps')
  const [error, setError] = useState('')
  // The new app reports, for the tab's count; the tab loads its own list.
  const [newReports, setNewReports] = useState(null)
  const allowed = user?.role === 'admin' || user?.role === 'moderator'

  const load = useCallback(() => {
    api.getModerationQueue().then(setQueue).catch(() => setError(tr(locale, 'Chưa tải được hàng chờ.', 'Could not load the queue.')))
    api.getAppReports({ status: 'new' }).then(r => setNewReports(r.counts.new)).catch(() => setNewReports(null))
  }, [locale])
  useEffect(() => { if (allowed) load() }, [allowed, load])

  // Needs an account: straight to VNLF ID, back here.
  if (!isLoggedIn) return <SignInNow />
  if (!allowed) {
    return (
      <div className="alts container sw-page">
        <h1 className="sw-title">{tr(locale, 'Kiểm duyệt', 'Moderation')}</h1>
        <p>{tr(locale, 'Trang này dành cho người kiểm duyệt.', 'This page is for moderators.')}</p>
      </div>
    )
  }

  const act = async (kind, id, data) => {
    setError('')
    try {
      await api.moderate(kind, id, data)
      load()
    } catch (err) {
      setError(err.error || tr(locale, 'Chưa làm được, thử lại.', 'That did not work; try again.'))
    }
  }

  const labels = {
    apps: tr(locale, 'Nhờ tìm app', 'App requests'),
    comments: tr(locale, 'Bình luận bị báo cáo', 'Reported comments'),
    requests: tr(locale, 'Bộ cài Windows', 'Windows installers'),
    software: tr(locale, 'Phần mềm đề xuất', 'Proposed programs'),
    notes: tr(locale, 'Ghi chú', 'Notes'),
    uses: tr(locale, '“Dùng để làm gì”', '“Used for”'),
    reports: tr(locale, 'Báo cáo app', 'App reports'),
  }
  const countOf = (t) => (t === 'reports' ? newReports ?? '…' : queue ? queue[t].length : '…')

  return (
    <div className="alts container mod-page">
      <h1 className="sw-title">{tr(locale, 'Kiểm duyệt', 'Moderation')}</h1>
      <p className="alts-lead">
        {tr(locale,
          'Tên app nhờ tìm và bình luận hiện công khai ngay. Tên file bộ cài, phần mềm đề xuất và ghi chú chỉ hiện sau khi được duyệt. Ẩn những gì có tên người, tên công ty nội bộ, quảng cáo hay lời lẽ không hay.',
          'App names people ask for and comments show at once. Installer file names, proposed programs and notes show only once approved. Hide anything with personal or internal company names, ads or rude words.')}
      </p>
      <div className="mod-tabs" role="tablist">
        {TABS.map(t => (
          <button key={t} type="button" role="tab" aria-selected={tab === t} className="mod-tab" onClick={() => setTab(t)}>
            {labels[t]} <span className="mod-count">{countOf(t)}</span>
          </button>
        ))}
      </div>
      {error && <p className="alt-notice" role="alert">{error}</p>}
      {tab === 'reports' && <AppReports onChanged={load} />}
      {tab !== 'reports' && !queue && !error && <Loading />}
      {tab !== 'reports' && queue && queue[tab].length === 0 && <p className="alt-muted sw-empty">{tr(locale, 'Không còn gì chờ duyệt.', 'Nothing waiting.')}</p>}
      {tab !== 'reports' && queue && (
        <ol className="mod-list">
          {tab === 'apps' && queue.apps.map(r => <AppRequestItem key={r.id} item={r} act={act} />)}
          {tab === 'comments' && queue.comments.map(m => (
            <li key={m.id} className="mod-item">
              <p className="mod-text help-comment-text">{m.content}</p>
              <p className="alt-muted">
                {m.written_by} · <Link to={`/community-help/${m.request_id}`}>{m.request_name}</Link> · {roughTime(m.created_at, locale)}
              </p>
              <p className="alt-muted">
                {tr(locale, `${m.report_count} người báo cáo`, m.report_count === 1 ? '1 report' : `${m.report_count} reports`)}
                {m.status === 'held' && tr(locale, ', đang tạm ẩn', ', off the page for now')}
              </p>
              <Decide approveLabel={tr(locale, 'Giữ lại', 'Keep')} onApprove={() => act('comments', m.id, { action: 'keep' })}
                onHide={() => act('comments', m.id, { action: 'hide' })} />
            </li>
          ))}
          {tab === 'requests' && queue.requests.map(r => <RequestItem key={r.id} item={r} act={act} />)}
          {tab === 'software' && queue.software.map(s => <SoftwareItem key={s.id} item={s} act={act} />)}
          {tab === 'notes' && queue.notes.map(n => (
            <li key={n.id} className="mod-item">
              <p className="mod-text">{n.content}</p>
              <p className="alt-muted">
                {n.written_by} · {n.app_name} {tr(locale, 'thay', 'for')} <Link to={`/alternatives/${n.software_slug}`}>{n.software_name}</Link> · {roughTime(n.created_at, locale)}
              </p>
              <Decide onApprove={() => act('notes', n.id, { action: 'approve' })} onHide={() => act('notes', n.id, { action: 'hide' })} />
            </li>
          ))}
          {tab === 'uses' && queue.uses.map(u => (
            <li key={u.id} className="mod-item">
              <p className="mod-text">{u.content}</p>
              <p className="alt-muted">{tr(locale, 'Cho: ', 'For: ')}{u.request_name} · {roughTime(u.created_at, locale)}</p>
              <Decide onApprove={() => act('uses', u.id, { action: 'approve' })} onHide={() => act('uses', u.id, { action: 'hide' })} />
            </li>
          ))}
        </ol>
      )}
    </div>
  )
}

function Decide({ onApprove, onHide, approveLabel }) {
  const { locale } = useLocale()
  return (
    <div className="mod-actions">
      <button type="button" className="btn btn-primary btn-sm" onClick={onApprove}>{approveLabel || tr(locale, 'Duyệt', 'Approve')}</button>
      <button type="button" className="btn btn-secondary btn-sm" onClick={onHide}>{tr(locale, 'Ẩn', 'Hide')}</button>
    </div>
  )
}

function RequestItem({ item, act }) {
  const { locale } = useLocale()
  const [product, setProduct] = useState(item.product_name || '')
  const [vendor, setVendor] = useState(item.vendor || '')
  const [link, setLink] = useState('')
  return (
    <li className="mod-item">
      <p className="mod-file help-file">{item.file_name}</p>
      <p className="alt-muted">
        {tr(locale, `${item.ask_count} máy hỏi · lần đầu ${roughTime(item.first_asked_at, locale).toLowerCase()}`, `${item.ask_count} asked · first ${roughTime(item.first_asked_at, locale).toLowerCase()}`)}
      </p>
      <div className="propose-two">
        <div className="input-group">
          <label>{tr(locale, 'Tên sản phẩm (sửa được trước khi duyệt)', 'Product name (can be corrected)')}</label>
          <input className="input" value={product} onChange={e => setProduct(e.target.value)} maxLength={120} />
        </div>
        <div className="input-group">
          <label>{tr(locale, 'Hãng', 'Company')}</label>
          <input className="input" value={vendor} onChange={e => setVendor(e.target.value)} maxLength={120} />
        </div>
      </div>
      <Decide
        approveLabel={tr(locale, 'Duyệt, cho hiện', 'Approve and show')}
        onApprove={() => act('requests', item.id, { action: 'approve', product_name: product, vendor })}
        onHide={() => act('requests', item.id, { action: 'hide' })}
      />
      <div className="mod-link">
        <label className="alt-muted" htmlFor={`link-${item.id}`}>{tr(locale, 'Hoặc đây là phần mềm đã có, địa chỉ trang:', 'Or it is a listed program, page address:')}</label>
        <input id={`link-${item.id}`} className="input" value={link} onChange={e => setLink(e.target.value)} placeholder={tr(locale, "ví dụ: microsoft-office", "e.g. microsoft-office")} />
        <button type="button" className="btn btn-secondary btn-sm" disabled={!link.trim()}
          onClick={() => act('requests', item.id, { action: 'link', software_slug: link.trim().replace(/^.*\/alternatives\//, ''), product_name: product, vendor })}>
          {tr(locale, 'Gộp vào', 'Link to it')}
        </button>
      </div>
    </li>
  )
}

// An app a CaramOS computer looked for in the App Center. A new name is approved first (it then shows
// on the help page as being looked for); then it is answered: the app's page on this site, or "no
// Linux version". The App Center of the computers that asked shows the answer, with an Install button.
function AppRequestItem({ item, act }) {
  const { locale } = useLocale()
  const [name, setName] = useState(item.name || '')
  const [app, setApp] = useState('')
  const pending = item.status === 'pending'
  return (
    <li className="mod-item">
      <p className="mod-file">{item.name}</p>
      <p className="alt-muted">
        {pending ? tr(locale, 'Tên mới, chưa hiện công khai', 'New name, not public yet') : tr(locale, 'Đang tìm', 'Being looked for')}
        {' · '}{tr(locale, `${item.ask_count} máy hỏi · lần đầu ${roughTime(item.first_asked_at, locale).toLowerCase()}`, `${item.ask_count} asked · first ${roughTime(item.first_asked_at, locale).toLowerCase()}`)}
      </p>
      {item.notes && <p className="mod-text">{item.notes}</p>}
      {!pending && item.suggested?.length > 0 && (
        <div className="mod-link">
          <span className="alt-muted">{tr(locale, 'Thành viên gợi ý:', 'Members suggested:')}</span>
          {item.suggested.map(app => (
            <button key={app.slug} type="button" className="btn btn-secondary btn-sm"
              onClick={() => act('requests', item.id, { action: 'found', app_slug: app.slug, product_name: name })}>
              {tr(locale, `Đã có: ${app.name}`, `Found: ${app.name}`)}{app.votes > 1 ? ` (${app.votes})` : ''}
            </button>
          ))}
        </div>
      )}
      <div className="input-group">
        <label htmlFor={`name-${item.id}`}>{tr(locale, 'Tên app (sửa được)', 'App name (can be corrected)')}</label>
        <input id={`name-${item.id}`} className="input" value={name} onChange={e => setName(e.target.value)} maxLength={120} />
      </div>
      {pending && (
        <Decide
          approveLabel={tr(locale, 'Duyệt: đang tìm', 'Approve: being looked for')}
          onApprove={() => act('requests', item.id, { action: 'approve', product_name: name })}
          onHide={() => act('requests', item.id, { action: 'hide' })}
        />
      )}
      <div className="mod-link">
        <label className="alt-muted" htmlFor={`app-${item.id}`}>{tr(locale, 'Đã có: địa chỉ trang app trên trang này', 'Found: the app’s page on this site')}</label>
        <input id={`app-${item.id}`} className="input" value={app} onChange={e => setApp(e.target.value)} placeholder="https://apps.vietnamlinuxfamily.net/app/…" />
        <button type="button" className="btn btn-primary btn-sm" disabled={!app.trim()}
          onClick={() => act('requests', item.id, { action: 'found', app_slug: app.trim(), product_name: name })}>
          {tr(locale, 'Đã có', 'Found')}
        </button>
        <button type="button" className="btn btn-secondary btn-sm"
          onClick={() => act('requests', item.id, { action: 'no_linux', product_name: name })}>
          {tr(locale, 'Chưa có bản Linux', 'No Linux version')}
        </button>
        {!pending && (
          <button type="button" className="btn btn-secondary btn-sm" onClick={() => act('requests', item.id, { action: 'hide' })}>
            {tr(locale, 'Ẩn', 'Hide')}
          </button>
        )}
      </div>
    </li>
  )
}

function SoftwareItem({ item, act }) {
  const { locale } = useLocale()
  const [name, setName] = useState(item.name)
  return (
    <li className="mod-item">
      <div className="input-group">
        <label>{tr(locale, 'Tên (sửa được trước khi duyệt)', 'Name (can be corrected)')}</label>
        <input className="input" value={name} onChange={e => setName(e.target.value)} maxLength={80} />
      </div>
      <p className="alt-muted">
        {[item.vendor, item.category_slug].filter(Boolean).join(' · ')}
        {item.names.length > 0 && <> · {tr(locale, 'tên khác: ', 'other names: ')}{item.names.join(', ')}</>}
      </p>
      <p className="alt-muted">
        {tr(locale, 'Đề xuất bởi ', 'Proposed by ')}{item.created_by || '—'} · {roughTime(item.created_at, locale)}
        {item.apps.length > 0 && <> · {tr(locale, 'app: ', 'apps: ')}{item.apps.join(', ')}</>}
      </p>
      <Link to={`/alternatives/${item.slug}`} className="alt-muted">{tr(locale, 'Xem trang', 'See page')}</Link>
      <Decide onApprove={() => act('software', item.id, { action: 'approve', name })} onHide={() => act('software', item.id, { action: 'hide' })} />
    </li>
  )
}

// "Báo cáo app": reports about an app from the CaramOS App Center (with the end of the installer's log or of what the
// app printed, personal data taken out on the computer) and from the form on the app pages here. Malware and scams
// first, then newest; the person who sent one sees the status and the reply (App Center "Nhờ tìm app" page, the app page
// here).
function AppReports({ onChanged }) {
  const { locale } = useLocale()
  const [status, setStatus] = useState('new')
  const [kind, setKind] = useState('')
  const [app, setApp] = useState('')
  const [data, setData] = useState(null)
  const [error, setError] = useState('')

  const load = useCallback(() => {
    setError('')
    api.getAppReports({ status, kind, app }).then(setData)
      .catch(() => setError(tr(locale, 'Chưa tải được danh sách báo cáo.', 'Could not load the reports.')))
  }, [status, kind, app, locale])
  useEffect(() => {
    const timer = setTimeout(load, 250)
    return () => clearTimeout(timer)
  }, [load])

  return (
    <div className="mod-reports">
      <div className="mod-link">
        <label className="alt-muted" htmlFor="report-status">{tr(locale, 'Trạng thái', 'Status')}</label>
        <select id="report-status" className="input" value={status} onChange={e => setStatus(e.target.value)}>
          {STATUSES.map(s => (
            <option key={s} value={s}>{statusLabel(s, locale)}{data ? ` (${data.counts[s]})` : ''}</option>
          ))}
          <option value="">{tr(locale, 'Tất cả', 'All')}</option>
        </select>
        <label className="alt-muted" htmlFor="report-kind">{tr(locale, 'Loại', 'Kind')}</label>
        <select id="report-kind" className="input" value={kind} onChange={e => setKind(e.target.value)}>
          <option value="">{tr(locale, 'Tất cả', 'All')}</option>
          {KINDS.map(k => (
            <option key={k} value={k}>{kindLabel(k, locale)}{data ? ` (${data.kinds[k]})` : ''}</option>
          ))}
        </select>
        <input className="input" value={app} onChange={e => setApp(e.target.value)} maxLength={100}
          placeholder={tr(locale, 'Lọc theo app, ví dụ: zalo', 'Filter by app, e.g. zalo')} aria-label={tr(locale, 'Lọc theo app', 'Filter by app')} />
      </div>
      {error && <p className="alt-notice" role="alert">{error}</p>}
      {!data && !error && <Loading />}
      {data && data.reports.length === 0 && <p className="alt-muted sw-empty">{tr(locale, 'Không có báo cáo nào.', 'No reports.')}</p>}
      {data && (
        <ol className="mod-list">
          {data.reports.map(r => <AppReportItem key={r.id} item={r} onSaved={() => { load(); onChanged() }} />)}
        </ol>
      )}
    </div>
  )
}

function AppReportItem({ item, onSaved }) {
  const { locale } = useLocale()
  const [status, setStatus] = useState(item.status)
  const [reply, setReply] = useState(item.reply || '')
  const [log, setLog] = useState(null)
  const [error, setError] = useState('')
  const [saved, setSaved] = useState(false)
  const changed = status !== item.status || reply.trim() !== (item.reply || '')

  const showLog = () => {
    setError('')
    api.getAppReport(item.id).then(r => setLog(r.report.log || ''))
      .catch(() => setError(tr(locale, 'Chưa tải được log.', 'Could not load the log.')))
  }
  const save = async () => {
    setError('')
    try {
      await api.answerAppReport(item.id, { status, reply })
      setSaved(true)
      onSaved()
    } catch (err) {
      setError(err.error || tr(locale, 'Chưa lưu được, thử lại.', 'Could not save; try again.'))
    }
  }

  return (
    <li className={item.kind === 'malware' ? 'mod-item mod-urgent' : 'mod-item'}>
      <p className="mod-file">{item.app_name || item.app_id} <span className="alt-muted">({item.app_id})</span></p>
      <p className={item.kind === 'malware' ? 'mod-kind mod-urgent-text' : 'mod-kind'}>{kindLabel(item.kind, locale)}</p>
      <p className="alt-muted">
        {[actionLabel(item.action, locale), statusLabel(item.status, locale), roughTime(item.created_at, locale)].filter(Boolean).join(' · ')}
      </p>
      <p className="alt-muted">{reportFacts(item, locale)}</p>
      {item.error && <p className="mod-text">{tr(locale, 'App Center báo: ', 'The App Center said: ')}{item.error}</p>}
      {item.note && <p className="mod-text mod-note">{item.note}</p>}
      {log === null
        ? item.log_size > 0 && (
          <button type="button" className="btn btn-secondary btn-sm mod-log-button" onClick={showLog}>
            {tr(locale, `Xem log (${Math.ceil(item.log_size / 1024)} KB)`, `Show the log (${Math.ceil(item.log_size / 1024)} KB)`)}
          </button>
        )
        : <pre className="mod-log">{log || tr(locale, '(trống)', '(empty)')}</pre>}
      <div className="input-group">
        <label htmlFor={`reply-${item.id}`}>{tr(locale, 'Trả lời (người gửi thấy trong App Center hoặc trên trang app)', 'Reply (the sender sees it in the App Center or on the app page)')}</label>
        <textarea id={`reply-${item.id}`} className="input" rows={3} maxLength={4000} value={reply}
          onChange={e => { setReply(e.target.value); setSaved(false) }} />
      </div>
      <div className="mod-actions">
        <select className="input" value={status} onChange={e => { setStatus(e.target.value); setSaved(false) }}
          aria-label={tr(locale, 'Trạng thái', 'Status')}>
          {STATUSES.map(s => <option key={s} value={s}>{statusLabel(s, locale)}</option>)}
        </select>
        <button type="button" className="btn btn-primary btn-sm" disabled={!changed} onClick={save}>{tr(locale, 'Lưu', 'Save')}</button>
        {saved && <span className="alt-muted">{tr(locale, 'Đã lưu.', 'Saved.')}</span>}
      </div>
      {error && <p className="alt-notice" role="alert">{error}</p>}
    </li>
  )
}
