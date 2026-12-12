import { Navigate, useSearchParams } from 'react-router-dom'
import { useLocale } from '../i18n/useLocale.jsx'
import { useAuth } from '../hooks/useAuth.jsx'
import { VNLF_ID, signInHref } from '../lib/api'
import { loginStep, safeNext, tr } from '../lib/alt'
import { SignInNow } from '../components/SignIn'
import './Auth.css'

// Why the last sign-in came back here (?error= from the API's VNLF ID callback).
const ERRORS = {
  vnlf: ['Chưa đăng nhập được. Bạn bấm nút bên dưới thử lại nhé.', 'Sign-in did not finish. Please press the button below again.'],
  apps_unconfirmed: [
    'Email này đã có một tài khoản khác trên trang ứng dụng, mà tài khoản đó chưa từng xác nhận email, nên bọn mình không tự gộp. Bạn nhắn bọn mình để gộp giúp nhé.',
    'This email already has another account on the apps site that never confirmed it, so we did not join them. Contact us and we will.',
  ],
  vnlf_unconfirmed: [
    'Email này đã có tài khoản trên trang ứng dụng. Bạn xác nhận email ở trang tài khoản VNLF trước (bấm gửi lại thư xác nhận, mở link trong thư), rồi đăng nhập lại.',
    'This email already has an apps site account. Confirm your email on your VNLF account page first (send the confirmation email again, open its link), then sign in again.',
  ],
  vnlf_conflict: [
    'Tài khoản trang ứng dụng này đã gắn với một tài khoản VNLF khác. Bạn nhắn bọn mình để gộp giúp nhé.',
    'This apps site account is already joined to another VNLF account. Contact us to sort it out.',
  ],
}

// The card for /login with a message, and for the pages old account emails link to; its button goes to VNLF ID.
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
  const code = params.get('error')
  const error = ERRORS[code]
  const step = loginStep({ isLoggedIn, code, known: !!error })
  // Already signed in (for example Back from VNLF ID into an old callback): go on.
  if (step === 'next') return <Navigate to={next} replace />
  // Nothing to say: straight on to VNLF ID, no page in between.
  if (step === 'sign-in') return <SignInNow next={next} />
  // The last sign-in came back with a reason: show it, and "Thử lại" signs in again.
  return (
    <VnlfCard
      title={tr(locale, 'Đăng nhập', 'Sign in')}
      button={tr(locale, 'Thử lại', 'Try again')}
      href={signInHref(next)}
      error={
        error && (
          <>
            {tr(locale, error[0], error[1])}
            {code === 'vnlf_unconfirmed' && (
              <>
                {' '}
                <a href={`${VNLF_ID}/account?lang=${locale === 'vi' ? 'vi' : 'en'}`} style={{ color: 'inherit', fontWeight: 600, textDecoration: 'underline' }}>{tr(locale, 'Mở trang tài khoản VNLF', 'Open your VNLF account')}</a>
              </>
            )}
          </>
        )
      }
      footer={
        <p className="auth-switch">
          {tr(locale, 'Chưa có tài khoản? ', 'No account yet? ')}
          <a href={signInHref(next, { screen: 'register' })} rel="nofollow">{tr(locale, 'Tạo tài khoản VNLF', 'Create a VNLF account')}</a>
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
