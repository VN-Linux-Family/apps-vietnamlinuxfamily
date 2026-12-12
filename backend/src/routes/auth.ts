// Auth routes: the site's own token (refresh, me). Sign-in goes through VNLF ID (routes/vnlfAuth.ts).
import { Hono } from 'hono'
import { signJWT } from '../lib/crypto.ts'
import { requireAuth } from '../middleware/auth.ts'
import type { Env, User } from '../types'

const auth = new Hono<{ Bindings: Env }>()

// Accounts live in VNLF ID now (id.vietnamlinuxfamily.net): registration, passwords and email
// confirmation happen there, and this site signs people in through /api/auth/vnlf/start.
const CLOSED = ['/register', '/login', '/verify-email', '/forgot-password', '/reset-password', '/resend-verification']
for (const path of CLOSED) {
  auth.post(path, (c) =>
    c.json({ error: 'Accounts moved to VNLF ID', code: 'use_vnlf_id', url: c.env.VNLF_ISSUER || 'https://id.vietnamlinuxfamily.net' }, 410),
  )
}

// --- Me ---
// The CaramOS App Center keeps a member signed in while it is used: it trades its token for a new one (7 days)
// at most once a day. A member deleted meanwhile gets 401.
auth.post('/refresh', requireAuth, async (c) => {
  // A VNLF ID token is refreshed at VNLF ID; turning it into a 7-day site token would outlive a sign-out there.
  if (c.get('authKind') !== 'apps') return c.json({ error: 'Refresh this token at VNLF ID', code: 'use_vnlf_refresh' }, 401)
  const user = await c.env.DB.prepare('SELECT * FROM users WHERE id = ?').bind(c.get('user').sub).first<User>()
  if (!user) return c.json({ error: 'Invalid or expired token' }, 401)
  const token = await signJWT({
    sub: user.id,
    email: user.email,
    role: user.role,
    display_name: user.display_name,
    tv: user.token_version,
  }, c.env.JWT_SECRET)
  return c.json({
    token,
    user: {
      id: user.id,
      email: user.email,
      display_name: user.display_name,
      role: user.role,
      email_verified: !!user.email_verified,
    },
  })
})

auth.get('/me', requireAuth, async (c) => {
  const jwt = c.get('user')
  const user = await c.env.DB.prepare(
    'SELECT id, email, display_name, role, email_verified, created_at FROM users WHERE id = ?'
  ).bind(jwt.sub).first()
  if (!user) return c.json({ error: 'User not found' }, 404)
  return c.json({ user })
})

export default auth
