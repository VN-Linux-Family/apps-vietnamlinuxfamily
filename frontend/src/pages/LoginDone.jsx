import { useEffect, useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { useLocale } from '../i18n/useLocale.jsx'
import { useAuth } from '../hooks/useAuth.jsx'
import { getMeWith } from '../lib/api'
import { safeNext, tr } from '../lib/alt'
import './Auth.css'

// Back from VNLF ID: the API put this site's token in the URL fragment (#token=…&next=…).
export default function LoginDone() {
  const { locale } = useLocale()
  const { login } = useAuth()
  const navigate = useNavigate()
  const [failed, setFailed] = useState(false)

  useEffect(() => {
    const params = new URLSearchParams(window.location.hash.slice(1))
    const token = params.get('token')
    const next = safeNext(params.get('next'))
    // The token must not stay in the address bar or the history.
    window.history.replaceState(null, '', window.location.pathname)
    if (!token) {
      setFailed(true)
      return
    }
    getMeWith(token)
      .then(({ user }) => {
        // /me gives email_verified as 0/1; the rest of the site expects true/false.
        login({ ...user, email_verified: !!user.email_verified }, token)
        navigate(next, { replace: true })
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
