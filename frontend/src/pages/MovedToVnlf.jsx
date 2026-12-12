import { Navigate, useSearchParams } from 'react-router-dom'
import { useLocale } from '../i18n/useLocale.jsx'
import { useAuth } from '../hooks/useAuth.jsx'
import { VNLF_ID } from '../lib/api'
import { safeNext, tr } from '../lib/alt'
import { SignInNow } from '../components/SignIn'
import { VnlfCard } from './Login'

// Registration, passwords and email confirmation moved to VNLF ID. These pages (and the links in old
// emails) point there; /register goes straight on to VNLF ID's account creation.
const PAGES = {
  forgot: {
    title: ['Quên mật khẩu', 'Forgot password'],
    text: [
      'Mật khẩu giờ đặt lại ở VNLF ID. Tài khoản cũ của trang ứng dụng cũng đặt lại ở đó, bằng đúng email cũ.',
      'Passwords are reset at VNLF ID now, old apps site accounts too, with the same email.',
    ],
    button: ['Đặt lại mật khẩu', 'Reset the password'],
    path: '/forgot',
  },
  account: {
    title: ['Tài khoản đã chuyển sang VNLF ID', 'Accounts moved to VNLF ID'],
    text: [
      'Link trong thư cũ không còn dùng được. Bạn xác nhận email và đổi mật khẩu ở trang tài khoản VNLF.',
      'Links in older emails no longer work. Confirm your email and change your password on your VNLF account page.',
    ],
    button: ['Mở trang tài khoản VNLF', 'Open your VNLF account'],
    path: '/account',
  },
}

export default function MovedToVnlf({ page }) {
  const { locale } = useLocale()
  const { isLoggedIn } = useAuth()
  const [params] = useSearchParams()
  if (page === 'register') {
    const next = safeNext(params.get('next'))
    return isLoggedIn ? <Navigate to={next} replace /> : <SignInNow next={next} screen="register" />
  }
  const p = PAGES[page]
  const lang = locale === 'vi' ? 'vi' : 'en'
  const href = `${VNLF_ID}${p.path}?lang=${lang}`
  return (
    <VnlfCard title={tr(locale, ...p.title)} button={tr(locale, ...p.button)} href={href}>
      <p className="text-muted">{tr(locale, ...p.text)}</p>
    </VnlfCard>
  )
}
