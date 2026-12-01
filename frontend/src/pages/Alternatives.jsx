import { useEffect, useMemo, useRef, useState } from 'react'
import { Link, useNavigate, useSearchParams } from 'react-router-dom'
import { useLocale } from '../i18n/useLocale.jsx'
import { api } from '../lib/api'
import { searchSoftware, STARTER_SLUGS, tr } from '../lib/alt'
import { IconStack, Loading } from '../components/alt/parts'
import { IconSearch, IconChevronRight, IconPlus } from '../components/icons'
import './Alternatives.css'

const GROUP_SIZE = 10

export default function Alternatives() {
  const { locale } = useLocale()
  const navigate = useNavigate()
  const [params, setParams] = useSearchParams()
  const [query, setQuery] = useState(params.get('q') || '')
  const [data, setData] = useState(null)
  const [categories, setCategories] = useState([])
  const [failed, setFailed] = useState(false)
  const [active, setActive] = useState(0)
  const [expanded, setExpanded] = useState({})
  const inputRef = useRef(null)

  useEffect(() => {
    api.getSoftwareList().then(setData).catch(() => setFailed(true))
    api.getCategories().then(c => setCategories(Array.isArray(c) ? c : [])).catch(() => {})
  }, [])

  useEffect(() => {
    const timer = setTimeout(() => {
      const q = query.trim()
      setParams(q ? { q } : {}, { replace: true })
    }, 300)
    return () => clearTimeout(timer)
  }, [query, setParams])

  const list = data?.software || []
  const results = useMemo(() => searchSoftware(list, query), [list, query])
  useEffect(() => setActive(0), [query])

  const popular = useMemo(() => {
    const bySlug = Object.fromEntries(list.map(s => [s.slug, s]))
    const asked = list.filter(s => s.opened_90d > 0).sort((a, b) => b.opened_90d - a.opened_90d)
    const picks = [...asked, ...STARTER_SLUGS.map(slug => bySlug[slug]).filter(Boolean)]
    return [...new Map(picks.map(s => [s.slug, s])).values()].slice(0, 12)
  }, [list])

  const groups = useMemo(() => {
    const out = {}
    for (const s of list) (out[s.category_slug || 'other'] ||= []).push(s)
    return out
  }, [list])

  const onKey = (e) => {
    if (!results.length) return
    if (e.key === 'ArrowDown') { e.preventDefault(); setActive(i => Math.min(i + 1, results.length - 1)) }
    if (e.key === 'ArrowUp') { e.preventDefault(); setActive(i => Math.max(i - 1, 0)) }
    if (e.key === 'Enter') { e.preventDefault(); navigate(`/alternatives/${results[active].software.slug}`) }
  }

  const q = query.trim()
  const catName = (slug) => {
    const c = categories.find(x => x.slug === slug)
    return c ? (locale === 'vi' ? c.name_vi : c.name_en) : tr(locale, 'Khác', 'Other')
  }

  return (
    <div className="alts container">
      <header className="alts-head">
        <h1>{tr(locale, 'Phần mềm thay thế trên Linux', 'Linux alternatives')}</h1>
        <p className="alts-lead">
          {tr(locale,
            'Gõ tên phần mềm bạn quen dùng trên Windows hoặc macOS. Cộng đồng chọn app Linux thay được và bỏ phiếu cho từng app.',
            'Type the Windows or macOS software you are used to. The community picks Linux apps that replace it and votes on each one.')}
        </p>
        <div className="alts-search">
          <IconSearch />
          <input
            ref={inputRef}
            value={query}
            onChange={e => setQuery(e.target.value)}
            onKeyDown={onKey}
            placeholder={tr(locale, 'Ví dụ: Word, UniKey, Photoshop, IDM', 'For example: Word, Photoshop, IDM')}
            aria-label={tr(locale, 'Tên phần mềm', 'Software name')}
            autoFocus
          />
        </div>
      </header>

      {failed && <p className="alt-notice">{tr(locale, 'Chưa tải được danh sách. Thử tải lại trang.', 'Could not load the list. Try reloading the page.')}</p>}
      {!data && !failed && <Loading />}

      {data && q && (
        <section className="alts-results" aria-live="polite">
          {results.length > 0 ? (
            <ul className="sw-list">
              {results.map(({ software, via }, i) => (
                <li key={software.slug}>
                  <SoftwareRow software={software} via={via} active={i === active} />
                </li>
              ))}
            </ul>
          ) : (
            <div className="alts-none">
              <p><strong>{tr(locale, `Chưa có “${q}” trong danh sách.`, `“${q}” is not in the list yet.`)}</strong></p>
              <p className="alt-muted">
                {tr(locale, 'Bạn đề xuất thêm, cộng đồng sẽ cùng tìm app thay thế. Hoặc ', 'Propose it and the community will look for alternatives. Or ')}
                <Link to={`/browse?q=${encodeURIComponent(q)}`}>{tr(locale, `tìm app Linux tên “${q}”`, `search Linux apps named “${q}”`)}</Link>.
              </p>
              <Link to={`/alternatives/new?name=${encodeURIComponent(q)}`} className="btn btn-primary">
                <IconPlus /> {tr(locale, 'Đề xuất phần mềm này', 'Propose this software')}
              </Link>
            </div>
          )}
        </section>
      )}

      {data && !q && (
        <>
          <div className="alts-intro">
            <section>
              <h2 className="alts-h2">{tr(locale, 'Hay được tìm', 'Often looked for')}</h2>
              <ul className="sw-list sw-list-grid">
                {popular.map(s => <li key={s.slug}><SoftwareRow software={s} compact /></li>)}
              </ul>
            </section>
            <aside className="alts-help">
              <h2 className="alts-h2">{tr(locale, 'Cộng đồng giúp tìm', 'Community help')}</h2>
              <p>
                {data.open_requests > 0
                  ? tr(locale, `${data.open_requests} phần mềm Windows mà máy CaramOS đã mở đang chờ người biết app thay thế.`,
                    `${data.open_requests} Windows programs opened on CaramOS computers are waiting for someone who knows an alternative.`)
                  : tr(locale, 'Khi máy CaramOS mở một bộ cài Windows chưa có ở đây, người dùng có thể nhờ cộng đồng tìm giúp.',
                    'When a CaramOS computer opens a Windows installer that is not listed here, its user can ask the community.')}
              </p>
              <Link to="/community-help" className="alts-help-link">
                {tr(locale, 'Xem và giúp một tay', 'See and help')} <IconChevronRight />
              </Link>
              <p className="alt-muted">
                {tr(locale, 'Thiếu phần mềm nào? ', 'Something missing? ')}
                <Link to="/alternatives/new">{tr(locale, 'Đề xuất thêm', 'Propose it')}</Link>
              </p>
            </aside>
          </div>

          <section className="alts-all">
            <h2 className="alts-h2">
              {tr(locale, `Tất cả ${list.length} phần mềm`, `All ${list.length} programs`)}
            </h2>
            <div className="alts-columns">
              {Object.keys(groups).sort((a, b) => catName(a).localeCompare(catName(b), locale)).map(slug => (
                <div key={slug} className="alts-group">
                  <h3>{catName(slug)}</h3>
                  <ul>
                    {(expanded[slug] ? groups[slug] : groups[slug].slice(0, GROUP_SIZE)).map(s => (
                      <li key={s.slug}>
                        <Link to={`/alternatives/${s.slug}`}>{s.name}</Link>
                        {s.alt_count === 0 && <span className="alt-muted"> · {tr(locale, 'cần giúp', 'needs help')}</span>}
                      </li>
                    ))}
                  </ul>
                  {groups[slug].length > GROUP_SIZE && !expanded[slug] && (
                    <button type="button" className="alt-link-btn alts-more" onClick={() => setExpanded({ ...expanded, [slug]: true })}>
                      {tr(locale, `Xem thêm ${groups[slug].length - GROUP_SIZE}`, `${groups[slug].length - GROUP_SIZE} more`)}
                    </button>
                  )}
                </div>
              ))}
            </div>
          </section>
        </>
      )}
    </div>
  )
}

function SoftwareRow({ software, via, active, compact }) {
  const { locale } = useLocale()
  return (
    <Link to={`/alternatives/${software.slug}`} className={`sw-row${active ? ' active' : ''}${compact ? ' compact' : ''}`}>
      <span className="sw-row-main">
        <span className="sw-row-name">{software.name}</span>
        <span className="sw-row-meta">
          {via && <>{tr(locale, 'còn gọi là ', 'also called ')}{via}{software.vendor ? ' · ' : ''}</>}
          {software.vendor}
        </span>
      </span>
      <span className="sw-row-side">
        <IconStack apps={software.top} />
        <span className="sw-row-count">
          {software.alt_count > 0
            ? tr(locale, `${software.alt_count} app`, `${software.alt_count} app${software.alt_count > 1 ? 's' : ''}`)
            : tr(locale, 'Cần giúp', 'Needs help')}
        </span>
      </span>
    </Link>
  )
}
