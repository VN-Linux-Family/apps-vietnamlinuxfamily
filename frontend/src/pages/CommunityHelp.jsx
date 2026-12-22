import { useEffect, useState } from 'react'
import { Link, Navigate, useParams, useSearchParams } from 'react-router-dom'
import { useLocale } from '../i18n/useLocale.jsx'
import { api } from '../lib/api'
import { roughTime, tr } from '../lib/alt'
import { findRequest, forgetHelp, getHelp, getHelpHistory } from '../lib/help'
import { AppPicker, ContributeNotice, Loading, useContributor } from '../components/alt/parts'
import Comments from '../components/alt/Comments'
import { IconArrowLeft, IconChevronRight } from '../components/icons'
import './Alternatives.css'

export default function CommunityHelp() {
  const { locale } = useLocale()
  const { isLoggedIn } = useContributor()
  const [params] = useSearchParams()
  const [help, setHelp] = useState(null)
  const [history, setHistory] = useState(null)
  const [failed, setFailed] = useState(false)

  useEffect(() => {
    getHelp().then(setHelp).catch(() => setFailed(true))
    getHelpHistory().then(setHistory).catch(() => setHistory({ events: [] }))
  }, [])

  // App Center 1.3 to 1.4 opens ?suggest=<request id>: that request's own page now.
  const suggest = params.get('suggest')
  if (suggest) return <Navigate to={`/community-help/${encodeURIComponent(suggest)}`} replace />

  const apps = help?.searching.filter(r => r.kind === 'app') || []
  const programs = help?.searching.filter(r => r.kind !== 'app') || []

  return (
    <div className="alts container help-page">
      <header className="alts-head alts-head-left">
        <h1>{tr(locale, 'Cộng đồng giúp tìm', 'Community help')}</h1>
        <p className="alts-lead">
          {tr(locale,
            'Đây là những app người dùng CaramOS đang cần mà chưa cài được. Bạn biết app Linux nào dùng được, hoặc từng cài thành công, thì bấm vào app đó để gợi ý hoặc viết hướng dẫn.',
            'These are the apps CaramOS users need and could not install yet. If you know a Linux app that works, or got one running yourself, open it to suggest an app or write down how you did it.')}
        </p>
        {help && (
          <p className="help-counts">
            <span><strong>{help.counts.open}</strong> {tr(locale, 'đang cần giúp', 'waiting for help')}</span>
            <span><strong>{help.counts.resolved}</strong> {tr(locale, 'đã tìm được', 'answered')}</span>
            {help.counts.pending > 0 && <span><strong>{help.counts.pending}</strong> {tr(locale, 'chờ duyệt tên', 'names to review')}</span>}
          </p>
        )}
      </header>

      {failed && <p className="alt-notice">{tr(locale, 'Chưa tải được. Thử tải lại trang.', 'Could not load. Try reloading the page.')}</p>}

      <div className="help-layout">
        <div className="help-main">
          {!help && !failed && <Loading />}
          {help && help.searching.length === 0 && (
            <p className="alt-muted sw-empty">{tr(locale, 'Chưa có app nào đang chờ. Cảm ơn mọi người!', 'Nothing is waiting right now. Thank you all!')}</p>
          )}
          <Requests title={tr(locale, 'App đang cần tìm', 'Apps people are looking for')} requests={apps}
            about={tr(locale, 'Người dùng tìm trong App Center không thấy nên nhờ mọi người.', 'People searched the App Center, found nothing, and asked.')} />
          <Requests title={tr(locale, 'Phần mềm Windows cần app thay thế', 'Windows programs that need a replacement')} requests={programs}
            about={tr(locale, 'Người dùng mở bộ cài Windows trên CaramOS nhưng chưa ai biết app nào thay được.', 'People opened these Windows installers on CaramOS, and nobody knows a replacement yet.')} />

          {help?.answered.length > 0 && (
            <section className="help-resolved">
              <h2 className="alts-h2">{tr(locale, 'Vừa có câu trả lời', 'Recently answered')}</h2>
              <ul>
                {help.answered.map(r => (
                  <li key={r.id}>
                    <Link to={`/community-help/${r.id}`}>{r.name}</Link>
                    <IconChevronRight className="help-arrow" />
                    <Answer request={r} />
                    <CommentCount n={r.comments} />
                  </li>
                ))}
              </ul>
            </section>
          )}
        </div>

        <aside className="help-side">
          {isLoggedIn && <Helped />}
          <h2 className="alts-h2">{tr(locale, 'Bộ cài Windows vừa mở', 'Windows installers just opened')}</h2>
          <p className="alt-muted help-side-note">
            {tr(locale, 'Chỉ gồm những máy có người dùng đồng ý gửi. Không ghi máy nào, người nào.',
              'Only from computers whose users agreed to share. Which computer or person is never recorded.')}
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
          <li>{tr(locale, 'Tên bộ cài chỉ hiện ở đây sau khi người kiểm duyệt xem, vì tên file đôi khi có tên công ty hay tên người.', 'Installer names show here only after a moderator has read them, since file names sometimes contain a company or person’s name.')}</li>
          <li>{tr(locale, 'Với “Nhờ tìm app” trong App Center: chỉ gửi tên app người dùng gõ và ghi chú nếu có. Tên app hiện ở đây ngay, ghi chú thì chờ duyệt.', 'For “Ask for an app” in the App Center: only the app name the user typed, and a note if they wrote one. The name shows here at once; the note waits for a moderator.')}</li>
        </ul>
      </section>
    </div>
  )
}

function CommentCount({ n }) {
  const { locale } = useLocale()
  if (!n) return null
  return <span className="alt-muted">{tr(locale, `${n} bình luận`, n === 1 ? '1 comment' : `${n} comments`)}</span>
}

// What a request came to: the app found, no Linux version, or the page of alternatives of a Windows program.
function Answer({ request }) {
  const { locale } = useLocale()
  if (request.app) return <Link to={`/app/${request.app.slug}`}>{request.app.name}</Link>
  if (request.state === 'no_linux') return <span className="alt-muted">{tr(locale, 'Chưa có bản Linux', 'No Linux version yet')}</span>
  if (request.software) return <Link to={`/alternatives/${request.software}`}>{tr(locale, 'Xem app thay thế', 'See the alternatives')}</Link>
  return null
}

function Requests({ title, about, requests }) {
  const { locale } = useLocale()
  if (!requests.length) return null
  return (
    <section className="help-group">
      <h2 className="alts-h2">{title}</h2>
      <p className="alt-muted">{about}</p>
      <ol className="help-list">
        {requests.map(r => (
          <li key={r.id} className="help-row">
            <div className="help-row-top">
              <div className="help-row-text">
                <Link to={`/community-help/${r.id}`} className="help-row-name">{r.name}</Link>
                <Facts request={r} />
              </div>
              <div className="help-row-count">
                <strong>{r.asks}</strong>
                <span>{tr(locale, 'lượt hỏi', r.asks === 1 ? 'ask' : 'asks')}</span>
              </div>
            </div>
            <div className="help-row-actions">
              <span className="alt-muted">
                {tr(locale, 'Hỏi gần nhất: ', 'Last asked: ')}{roughTime(r.last_asked_at, locale)}
              </span>
              <CommentCount n={r.comments} />
            </div>
          </li>
        ))}
      </ol>
    </section>
  )
}

// The maker and the file of a Windows program, what people use it for, and the apps already suggested.
function Facts({ request }) {
  const { locale } = useLocale()
  const file = request.file_name && request.file_name !== request.name
  return (
    <>
      {(request.vendor || file) && (
        <p className="help-row-meta">
          {request.vendor}{request.vendor && file && ' · '}{file && <span className="help-file">{request.file_name}</span>}
        </p>
      )}
      {request.notes?.length > 0 && (
        <p className="help-row-said">{tr(locale, 'Dùng để: ', 'Used for: ')}{request.notes.join('; ')}</p>
      )}
      {request.suggested?.length > 0 && (
        <p className="help-row-said">
          {tr(locale, 'Đã gợi ý: ', 'Suggested: ')}{request.suggested.map(app => app.name).join(', ')}
        </p>
      )}
    </>
  )
}

// The requests this member helped with. Asked once a visit (it needs the API and the database), and again after a
// suggestion or comment of theirs: each of those opens the page anew.
function Helped() {
  const { locale } = useLocale()
  const [helped, setHelped] = useState(null)
  useEffect(() => { api.getHelped().then(r => setHelped(r.helped)).catch(() => setHelped([])) }, [])
  if (!helped?.length) return null
  return (
    <section className="help-mine">
      <h2 className="alts-h2">{tr(locale, 'Bạn đã tìm hộ', 'You helped with')}</h2>
      <ul>
        {helped.map(r => (
          <li key={r.id}>
            <Link to={`/community-help/${r.id}`}>{r.name}</Link>
            <span className="alt-muted">
              {[
                r.suggested.length > 0 && tr(locale, `Bạn gợi ý ${r.suggested.join(', ')}`, `You suggested ${r.suggested.join(', ')}`),
                r.comments > 0 && tr(locale, `Bạn viết ${r.comments} bình luận`, r.comments === 1 ? 'You wrote 1 comment' : `You wrote ${r.comments} comments`),
                { searching: tr(locale, 'Vẫn đang tìm', 'Still being looked for'), found: tr(locale, 'Đã tìm được', 'Found'),
                  no_linux: tr(locale, 'Chưa có bản Linux', 'No Linux version yet') }[r.state],
              ].filter(Boolean).join('. ')}.
            </span>
          </li>
        ))}
      </ul>
    </section>
  )
}

// The app itself, or one that does its job, from the site's apps; one not on the site yet is sent with Submit an app
// first.
function SuggestBox({ request, onSuggested }) {
  const { locale } = useLocale()
  const { canContribute } = useContributor()
  const [state, setState] = useState('')
  if (!canContribute) return <ContributeNotice action={tr(locale, 'gợi ý app', 'suggest apps')} />
  const pick = async (app) => {
    setState('')
    try {
      await api.suggestForRequest(request.id, app.id)
      forgetHelp()
      setState(tr(locale, `Đã gợi ý ${app.name}. Cảm ơn bạn!`, `You suggested ${app.name}. Thank you!`))
      onSuggested(app)
    } catch {
      setState(tr(locale, 'Chưa gửi được, thử lại sau.', 'Could not send; try again later.'))
    }
  }
  return (
    <div className="help-suggest">
      <AppPicker onPick={pick} />
      <p className="alt-muted">
        {tr(locale, 'App chưa có trên trang? ', 'Not on the site yet? ')}
        <Link to="/submit">{tr(locale, 'Gửi app mới', 'Submit the app')}</Link>
        {tr(locale, ', duyệt xong thì quay lại gợi ý.', ', then suggest it here once it is approved.')}
      </p>
      {state && <p className="alt-notice" role="status">{state}</p>}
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

// One request: who needs it, the apps suggested, and the comments. The App Center opens this page after someone asked,
// and from "Tìm hộ người khác".
export function HelpRequest() {
  const { id } = useParams()
  const { locale } = useLocale()
  const [request, setRequest] = useState(null)
  const [error, setError] = useState(null)
  useEffect(() => {
    let left = false
    setRequest(null)
    setError(null)
    // The list holds nearly every request that has a page; the API answers for the others (waiting for a moderator,
    // or answered long ago).
    getHelp().catch(() => null)
      .then(help => (help && findRequest(help, id)) || api.getHelpRequest(id))
      .then(found => { if (!left) setRequest(found) })
      .catch(err => { if (!left) setError(err.status || 500) })
    return () => { left = true }
  }, [id])

  const back = (
    <Link to="/community-help" className="alt-back"><IconArrowLeft /> {tr(locale, 'Cộng đồng giúp tìm', 'Community help')}</Link>
  )
  if (error) {
    return (
      <div className="alts container">
        {back}
        <h1 className="sw-title">
          {error === 404 ? tr(locale, 'Không tìm thấy yêu cầu này', 'Request not found') : tr(locale, 'Chưa tải được', 'Could not load')}
        </h1>
      </div>
    )
  }
  if (!request) return <div className="alts container">{back}<Loading /></div>

  if (request.state === 'pending') {
    return (
      <div className="alts container sw-page">
        {back}
        <h1 className="sw-title">{tr(locale, 'Đã nhận lời nhờ của bạn', 'Your request is in')}</h1>
        <p className="alts-lead">
          {tr(locale,
            'Người kiểm duyệt xem tên trước, rồi lời nhờ hiện trên trang Cộng đồng giúp tìm để mọi người gợi ý và viết hướng dẫn.',
            'A moderator reads the name first; then the request shows on the Community help page for everyone to suggest apps and write down how to install it.')}
        </p>
        <p className="alt-muted">{tr(locale, `${request.asks} lượt hỏi.`, request.asks === 1 ? 'Asked once.' : `Asked ${request.asks} times.`)}</p>
      </div>
    )
  }

  const suggested = (app) => setRequest(r => (r.suggested?.some(s => s.slug === app.slug) ? r
    : { ...r, suggested: [...(r.suggested || []), { slug: app.slug, name: app.name, votes: 1 }] }))
  const answered = request.state !== 'searching'

  return (
    <div className="alts container sw-page">
      {back}
      <h1 className="sw-title">{request.name}</h1>
      <Facts request={{ ...request, suggested: [] }} />
      <p className="alt-muted">
        {tr(locale, `${request.asks} lượt hỏi, gần nhất: ${roughTime(request.last_asked_at, locale).toLowerCase()}`,
          `${request.asks === 1 ? 'Asked once' : `Asked ${request.asks} times`}, last: ${roughTime(request.last_asked_at, locale).toLowerCase()}`)}
      </p>
      {answered && (
        <p className="alt-notice">
          {request.state === 'no_linux'
            ? tr(locale, 'App này chưa có bản Linux.', 'This app has no Linux version yet.')
            : <>{tr(locale, 'Đã tìm được: ', 'Found: ')}<Answer request={request} /></>}
        </p>
      )}

      <section className="sw-section">
        <h2 className="alts-h2">{tr(locale, 'App được gợi ý', 'Suggested apps')}</h2>
        {request.suggested?.length > 0 ? (
          <ul className="help-suggested">
            {request.suggested.map(app => (
              <li key={app.slug}>
                <Link to={`/app/${app.slug}`}>{app.name}</Link>
                {app.votes > 1 && <span className="alt-muted">{tr(locale, `${app.votes} phiếu`, `${app.votes} votes`)}</span>}
              </li>
            ))}
          </ul>
        ) : (
          <p className="alt-muted">{tr(locale, `Bản Linux của ${request.name}, hoặc app làm được việc tương tự, là app nào?`,
            `Which app is ${request.name} on Linux, or does the same job?`)}</p>
        )}
        {request.suggested?.length > 0 && request.software && (
          <p className="alt-muted">
            <Link to={`/alternatives/${request.software}`}>{tr(locale, 'Bình chọn app nào thay được', 'Vote for the app that replaces it')}</Link>
          </p>
        )}
        {(!answered || request.kind !== 'app') && <SuggestBox request={request} onSuggested={suggested} />}
      </section>

      <Comments requestId={request.id} />
    </div>
  )
}
