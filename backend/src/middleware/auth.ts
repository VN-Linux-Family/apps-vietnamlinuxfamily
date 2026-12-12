// Auth middleware — extracts JWT from Authorization header
import { Context, Next } from 'hono'
import { verifyJWT } from '../lib/crypto'
import { jwksFor, tokenKind, verifyVnlfToken } from '../lib/vnlfId'
import { userForClaims } from '../lib/vnlfUsers'
import type { Env, JWTPayload } from '../types'

// Add user to Hono context
declare module 'hono' {
  interface ContextVariableMap {
    user: JWTPayload
  }
}

// The App Center signs in with VNLF ID and sends its access token (audience caramos-app-center);
// the website sends this site's own HS256 token. Both end up as the same user row.
const APP_CENTER = 'caramos-app-center'

type Bearer = { user: JWTPayload } | { error: string; code?: string }

async function bearerUser(c: Context<{ Bindings: Env }>, token: string): Promise<Bearer> {
  const invalid = { error: 'Invalid or expired token' }
  const kind = tokenKind(token)
  if (kind === 'apps') {
    const payload = await verifyJWT<JWTPayload>(token, c.env.JWT_SECRET)
    return payload ? { user: payload } : invalid
  }
  if (kind !== 'vnlf' || !c.env.VNLF_ISSUER) return invalid
  const issuer = c.env.VNLF_ISSUER
  const claims = await verifyVnlfToken(token, { issuer, audience: APP_CENTER, typ: 'at+jwt', jwks: jwksFor(issuer) })
  if (!claims) return invalid
  const found = await userForClaims(c.env.DB, claims)
  if ('refuse' in found) return { error: 'This email belongs to another account on the apps site', code: found.refuse }
  const now = Math.floor(Date.now() / 1000)
  const u = found.user
  return { user: { sub: u.id, email: u.email, role: u.role, display_name: u.display_name, iat: now, exp: now + 60 } }
}

// Required auth — returns 401 if missing/invalid
export async function requireAuth(c: Context<{ Bindings: Env }>, next: Next) {
  const auth = c.req.header('Authorization')
  if (!auth?.startsWith('Bearer ')) {
    return c.json({ error: 'Unauthorized' }, 401)
  }

  const found = await bearerUser(c, auth.slice(7))
  if ('error' in found) {
    return c.json(found, 401)
  }

  c.set('user', found.user)
  await next()
}

// Optional auth — sets user if present but doesn't require it
export async function optionalAuth(c: Context<{ Bindings: Env }>, next: Next) {
  const auth = c.req.header('Authorization')
  if (auth?.startsWith('Bearer ')) {
    const found = await bearerUser(c, auth.slice(7))
    if ('user' in found) {
      c.set('user', found.user)
    }
  }
  await next()
}

// Admin-only middleware (use after requireAuth)
export async function requireAdmin(c: Context<{ Bindings: Env }>, next: Next) {
  const user = c.get('user')
  if (user.role !== 'admin') {
    return c.json({ error: 'Admin access required' }, 403)
  }
  await next()
}

// Moderators and admins (use after requireAuth): approve names and notes, hide wrong entries.
export async function requireModerator(c: Context<{ Bindings: Env }>, next: Next) {
  const user = c.get('user')
  if (user.role !== 'admin' && user.role !== 'moderator') {
    return c.json({ error: 'Moderator access required' }, 403)
  }
  await next()
}

// A verified email (use after requireAuth) for anything other people will see: votes, proposals,
// notes. Read from the database, so it counts as soon as the link in the email is opened.
export async function requireVerified(c: Context<{ Bindings: Env }>, next: Next) {
  const user = c.get('user')
  const row = await c.env.DB.prepare('SELECT email_verified FROM users WHERE id = ?')
    .bind(user.sub).first<{ email_verified: number }>()
  if (!row?.email_verified) {
    return c.json({ error: 'Verify your email first', code: 'email_unverified' }, 403)
  }
  await next()
}
