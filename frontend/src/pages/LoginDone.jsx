import { useEffect, useRef, useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { useLocale } from '../i18n/useLocale.jsx'
import { useAuth } from '../hooks/useAuth.jsx'
import { getMeWith } from '../lib/api'
import { safeNext, tr } from '../lib/alt'
import './Auth.css'

// Back from VNLF ID. index.html already moved the fragment (token, next, h) to sessionStorage before any
// other script ran. The token counts only if h matches the value this tab sent when it started.
function takeResult() {
  const raw = sessionStorage.getItem('vnlf-done') ?? window.location.hash.slice(1)
  sessionStorage.removeItem('vnlf-done')
  if (window.location.hash) window.history.replaceState(window.history.state, '', window.location.pathname)
  const params = new URLSearchParams(raw)
  const sent = sessionStorage.getItem('vnlf-h')
  const ok = !!sent && params.get('h') === sent && !!params.get('token')
  if (ok) sessionStorage.removeItem('vnlf-h')
  return ok ? { token: params.get('token'), next: safeNext(params.get('next')) } : null
}

export default function LoginDone() {
  const { locale } = useLocale()
  const { login } = useAuth()
  const navigate = useNavigate()
  const [failed, setFailed] = useState(false)
  // Read once: React may run the effect twice in development.
  const result = useRef(undefined)
  if (result.current === undefined) result.current = takeResult()

  useEffect(() => {
    const got = result.current
    if (!got) {
      setFailed(true)
      return
    }
    getMeWith(got.token)
      .then(({ user }) => {
        // /me gives email_verified as 0/1; the rest of the site expects true/false.
        login({ ...user, email_verified: !!user.email_verified }, got.token)
        navigate(got.next, { replace: true })
      })
      .catch(() => setFailed(true))
  }, [login, navigate])

  return (
    <div className="auth-page">
      <div className="auth-card card">
        <p className="text-muted" style={{ textAlign: 'center' }}>
          {failed ? (
            <>
              {tr(locale, 'Chưa đăng nhập được. ', 'Sign-in did not finish. ')}
              <Link to="/login">{tr(locale, 'Thử lại', 'Try again')}</Link>
            </>
          ) : (
            tr(locale, 'Đang đăng nhập…', 'Signing in…')
          )}
        </p>
      </div>
    </div>
  )
}
