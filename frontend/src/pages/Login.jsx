import { Navigate, useSearchParams } from 'react-router-dom'
import { useLocale } from '../i18n/useLocale.jsx'
import { useAuth } from '../hooks/useAuth.jsx'
import { vnlfStartUrl } from '../lib/api'
import { safeNext, tr } from '../lib/alt'
import './Auth.css'

// Why the last sign-in came back here (?error= from the API's VNLF ID callback).
const ERRORS = {
  vnlf: ['Chưa đăng nhập được. Bạn bấm nút bên dưới thử lại nhé.', 'Sign-in did not finish. Please press the button below again.'],
  email_unproven: [
    'Email này đã có một tài khoản khác trên trang ứng dụng mà chưa được xác nhận, nên bọn mình chưa tự gộp hai tài khoản. Bạn đăng nhập bằng đúng email và mật khẩu cũ của trang ứng dụng, hoặc nhắn bọn mình để gộp giúp.',
    'This email already has another, unconfirmed account on the apps site, so the two were not joined. Sign in with the old apps site email and password, or contact us to join them.',
  ],
  vnlf_conflict: [
    'Tài khoản trang ứng dụng này đã gắn với một tài khoản VNLF khác. Bạn nhắn bọn mình để gộp giúp nhé.',
    'This apps site account is already joined to another VNLF account. Contact us to sort it out.',
  ],
}

// Sign-in and registration pages share this card; both go to VNLF ID.
export function VnlfCard({ title, children, button, href, error, footer }) {
  return (
    <div className="auth-page">
      <div className="auth-card card">
        <div className="auth-header">
          <img src="/vnlf-logo.png" alt="VNLF" className="auth-logo" style={{ width: 48, height: 48 }} />
          <h1>{title}</h1>
        </div>
        <div className="auth-form">
          {error && <div className="auth-error">{error}</div>}
          {children}
          <a href={href} className="btn btn-primary auth-submit">{button}</a>
          {footer}
        </div>
      </div>
    </div>
  )
}

export default function Login() {
  const { locale } = useLocale()
  const { isLoggedIn } = useAuth()
  const [params] = useSearchParams()
  const next = safeNext(params.get('next'))
  const error = ERRORS[params.get('error')]
  // Already signed in (for example Back from VNLF ID into an old callback): go on.
  if (isLoggedIn) return <Navigate to={next} replace />
  return (
    <VnlfCard
      title={tr(locale, 'Đăng nhập', 'Sign in')}
      button={tr(locale, 'Đăng nhập bằng tài khoản VNLF', 'Sign in with your VNLF account')}
      href={vnlfStartUrl(next)}
      error={error && tr(locale, error[0], error[1])}
      footer={
        <p className="auth-switch">
          {tr(locale, 'Chưa có tài khoản? ', 'No account yet? ')}
          <a href={vnlfStartUrl(next, 'register')}>{tr(locale, 'Tạo tài khoản VNLF', 'Create a VNLF account')}</a>
        </p>
      }
    >
      <p className="text-muted">
        {tr(
          locale,
          'Trang ứng dụng giờ dùng tài khoản VNLF, cũng là tài khoản đăng nhập App Center trên CaramOS. Tài khoản cũ của trang ứng dụng vẫn dùng được, với đúng email và mật khẩu cũ.',
          'The apps site now uses your VNLF account, the same one the CaramOS App Center signs in with. Old apps site accounts still work with the same email and password.',
        )}
      </p>
    </VnlfCard>
  )
}
