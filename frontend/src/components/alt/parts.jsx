// Small pieces shared by the alternatives and community help pages.
import { useEffect, useRef, useState } from 'react'
import { Link, useLocation } from 'react-router-dom'
import { useLocale } from '../../i18n/useLocale.jsx'
import { useAuth } from '../../hooks/useAuth.jsx'
import { api } from '../../lib/api'
import { loginPath, tr } from '../../lib/alt'
import { IconSearch, IconThumbsUp, IconPlus } from '../icons'
import './alt.css'

function colorOf(name) {
  let hash = 0
  for (let i = 0; i < name.length; i++) hash = name.charCodeAt(i) + ((hash << 5) - hash)
  return `hsl(${Math.abs(hash % 360)}, 40%, 42%)`
}

export function AppIcon({ app, size = 40 }) {
  const style = { width: size, height: size }
  if (app?.icon_url) return <img src={app.icon_url} alt="" className="alt-icon" style={style} loading="lazy" />
  const name = app?.name || '?'
  const letters = name.split(/\s+/).map(w => w[0]).slice(0, 2).join('').toUpperCase()
  return (
    <span className="alt-icon alt-icon-letters" style={{ ...style, background: colorOf(name), fontSize: size * 0.38 }} aria-hidden="true">
      {letters}
    </span>
  )
}

// Up to three app icons side by side, for a software row.
export function IconStack({ apps }) {
  if (!apps?.length) return null
  return (
    <span className="alt-stack" aria-hidden="true">
      {apps.slice(0, 3).map(app => <AppIcon key={app.id} app={app} size={28} />)}
    </span>
  )
}

// Whether the reader can vote, add and write: signed in with a verified email.
export function useContributor() {
  const { user, isLoggedIn } = useAuth()
  return { isLoggedIn, verified: !!user?.email_verified, canContribute: isLoggedIn && !!user?.email_verified, user }
}

// Shown in place of a form when the reader cannot contribute yet.
export function ContributeNotice({ action }) {
  const { locale } = useLocale()
  const { isLoggedIn } = useContributor()
  const location = useLocation()
  const [sent, setSent] = useState('')
  if (!isLoggedIn) {
    return (
      <p className="alt-notice">
        <Link to={loginPath(location.pathname + location.search)}>{tr(locale, 'Đăng nhập', 'Sign in')}</Link>
        {tr(locale, ` để ${action}. Chưa có tài khoản? `, ` to ${action}. No account yet? `)}
        <Link to="/register">{tr(locale, 'Đăng ký', 'Sign up')}</Link>.
      </p>
    )
  }
  const resend = async () => {
    setSent('sending')
    try {
      const res = await api.resendVerification(locale)
      setSent(res.email_verified ? 'verified' : 'sent')
    } catch (err) {
      setSent(err.code === 'too_soon' ? 'too_soon' : 'error')
    }
  }
  return (
    <p className="alt-notice">
      {tr(locale, `Xác nhận email để ${action}. `, `Verify your email to ${action}. `)}
      {sent === 'sent' && tr(locale, 'Đã gửi thư, bạn mở link trong thư nhé.', 'Email sent: open the link in it.')}
      {sent === 'verified' && tr(locale, 'Email đã xác nhận. Đăng nhập lại để dùng.', 'Already verified. Sign in again to use it.')}
      {sent === 'too_soon' && tr(locale, 'Vừa gửi rồi, đợi vài phút rồi thử lại.', 'Just sent one; try again in a few minutes.')}
      {sent === 'error' && tr(locale, 'Chưa gửi được, thử lại sau.', 'Could not send; try again later.')}
      {(sent === '' || sent === 'error') && (
        <button type="button" className="alt-link-btn" onClick={resend}>{tr(locale, 'Gửi lại thư xác nhận', 'Send the email again')}</button>
      )}
      {sent === 'sending' && tr(locale, 'Đang gửi...', 'Sending...')}
    </p>
  )
}

// "Replaces it" / "Does not" with counts. Pressing the chosen one again takes the vote back.
export function VoteButtons({ alt, slug, onVoted }) {
  const { locale } = useLocale()
  const { canContribute } = useContributor()
  const [busy, setBusy] = useState(false)
  const [needs, setNeeds] = useState(false)

  const cast = async (value) => {
    if (!canContribute) { setNeeds(true); return }
    const vote = alt.my_vote === value ? 0 : value
    setBusy(true)
    try {
      const res = await api.vote(slug, alt.id, vote)
      onVoted({ ...alt, my_vote: res.my_vote, up_count: res.up_count, down_count: res.down_count })
    } catch (err) {
      if (err.code === 'email_unverified' || err.status === 401) setNeeds(true)
    } finally {
      setBusy(false)
    }
  }

  return (
    <div className="alt-vote">
      <div className="alt-vote-buttons" role="group" aria-label={tr(locale, 'Bỏ phiếu', 'Vote')}>
        <button type="button" className="alt-vote-btn" aria-pressed={alt.my_vote === 1} disabled={busy} onClick={() => cast(1)}>
          <IconThumbsUp /> {tr(locale, 'Thay được', 'Replaces it')} <span className="alt-vote-count">{alt.up_count}</span>
        </button>
        <button type="button" className="alt-vote-btn alt-vote-down" aria-pressed={alt.my_vote === -1} disabled={busy} onClick={() => cast(-1)}>
          <IconThumbsUp className="alt-flip" /> {tr(locale, 'Chưa thay được', 'Not quite')} <span className="alt-vote-count">{alt.down_count}</span>
        </button>
      </div>
      {needs && <ContributeNotice action={tr(locale, 'bỏ phiếu', 'vote')} />}
    </div>
  )
}

// Search the site's apps and pick one. exclude: app ids already listed.
export function AppPicker({ onPick, exclude = [], placeholder, autoFocus = false }) {
  const { locale } = useLocale()
  const [query, setQuery] = useState('')
  const [results, setResults] = useState([])
  const [loading, setLoading] = useState(false)
  const [active, setActive] = useState(0)
  const seq = useRef(0)

  useEffect(() => {
    const q = query.trim()
    if (q.length < 2) { setResults([]); return }
    const mine = ++seq.current
    const timer = setTimeout(() => {
      setLoading(true)
      api.getApps({ q, limit: 8, lang: locale })
        .then(data => { if (mine === seq.current) { setResults(data.apps || []); setActive(0) } })
        .catch(() => { if (mine === seq.current) setResults([]) })
        .finally(() => { if (mine === seq.current) setLoading(false) })
    }, 250)
    return () => clearTimeout(timer)
  }, [query, locale])

  const choices = results.filter(app => !exclude.includes(app.id))
  const pick = (app) => { onPick(app); setQuery(''); setResults([]) }
  const onKey = (e) => {
    if (e.key === 'ArrowDown') { e.preventDefault(); setActive(i => Math.min(i + 1, choices.length - 1)) }
    if (e.key === 'ArrowUp') { e.preventDefault(); setActive(i => Math.max(i - 1, 0)) }
    if (e.key === 'Enter' && choices[active]) { e.preventDefault(); pick(choices[active]) }
  }

  return (
    <div className="alt-picker">
      <div className="alt-picker-field">
        <IconSearch />
        <input
          className="input"
          value={query}
          onChange={e => setQuery(e.target.value)}
          onKeyDown={onKey}
          placeholder={placeholder || tr(locale, 'Tìm app Linux trên trang, ví dụ LibreOffice', 'Search the site for a Linux app, e.g. LibreOffice')}
          aria-label={tr(locale, 'Tìm app Linux', 'Search Linux apps')}
          autoFocus={autoFocus}
        />
      </div>
      {query.trim().length >= 2 && (
        <ul className="alt-picker-list" role="listbox">
          {loading && !choices.length && <li className="alt-picker-empty">{tr(locale, 'Đang tìm...', 'Searching...')}</li>}
          {!loading && !choices.length && (
            <li className="alt-picker-empty">
              {tr(locale, 'Không thấy app này trên trang. ', 'No such app on the site. ')}
              <Link to="/submit">{tr(locale, 'Đăng ứng dụng mới', 'Add a new app')}</Link>
            </li>
          )}
          {choices.map((app, i) => (
            <li key={app.id} role="option" aria-selected={i === active}>
              <button type="button" className={`alt-picker-item${i === active ? ' active' : ''}`} onMouseEnter={() => setActive(i)} onClick={() => pick(app)}>
                <AppIcon app={app} size={32} />
                <span className="alt-picker-text">
                  <strong>{app.name}</strong>
                  <span>{locale === 'vi' ? app.short_desc : (app.short_desc_en || app.short_desc)}</span>
                </span>
                <IconPlus className="alt-picker-add" />
              </button>
            </li>
          ))}
        </ul>
      )}
    </div>
  )
}

export function Loading() {
  const { locale } = useLocale()
  return <p className="alt-muted alt-loading">{tr(locale, 'Đang tải...', 'Loading...')}</p>
}
