import { useCallback, useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { useLocale } from '../i18n/useLocale.jsx'
import { useAuth } from '../hooks/useAuth.jsx'
import { api } from '../lib/api'
import { roughTime, tr } from '../lib/alt'
import { Loading } from '../components/alt/parts'
import './Alternatives.css'

const TABS = ['requests', 'software', 'notes', 'uses']

export default function Moderation() {
  const { locale } = useLocale()
  const { user } = useAuth()
  const [queue, setQueue] = useState(null)
  const [tab, setTab] = useState('requests')
  const [error, setError] = useState('')
  const allowed = user?.role === 'admin' || user?.role === 'moderator'

  const load = useCallback(() => {
    api.getModerationQueue().then(setQueue).catch(() => setError(tr(locale, 'Chưa tải được hàng chờ.', 'Could not load the queue.')))
  }, [locale])
  useEffect(() => { if (allowed) load() }, [allowed, load])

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
    requests: tr(locale, 'Máy nhờ giúp', 'Help requests'),
    software: tr(locale, 'Phần mềm đề xuất', 'Proposed programs'),
    notes: tr(locale, 'Ghi chú', 'Notes'),
    uses: tr(locale, '“Dùng để làm gì”', '“Used for”'),
  }

  return (
    <div className="alts container mod-page">
      <h1 className="sw-title">{tr(locale, 'Kiểm duyệt', 'Moderation')}</h1>
      <p className="alts-lead">
        {tr(locale,
          'Chữ người dùng tự gõ (tên phần mềm, ghi chú, tên file từ máy CaramOS) chỉ hiện công khai sau khi được duyệt. Ẩn những gì có tên người, tên công ty nội bộ, quảng cáo hay lời lẽ không hay.',
          'Text people typed (program names, notes, file names from CaramOS computers) goes public only once approved. Hide anything with personal or internal company names, ads or rude words.')}
      </p>
      <div className="mod-tabs" role="tablist">
        {TABS.map(t => (
          <button key={t} type="button" role="tab" aria-selected={tab === t} className="mod-tab" onClick={() => setTab(t)}>
            {labels[t]} <span className="mod-count">{queue ? queue[t].length : '…'}</span>
          </button>
        ))}
      </div>
      {error && <p className="alt-notice" role="alert">{error}</p>}
      {!queue && !error && <Loading />}
      {queue && queue[tab].length === 0 && <p className="alt-muted sw-empty">{tr(locale, 'Không còn gì chờ duyệt.', 'Nothing waiting.')}</p>}
      {queue && (
        <ol className="mod-list">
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
