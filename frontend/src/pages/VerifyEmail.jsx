import { useEffect, useRef, useState } from 'react'
import { Link, useSearchParams } from 'react-router-dom'
import { useLocale } from '../i18n/useLocale.jsx'
import { useAuth } from '../hooks/useAuth.jsx'
import { api } from '../lib/api'
import { tr } from '../lib/alt'
import { ContributeNotice } from '../components/alt/parts'
import './Auth.css'

// The link in the verification email: /verify?token=...
export default function VerifyEmail() {
  const { locale } = useLocale()
  const [params] = useSearchParams()
  const { user, token, login, isLoggedIn } = useAuth()
  const [state, setState] = useState('working')
  const started = useRef(false)

  useEffect(() => {
    if (started.current) return
    started.current = true
    const code = params.get('token')
    if (!code) { setState('failed'); return }
    api.verifyEmail(code)
      .then(() => {
        setState('done')
        if (isLoggedIn) login({ ...user, email_verified: true }, token)
      })
      .catch(() => setState(user?.email_verified ? 'done' : 'failed'))
  }, [params, isLoggedIn, login, token, user])

  return (
    <div className="auth-page">
      <div className="auth-card card">
        <div className="auth-header">
          <h1>{tr(locale, 'Xác nhận email', 'Verify email')}</h1>
        </div>
        {state === 'working' && <p>{tr(locale, 'Đang xác nhận...', 'Verifying...')}</p>}
        {state === 'done' && (
          <>
            <p>{tr(locale, 'Email của bạn đã được xác nhận. Giờ bạn có thể bỏ phiếu, thêm app và gợi ý cho cộng đồng.', 'Your email is verified. You can now vote, add apps and help the community.')}</p>
            <p><Link to="/alternatives">{tr(locale, 'Đến trang Phần mềm thay thế', 'Go to Alternatives')}</Link></p>
            {!isLoggedIn && <p><Link to="/login">{tr(locale, 'Đăng nhập', 'Sign in')}</Link></p>}
          </>
        )}
        {state === 'failed' && (
          <>
            <p>{tr(locale, 'Link này không còn dùng được: có thể nó đã được dùng rồi, hoặc bạn đã xin thư mới.', 'This link no longer works: it may have been used already, or a newer email was sent.')}</p>
            <ContributeNotice action={tr(locale, 'góp ý', 'contribute')} />
          </>
        )}
      </div>
    </div>
  )
}
