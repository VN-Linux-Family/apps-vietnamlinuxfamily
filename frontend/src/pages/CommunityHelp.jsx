import { useEffect, useRef, useState } from 'react'
import { Link, useNavigate, useParams, useSearchParams } from 'react-router-dom'
import { useLocale } from '../i18n/useLocale.jsx'
import { api } from '../lib/api'
import { roughTime, tr } from '../lib/alt'
import { AppPicker, ContributeNotice, Loading, useContributor } from '../components/alt/parts'
import { IconArrowLeft, IconChevronRight } from '../components/icons'
import './Alternatives.css'

export default function CommunityHelp() {
  const { locale } = useLocale()
  const [requests, setRequests] = useState(null)
  const [history, setHistory] = useState(null)
  const [apps, setApps] = useState(null)
  const [failed, setFailed] = useState(false)

  useEffect(() => {
    api.getHelpRequests().then(setRequests).catch(() => setFailed(true))
    api.getAppRequests().then(setApps).catch(() => setApps({ searching: [], answered: [] }))
    api.getInstallerHistory().then(setHistory).catch(() => setHistory({ events: [] }))
  }, [])

  return (
    <div className="alts container help-page">
      <header className="alts-head alts-head-left">
        <h1>{tr(locale, 'Cộng đồng giúp tìm', 'Community help')}</h1>
        <p className="alts-lead">
          {tr(locale,
            'Người dùng CaramOS nhờ tìm theo hai cách: mở một bộ cài Windows chưa có app thay thế, hoặc tìm trong App Center mà không thấy app cần dùng. Bạn biết app Linux nào làm được việc đó thì gợi ý ở đây. Với bộ cài Windows, gợi ý đầu tiên tạo trang thay thế, và từ đó mọi máy CaramOS mở bộ cài này đều thấy.',
            'CaramOS users ask in two ways: by opening a Windows installer with no known alternative, or by searching the App Center for an app it does not have. If you know a Linux app that does the job, suggest it here. For a Windows installer, the first suggestion creates a page for that software, and from then on every CaramOS computer that opens the installer sees it.')}
        </p>
        {requests && (
          <p className="help-counts">
            <span><strong>{requests.counts.open}</strong> {tr(locale, 'đang cần giúp', 'waiting for help')}</span>
            <span><strong>{requests.counts.resolved}</strong> {tr(locale, 'đã tìm được', 'answered')}</span>
            {requests.counts.pending > 0 && <span><strong>{requests.counts.pending}</strong> {tr(locale, 'chờ duyệt tên', 'names to review')}</span>}
          </p>
        )}
      </header>

      {failed && <p className="alt-notice">{tr(locale, 'Chưa tải được. Thử tải lại trang.', 'Could not load. Try reloading the page.')}</p>}

      <div className="help-layout">
        <div className="help-main">
          <section>
            <h2 className="alts-h2">{tr(locale, 'Bộ cài Windows đang cần giúp', 'Windows installers waiting for help')}</h2>
            {!requests && !failed && <Loading />}
            {requests && requests.open.length === 0 && (
              <p className="alt-muted sw-empty">{tr(locale, 'Chưa có phần mềm nào đang chờ. Cảm ơn mọi người!', 'Nothing is waiting right now. Thank you all!')}</p>
            )}
            {requests && requests.open.length > 0 && (
              <ol className="help-list">
                {requests.open.map(r => <RequestRow key={r.id} request={r} />)}
              </ol>
            )}
          </section>

          <AppRequests apps={apps} />

          {requests?.resolved.length > 0 && (
            <section className="help-resolved">
              <h2 className="alts-h2">{tr(locale, 'Vừa tìm được', 'Recently answered')}</h2>
              <ul>
                {requests.resolved.map(r => (
                  <li key={r.id}>
                    <span className="help-file">{r.file_name}</span>
                    <IconChevronRight className="help-arrow" />
                    <Link to={`/alternatives/${r.software.slug}`}>{r.software.name}</Link>
                    <span className="alt-muted"> · {tr(locale, `${r.ask_count} máy hỏi`, `${r.ask_count} asked`)}</span>
                  </li>
                ))}
              </ul>
            </section>
          )}
        </div>

        <aside className="help-side">
          <h2 className="alts-h2">{tr(locale, 'Lịch sử', 'History')}</h2>
          <p className="alt-muted help-side-note">
            {tr(locale, 'Bộ cài Windows mà máy CaramOS đã mở, chỉ gồm những máy có người dùng đồng ý gửi. Không ghi máy nào, người nào.',
              'Windows installers opened on CaramOS computers whose users agreed to share. Which computer or person is never recorded.')}
          </p>
          {!history && <Loading />}
          {history && history.events.length === 0 && <p className="alt-muted">{tr(locale, 'Chưa có gì.', 'Nothing yet.')}</p>}
          {history && history.events.length > 0 && (
            <ol className="help-history">
              {history.events.map((e, i) => <HistoryItem key={i} event={e} />)}
            </ol>
          )}
        </aside>
      </div>

      <section className="help-privacy">
        <h2 className="alts-h2">{tr(locale, 'Máy CaramOS gửi những gì', 'What a CaramOS computer sends')}</h2>
        <ul>
          <li>{tr(locale, 'Chỉ gửi khi người dùng bấm “Nhờ cộng đồng tìm giúp”, hoặc đã tự tích ô “Luôn gửi”.', 'Only when its user presses “Ask the community”, or has ticked “Always share”.')}</li>
          <li>{tr(locale, 'Tên file bộ cài (không có thư mục), tên sản phẩm và tên hãng ghi trong file, và câu “dùng để làm gì” nếu người dùng viết.', 'The installer’s file name (no folder), the product and company names written in the file, and “what it is for” if the user wrote it.')}</li>
          <li>{tr(locale, 'Không gửi tên máy, tài khoản hay file nào khác. Trang không lưu địa chỉ IP.', 'No computer name, account or other file. The site does not store IP addresses.')}</li>
          <li>{tr(locale, 'Tên mới chỉ hiện ở đây sau khi người kiểm duyệt xem, vì tên file đôi khi có tên công ty hay tên người.', 'New names show here only after a moderator has read them, since file names sometimes contain a company or person’s name.')}</li>
          <li>{tr(locale, 'Với “Nhờ tìm app” trong App Center: chỉ gửi tên app người dùng gõ và ghi chú nếu có.', 'For “Ask for an app” in the App Center: only the app name the user typed, and a note if they wrote one.')}</li>
        </ul>
      </section>
    </div>
  )
}

// "Nhờ tìm app": apps CaramOS users looked for in the App Center and did not find. Moderators
// answer them (Moderation page); the App Center of the computers that asked shows the answer.
function AppRequests({ apps }) {
  const { locale } = useLocale()
  // The App Center's "Help others find" links here with ?suggest=<request id>: that request opens with its suggest box.
  const [params] = useSearchParams()
  const opened = params.get('suggest')
  if (!apps || (apps.searching.length === 0 && apps.answered.length === 0)) return null
  return (
    <section className="help-apps">
      <h2 className="alts-h2">{tr(locale, 'App người dùng CaramOS đang nhờ tìm', 'Apps CaramOS users are asking for')}</h2>
      <p className="alt-muted">
        {tr(locale, 'Gõ tìm trong App Center mà không thấy thì người dùng bấm “Nhờ tìm app”. Bạn biết bản Linux của app đó, hoặc app Linux làm được việc của nó, thì bấm “Gợi ý app Linux”. Người kiểm duyệt xem gợi ý rồi trả lời, và App Center của các máy đã hỏi hiện câu trả lời kèm nút Cài đặt.',
          'When the App Center finds nothing, its user can press “Ask for an app”. If you know the app’s Linux version, or a Linux app that does its job, press “Suggest a Linux app”. A moderator reads the suggestions and answers, and the App Center of every computer that asked shows the answer with an Install button.')}
      </p>
      {apps.searching.length > 0 && (
        <ol className="help-list">
          {apps.searching.map(r => <AppRequestRow key={r.id} request={r} opened={r.id === opened} />)}
        </ol>
      )}
      {apps.answered.length > 0 && (
        <ul className="help-resolved">
          {apps.answered.map(r => (
            <li key={r.id}>
              <span>{r.name}</span>
              <IconChevronRight className="help-arrow" />
              {r.app
                ? <Link to={`/app/${r.app.slug}`}>{r.app.name}</Link>
                : <span className="alt-muted">{tr(locale, 'Chưa có bản Linux', 'No Linux version yet')}</span>}
            </li>
          ))}
        </ul>
      )}
    </section>
  )
}

function AppRequestRow({ request, opened = false }) {
  const { locale } = useLocale()
  const [open, setOpen] = useState(opened)
  const row = useRef(null)
  useEffect(() => {
    if (opened) row.current?.scrollIntoView({ block: 'center' })
  }, [opened])
  return (
    <li className="help-row" id={request.id} ref={row}>
      <div className="help-row-top">
        <div className="help-row-text">
          <span className="help-row-name">{request.name}</span>
          {request.notes.length > 0 && <p className="help-row-meta">{request.notes.join(' · ')}</p>}
        </div>
        <div className="help-row-count">
          <strong>{request.ask_count}</strong>
          <span>{tr(locale, 'máy hỏi', 'asked')}</span>
        </div>
      </div>
      {request.suggested.length > 0 && (
        <p className="help-row-meta">
          {tr(locale, 'Đã gợi ý: ', 'Suggested: ')}
          {request.suggested.map((app, i) => (
            <span key={app.slug}>{i > 0 && ', '}<Link to={`/app/${app.slug}`}>{app.name}</Link></span>
          ))}
          {request.software && (
            <> · <Link to={`/alternatives/${request.software.slug}`}>{tr(locale, 'bình chọn', 'vote')}</Link></>
          )}
        </p>
      )}
      <div className="help-row-actions">
        <span className="alt-muted">{tr(locale, 'Hỏi gần nhất: ', 'Last asked: ')}{roughTime(request.last_asked_at, locale)}</span>
        {!open && (
          <button type="button" className="btn btn-secondary btn-sm" onClick={() => setOpen(true)}>
            {tr(locale, 'Gợi ý app Linux', 'Suggest a Linux app')}
          </button>
        )}
      </div>
      {open && <SuggestBox request={{ id: request.id, product_name: request.name }} forApp onCancel={() => setOpen(false)} />}
    </li>
  )
}

function RequestRow({ request }) {
  const { locale } = useLocale()
  const [open, setOpen] = useState(false)
  const title = request.product_name || request.file_name
  return (
    <li className="help-row" id={request.id}>
      <div className="help-row-top">
        <div className="help-row-text">
          <Link to={`/community-help/${request.id}`} className="help-row-name">{title}</Link>
          <p className="help-row-meta">
            {request.vendor && <>{request.vendor} · </>}
            <span className="help-file">{request.file_name}</span>
          </p>
        </div>
        <div className="help-row-count">
          <strong>{request.ask_count}</strong>
          <span>{tr(locale, 'máy hỏi', 'asked')}</span>
        </div>
      </div>
      {request.uses.length > 0 && (
        <ul className="alt-notes">
          {request.uses.map((u, i) => <li key={i}><span className="alt-muted">{tr(locale, 'Dùng để: ', 'Used for: ')}</span>{u}</li>)}
        </ul>
      )}
      <div className="help-row-actions">
        <span className="alt-muted">{tr(locale, 'Hỏi gần nhất: ', 'Last asked: ')}{roughTime(request.last_asked_at, locale)}</span>
        {!open && (
          <button type="button" className="btn btn-secondary btn-sm" onClick={() => setOpen(true)}>
            {tr(locale, 'Gợi ý app Linux', 'Suggest a Linux app')}
          </button>
        )}
      </div>
      {open && <SuggestBox request={request} onCancel={() => setOpen(false)} />}
    </li>
  )
}

// forApp: an App Center request ("Nhờ tìm app"): the app itself or one that does its job; one not on
// the site yet is sent with Submit an app first.
function SuggestBox({ request, onCancel, forApp = false }) {
  const { locale } = useLocale()
  const navigate = useNavigate()
  const { canContribute } = useContributor()
  const [error, setError] = useState('')
  if (!canContribute) return <ContributeNotice action={tr(locale, 'gợi ý app', 'suggest apps')} />
  const pick = async (app) => {
    setError('')
    try {
      const res = await api.suggestForRequest(request.id, app.id)
      navigate(`/alternatives/${res.software.slug}`)
    } catch {
      setError(tr(locale, 'Chưa gửi được, thử lại sau.', 'Could not send; try again later.'))
    }
  }
  return (
    <div className="help-suggest">
      <p className="alt-muted">
        {forApp
          ? tr(locale, `Bản Linux của ${request.product_name}, hoặc app Linux làm được việc của nó, là app nào? Chọn trong các app của trang.`,
            `Which app is ${request.product_name}’s Linux version, or a Linux app that does its job? Pick one of the site’s apps.`)
          : tr(locale, `App Linux nào làm được việc của ${request.product_name || request.file_name}? Chọn trong các app của trang.`,
            `Which Linux app does what ${request.product_name || request.file_name} does? Pick one of the site's apps.`)}
      </p>
      <AppPicker onPick={pick} autoFocus={!!onCancel} />
      {forApp && (
        <p className="alt-muted">
          {tr(locale, 'App chưa có trên trang? ', 'Not on the site yet? ')}
          <Link to="/submit">{tr(locale, 'Gửi app mới', 'Submit the app')}</Link>
          {tr(locale, ', duyệt xong thì quay lại gợi ý.', ', then suggest it here once it is approved.')}
        </p>
      )}
      {onCancel && <button type="button" className="alt-link-btn" onClick={onCancel}>{tr(locale, 'Thôi', 'Cancel')}</button>}
      {error && <p className="alt-notice">{error}</p>}
    </div>
  )
}

function HistoryItem({ event }) {
  const { locale } = useLocale()
  const when = <span className="help-when">{roughTime(event.hour, locale)}</span>
  if (event.software) {
    const best = event.software.best_app
    return (
      <li>
        {when}
        <span>
          {event.kind === 'asked'
            ? tr(locale, 'Một máy nhờ tìm thay thế cho ', 'A computer asked about ')
            : tr(locale, 'Một máy mở bộ cài ', 'A computer opened ')}
          <Link to={`/alternatives/${event.software.slug}`}>{event.software.name}</Link>
          {best && <span className="alt-muted">{tr(locale, ` · đã gợi ý ${best}`, ` · suggested ${best}`)}</span>}
        </span>
      </li>
    )
  }
  if (event.request?.status === 'pending') {
    return <li>{when}<span className="alt-muted">{tr(locale, 'Một máy nhờ tìm giúp 1 phần mềm (tên đang chờ duyệt)', 'A computer asked about a program (name waiting for review)')}</span></li>
  }
  if (event.request) {
    return (
      <li>
        {when}
        <span>
          {tr(locale, 'Một máy nhờ tìm thay thế cho ', 'A computer asked about ')}
          <Link to={`/community-help/${event.request.id}`}>{event.request.product_name || event.request.file_name}</Link>
        </span>
      </li>
    )
  }
  return null
}

// One request, the page a CaramOS user gets after asking.
export function HelpRequest() {
  const { id } = useParams()
  const { locale } = useLocale()
  const [request, setRequest] = useState(null)
  const [error, setError] = useState(null)
  useEffect(() => { api.getHelpRequest(id).then(setRequest).catch(err => setError(err.status || 500)) }, [id])

  const back = (
    <Link to="/community-help" className="alt-back"><IconArrowLeft /> {tr(locale, 'Cộng đồng giúp tìm', 'Community help')}</Link>
  )
  if (error) {
    return (
      <div className="alts container">
        {back}
        <h1 className="sw-title">{tr(locale, 'Không tìm thấy yêu cầu này', 'Request not found')}</h1>
      </div>
    )
  }
  if (!request) return <div className="alts container">{back}<Loading /></div>

  if (request.status === 'pending') {
    return (
      <div className="alts container sw-page">
        {back}
        <h1 className="sw-title">{tr(locale, 'Đã nhận lời nhờ của bạn', 'Your request is in')}</h1>
        <p className="alts-lead">
          {tr(locale,
            'Người kiểm duyệt sẽ xem tên phần mềm trước, rồi yêu cầu hiện trên trang Cộng đồng giúp tìm để mọi người gợi ý. Khi có người tìm được, mở lại bộ cài trên CaramOS là thấy app thay thế.',
            'A moderator reads the software name first; then the request shows on the Community help page for everyone to suggest. Once someone finds one, open the installer again on CaramOS to see the alternative.')}
        </p>
        <p className="alt-muted">{tr(locale, `${request.ask_count} máy đã hỏi.`, `${request.ask_count} computers asked.`)}</p>
      </div>
    )
  }

  return (
    <div className="alts container sw-page">
      {back}
      <h1 className="sw-title">{request.product_name || request.file_name}</h1>
      <p className="sw-meta">
        {request.vendor && <>{request.vendor} · </>}<span className="help-file">{request.file_name}</span>
      </p>
      <p className="alt-muted">
        {tr(locale, `${request.ask_count} máy đã hỏi · lần đầu ${roughTime(request.first_asked_at, locale).toLowerCase()}`,
          `${request.ask_count} computers asked · first ${roughTime(request.first_asked_at, locale).toLowerCase()}`)}
      </p>
      {request.uses.length > 0 && (
        <ul className="alt-notes">
          {request.uses.map((u, i) => <li key={i}><span className="alt-muted">{tr(locale, 'Dùng để: ', 'Used for: ')}</span>{u}</li>)}
        </ul>
      )}
      {request.software ? (
        <p className="alt-notice">
          {tr(locale, 'Đã tìm được app thay thế: ', 'Alternatives found: ')}
          <Link to={`/alternatives/${request.software.slug}`}>{tr(locale, `xem trang ${request.software.name}`, `see ${request.software.name}`)}</Link>
        </p>
      ) : (
        <section className="sw-section">
          <h2 className="alts-h2">{tr(locale, 'Gợi ý app Linux', 'Suggest a Linux app')}</h2>
          <SuggestBox request={request} />
        </section>
      )}
    </div>
  )
}
