import { useCallback, useEffect, useState } from 'react'
import { Link, useParams } from 'react-router-dom'
import { useLocale } from '../i18n/useLocale.jsx'
import { useAuth } from '../hooks/useAuth.jsx'
import { api } from '../lib/api'
import { appCenterIdFor, caramosInstallUrl } from '../lib/install'
import { tr } from '../lib/alt'
import { AppIcon, AppPicker, ContributeNotice, Loading, VoteButtons, useContributor } from '../components/alt/parts'
import { IconArrowLeft, IconDownload, IconShield } from '../components/icons'
import './Alternatives.css'

export default function SoftwareDetail() {
  const { slug } = useParams()
  const { locale } = useLocale()
  const { user } = useAuth()
  const [data, setData] = useState(null)
  const [error, setError] = useState(null)
  const isModerator = user?.role === 'admin' || user?.role === 'moderator'

  const load = useCallback(() => {
    api.getSoftware(slug).then(d => { setData(d); setError(null) }).catch(err => setError(err.status || 500))
  }, [slug])
  useEffect(() => { setData(null); load() }, [load])

  if (error) {
    return (
      <div className="alts container">
        <BackLink />
        <h1 className="sw-title">{error === 404 ? tr(locale, 'Không tìm thấy phần mềm này', 'Software not found') : tr(locale, 'Chưa tải được trang', 'Could not load the page')}</h1>
        <p><Link to="/alternatives">{tr(locale, 'Về danh sách phần mềm thay thế', 'Back to the list of alternatives')}</Link></p>
      </div>
    )
  }
  if (!data) return <div className="alts container"><BackLink /><Loading /></div>

  const { software, alternatives, stats } = data
  const same = alternatives.filter(a => a.is_same)
  const others = alternatives.filter(a => !a.is_same)
  const replace = (next) => setData(d => ({ ...d, alternatives: d.alternatives.map(a => (a.id === next.id ? next : a)) }))
  const category = locale === 'vi' ? software.category_name_vi : software.category_name_en

  return (
    <div className="alts container sw-page">
      <BackLink />
      <header className="sw-head">
        <h1 className="sw-title">
          {tr(locale, 'Thay ', 'Replace ')}<span>{software.name}</span>{tr(locale, ' trên Linux', ' on Linux')}
        </h1>
        <p className="sw-meta">
          {[software.vendor, category].filter(Boolean).join(' · ')}
          {software.names.length > 0 && (
            <span className="sw-names">{tr(locale, 'Còn gọi là: ', 'Also called: ')}{software.names.join(', ')}</span>
          )}
        </p>
        {(stats.opened_90d > 0 || stats.asked > 0) && (
          <p className="sw-stats">
            {stats.opened_90d > 0 && tr(locale,
              `${stats.opened_90d} lần máy CaramOS mở bộ cài này trong 90 ngày qua.`,
              `CaramOS computers opened this installer ${stats.opened_90d} times in the last 90 days.`)}
            {stats.asked > 0 && ' ' + tr(locale, `${stats.asked} lần được nhờ cộng đồng tìm giúp.`, `Asked the community ${stats.asked} times.`)}
          </p>
        )}
        {software.status === 'pending' && (
          <p className="alt-notice">
            {tr(locale, 'Đang chờ người kiểm duyệt. Chỉ bạn và người kiểm duyệt thấy trang này.', 'Waiting for a moderator. Only you and moderators can see this page.')}
          </p>
        )}
      </header>

      {same.length > 0 && (
        <section className="sw-section">
          <h2 className="alts-h2">{tr(locale, 'Có bản cho Linux', 'Has a Linux version')}</h2>
          <ol className="alt-rows">
            {same.map(a => <AltRow key={a.id} alt={a} slug={software.slug} onChange={replace} onHidden={load} isModerator={isModerator} />)}
          </ol>
        </section>
      )}

      <section className="sw-section">
        <h2 className="alts-h2">
          {same.length > 0 ? tr(locale, 'App khác thay được', 'Other apps that replace it') : tr(locale, 'App Linux thay được', 'Linux apps that replace it')}
        </h2>
        {others.length > 0 ? (
          <ol className="alt-rows">
            {others.map(a => <AltRow key={a.id} alt={a} slug={software.slug} onChange={replace} onHidden={load} isModerator={isModerator} />)}
          </ol>
        ) : (
          <p className="alt-muted sw-empty">
            {same.length > 0
              ? tr(locale, 'Chưa có app nào khác.', 'No other apps yet.')
              : tr(locale, 'Chưa có app nào. Bạn biết app Linux nào làm được việc của phần mềm này thì thêm vào bên dưới.', 'No apps yet. If you know a Linux app that does the job, add it below.')}
          </p>
        )}
        {alternatives.length > 1 && <p className="alt-muted sw-order">
          {tr(locale,
            'Thứ tự: bản Linux của chính phần mềm đó đứng đầu, sau đó theo số phiếu “Thay được” trừ “Chưa thay được”.',
            'Order: the Linux version of the software itself first, then “Replaces it” votes minus “Not quite” votes.')}
        </p>}
      </section>

      <AddAlternative software={software} listed={alternatives.map(a => a.app.id)} onAdded={load} />
    </div>
  )
}

function BackLink() {
  const { locale } = useLocale()
  return (
    <Link to="/alternatives" className="alt-back">
      <IconArrowLeft /> {tr(locale, 'Phần mềm thay thế', 'Alternatives')}
    </Link>
  )
}

function AltRow({ alt, slug, onChange, onHidden, isModerator }) {
  const { locale } = useLocale()
  const app = alt.app
  const desc = locale === 'vi' ? app.short_desc : (app.short_desc_en || app.short_desc)
  const [writing, setWriting] = useState(false)

  const moderate = async (action) => {
    await api.moderate('alternatives', alt.id, { action })
    onHidden()
  }

  return (
    <li className="alt-row">
      <div className="alt-row-top">
        <AppIcon app={app} size={48} />
        <div className="alt-row-text">
          <Link to={`/app/${app.slug}`} className="alt-row-name">
            {app.name}
            {app.is_verified && <IconShield className="alt-verified" aria-label={tr(locale, 'Đã xác minh', 'Verified')} />}
          </Link>
          {desc && <p className="alt-row-desc">{desc}</p>}
        </div>
        {(app.flatpak_id || appCenterIdFor(app)) && (
          <a href={caramosInstallUrl(app.flatpak_id || appCenterIdFor(app))} className="btn btn-secondary btn-sm alt-row-install">
            <IconDownload /> {tr(locale, 'Cài trên CaramOS', 'Install on CaramOS')}
          </a>
        )}
      </div>

      {alt.notes.length > 0 && (
        <ul className="alt-notes">
          {alt.notes.slice(0, 3).map(n => (
            <li key={n.id}>
              <q>{n.content}</q> <span className="alt-muted">— {n.display_name}</span>
            </li>
          ))}
        </ul>
      )}

      <div className="alt-row-actions">
        <VoteButtons alt={alt} slug={slug} onVoted={onChange} />
        {!writing && (
          <button type="button" className="alt-link-btn" onClick={() => setWriting(true)}>
            {tr(locale, 'Viết ghi chú', 'Write a note')}
          </button>
        )}
        {isModerator && (
          <span className="alt-mod-actions">
            <button type="button" className="alt-link-btn" onClick={() => moderate(alt.is_same ? 'not_same' : 'same')}>
              {alt.is_same ? tr(locale, 'Bỏ “bản cho Linux”', 'Unmark Linux version') : tr(locale, 'Là bản cho Linux', 'Mark as Linux version')}
            </button>
            <button type="button" className="alt-link-btn alt-danger" onClick={() => moderate('hide')}>{tr(locale, 'Ẩn', 'Hide')}</button>
          </span>
        )}
      </div>
      {writing && <NoteForm alt={alt} onDone={() => setWriting(false)} />}
    </li>
  )
}

function NoteForm({ alt, onDone }) {
  const { locale } = useLocale()
  const { canContribute } = useContributor()
  const [text, setText] = useState('')
  const [state, setState] = useState('')

  if (!canContribute) return <ContributeNotice action={tr(locale, 'viết ghi chú', 'write a note')} />
  if (state === 'sent') {
    return (
      <p className="alt-notice">
        {tr(locale, 'Đã gửi. Ghi chú sẽ hiện sau khi người kiểm duyệt xem. ', 'Sent. The note shows once a moderator has read it. ')}
        <button type="button" className="alt-link-btn" onClick={onDone}>{tr(locale, 'Đóng', 'Close')}</button>
      </p>
    )
  }
  const submit = async (e) => {
    e.preventDefault()
    setState('sending')
    try {
      await api.addNote(alt.id, text)
      setState('sent')
    } catch (err) {
      setState(err.code === 'daily_limit' ? 'limit' : 'error')
    }
  }
  return (
    <form className="alt-note-form" onSubmit={submit}>
      <label className="alt-muted" htmlFor={`note-${alt.id}`}>
        {tr(locale, `Dùng ${alt.app.name} thay được tới đâu? Thiếu gì? (tối đa 300 chữ cái)`, `How well does ${alt.app.name} replace it? What is missing? (300 characters at most)`)}
      </label>
      <textarea id={`note-${alt.id}`} className="input" rows={3} maxLength={300} value={text} onChange={e => setText(e.target.value)} autoFocus />
      <div className="alt-note-actions">
        <button type="submit" className="btn btn-primary btn-sm" disabled={text.trim().length < 3 || state === 'sending'}>
          {tr(locale, 'Gửi ghi chú', 'Send note')}
        </button>
        <button type="button" className="alt-link-btn" onClick={onDone}>{tr(locale, 'Thôi', 'Cancel')}</button>
        {state === 'limit' && <span className="alt-muted">{tr(locale, 'Hôm nay bạn đã gửi nhiều rồi, mai gửi tiếp nhé.', 'That is enough for today; try tomorrow.')}</span>}
        {state === 'error' && <span className="alt-muted">{tr(locale, 'Chưa gửi được, thử lại sau.', 'Could not send; try again later.')}</span>}
      </div>
    </form>
  )
}

function AddAlternative({ software, listed, onAdded }) {
  const { locale } = useLocale()
  const { canContribute } = useContributor()
  const [message, setMessage] = useState('')

  const add = async (app) => {
    setMessage('')
    try {
      await api.addAlternative(software.slug, app.id)
      setMessage(tr(locale, `Đã thêm ${app.name}. Phiếu đầu tiên là của bạn.`, `Added ${app.name}. The first vote is yours.`))
      onAdded()
    } catch (err) {
      setMessage(err.code === 'hidden'
        ? tr(locale, `${app.name} đã bị người kiểm duyệt ẩn khỏi trang này.`, `A moderator hid ${app.name} from this page.`)
        : err.code === 'daily_limit'
          ? tr(locale, 'Hôm nay bạn đã thêm nhiều rồi, mai thêm tiếp nhé.', 'That is enough for today; try tomorrow.')
          : tr(locale, 'Chưa thêm được, thử lại sau.', 'Could not add it; try again later.'))
    }
  }

  return (
    <section className="sw-section sw-add">
      <h2 className="alts-h2">{tr(locale, 'Thêm app thay thế', 'Add an alternative')}</h2>
      <p className="alt-muted">
        {tr(locale,
          `Chọn một app trên trang này làm được việc của ${software.name}. App hiện ngay; ai thấy sai thì bỏ phiếu “Chưa thay được”.`,
          `Pick an app on this site that does what ${software.name} does. It shows at once; anyone who disagrees can vote “Not quite”.`)}
      </p>
      {canContribute
        ? <AppPicker onPick={add} exclude={listed} />
        : <ContributeNotice action={tr(locale, 'thêm app', 'add apps')} />}
      {message && <p className="alt-notice" role="status">{message}</p>}
    </section>
  )
}
