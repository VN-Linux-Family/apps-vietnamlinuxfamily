// Signing in goes straight to VNLF ID from wherever the visitor is, with no page of ours in between.
import { useLayoutEffect } from 'react'
import { useLocation } from 'react-router-dom'
import { useLocale } from '../i18n/useLocale.jsx'
import { hereOf, leavingFor, signIn, signInHref } from '../lib/api'
import { tr } from '../lib/alt'
import '../pages/Auth.css'

// A link to VNLF ID that comes back to this page (or to next). screen="register" opens account creation first.
export function SignInLink({ next, screen, children, ...props }) {
  const location = useLocation()
  return (
    <a href={signInHref(next ?? hereOf(location.pathname, location.search), { screen })} rel="nofollow" {...props}>
      {children}
    </a>
  )
}

// For a page that needs an account, opened signed out: it leaves for VNLF ID by itself, before it paints,
// and comes back here (or to next). Shown for the moment the browser takes to get there.
export function SignInNow({ next, screen }) {
  const { locale } = useLocale()
  const location = useLocation()
  const target = next ?? hereOf(location.pathname, location.search)
  useLayoutEffect(() => {
    signIn(target, { auto: true, screen })
  }, [target, screen])
  // Signing out from this page: it is on its way to VNLF ID's sign-out instead.
  if (leavingFor() === 'sign-out') return null
  return (
    <div className="auth-page">
      <div className="auth-card card">
        <p className="text-muted" style={{ textAlign: 'center' }}>
          {tr(locale, 'Đang mở trang đăng nhập VNLF…', 'Opening VNLF sign-in…')}
        </p>
      </div>
    </div>
  )
}
