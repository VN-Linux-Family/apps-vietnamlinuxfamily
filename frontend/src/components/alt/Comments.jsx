// The comments on a community help request: how someone got the app to work, or what they use in its place. They are read
// from a static file (lib/help.js); a change answers with the comments as they are now, so nothing is read again.
import { useEffect, useState } from 'react'
import { useLocale } from '../../i18n/useLocale.jsx'
import { api } from '../../lib/api'
import { roughTime, tr } from '../../lib/alt'
import { authorKey, commentParts, forgetHelp, getComments, hasCommands } from '../../lib/help'
import { ContributeNotice, Loading, useContributor } from './parts'

const MAX = 2000

export default function Comments({ requestId }) {
  const { locale } = useLocale()
  const { canContribute, user } = useContributor()
  const [comments, setComments] = useState(null)
  const [me, setMe] = useState('')
  const [text, setText] = useState('')
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState('')
  const [reported, setReported] = useState([])
  const moderates = user?.role === 'admin' || user?.role === 'moderator'

  useEffect(() => {
    let left = false
    getComments(requestId).then(list => { if (!left) setComments(list) })
      .catch(() => { if (!left) { setComments([]); setError(tr(locale, 'Chưa tải được bình luận. Thử tải lại trang.', 'Could not load the comments. Try reloading the page.')) } })
    return () => { left = true }
  }, [requestId]) // eslint-disable-line react-hooks/exhaustive-deps
  useEffect(() => { if (user?.id) authorKey(user.id).then(setMe); else setMe('') }, [user?.id])

  const change = async (work) => {
    setBusy(true)
    setError('')
    try {
      const res = await work()
      if (res.comments) {
        setComments(res.comments)
        forgetHelp()
      }
      return true
    } catch (err) {
      setError({
        rate_limited: tr(locale, 'Bạn viết nhiều quá rồi, lát nữa viết tiếp nhé.', 'That is a lot of comments; try again in a while.'),
        duplicate: tr(locale, 'Bạn vừa viết câu này rồi.', 'You have just said that.'),
      }[err.code] || tr(locale, 'Chưa gửi được, thử lại sau.', 'Could not send; try again later.'))
      return false
    } finally {
      setBusy(false)
    }
  }
  const send = async (e) => {
    e.preventDefault()
    if (await change(() => api.addComment(requestId, text))) setText('')
  }
  const remove = (comment) => {
    if (window.confirm(tr(locale, 'Xóa bình luận này?', 'Delete this comment?'))) change(() => api.deleteComment(comment.id))
  }
  const report = async (comment) => {
    if (await change(() => api.reportComment(comment.id))) setReported(ids => [...ids, comment.id])
  }

  return (
    <section className="sw-section help-comments">
      <h2 className="alts-h2">
        {tr(locale, 'Bình luận', 'Comments')}{comments?.length > 0 && <span className="alt-muted"> {comments.length}</span>}
      </h2>
      {!comments && <Loading />}
      {comments?.length === 0 && !error && (
        <p className="alt-muted">{tr(locale, 'Chưa có ai viết. Bạn cài được rồi thì chỉ mọi người với nhé.', 'Nobody has written yet. If you got it working, tell the others how.')}</p>
      )}
      {comments && hasCommands(comments) && (
        <p className="alt-notice">
          {tr(locale, 'Lệnh trong bình luận do thành viên viết, nhóm CaramOS chưa kiểm tra. Bạn chỉ chạy khi hiểu lệnh đó làm gì.',
            'Members wrote the commands below; the CaramOS team has not checked them. Run one only if you know what it does.')}
        </p>
      )}
      {comments?.length > 0 && (
        <ol className="help-comment-list">
          {comments.map(c => (
            <li key={c.id}>
              <p className="help-comment-by">
                <strong>{c.name}</strong>
                {c.team && <span>{tr(locale, 'Người kiểm duyệt', 'Moderator')}</span>}
                <span>{roughTime(c.at, locale)}</span>
              </p>
              <p className="help-comment-text">
                {commentParts(c.text).map((part, i) => (part.href
                  ? <a key={i} href={part.href} target="_blank" rel="nofollow ugc noopener noreferrer">{part.text}</a>
                  : <span key={i}>{part.text}</span>))}
              </p>
              {canContribute && (
                <p className="help-comment-actions">
                  {(c.by === me || moderates) && (
                    <button type="button" className="alt-link-btn" disabled={busy} onClick={() => remove(c)}>{tr(locale, 'Xóa', 'Delete')}</button>
                  )}
                  {c.by !== me && (reported.includes(c.id)
                    ? <span className="alt-muted">{tr(locale, 'Đã báo cáo', 'Reported')}</span>
                    : <button type="button" className="alt-link-btn" disabled={busy} onClick={() => report(c)}>{tr(locale, 'Báo cáo', 'Report')}</button>)}
                </p>
              )}
            </li>
          ))}
        </ol>
      )}
      {error && <p className="alt-notice" role="alert">{error}</p>}
      {canContribute ? (
        <form className="help-comment-form" onSubmit={send}>
          <label htmlFor="help-comment">{tr(locale, 'Viết bình luận', 'Write a comment')}</label>
          <textarea id="help-comment" className="input" value={text} onChange={e => setText(e.target.value)} maxLength={MAX} rows={4}
            placeholder={tr(locale, 'Ví dụ: tải bản .deb trên trang của hãng, mở bằng App Center rồi bấm Cài đặt.', 'For example: download the .deb from the maker’s site, open it with the App Center, press Install.')} />
          <button type="submit" className="btn btn-primary btn-sm" disabled={busy || text.trim().length < 2}>
            {busy ? tr(locale, 'Đang gửi…', 'Sending…') : tr(locale, 'Gửi', 'Send')}
          </button>
        </form>
      ) : <ContributeNotice action={tr(locale, 'viết bình luận', 'write a comment')} />}
    </section>
  )
}
