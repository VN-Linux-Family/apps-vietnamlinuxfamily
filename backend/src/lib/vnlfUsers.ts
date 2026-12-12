// The apps user row for a VNLF ID account (rules in planUserLink). Imports carry .ts so `node --test`
// can load this file as it is; esbuild bundles it the same.
import { planUserLink, type Refusal, type Row, type VnlfClaims } from './vnlfId.ts'
import type { User } from '../types.ts'

// The owner's address gets the admin role on a new row, as registration did.
const ADMIN_EMAIL = 'ledungb11@gmail.com'

export type UserResult = { user: User } | { refuse: Refusal }

const ROW = 'SELECT id, email_verified, vnlf_sub FROM users WHERE '

export async function userForClaims(db: D1Database, claims: VnlfClaims): Promise<UserResult> {
  const email = claims.email?.trim().toLowerCase() || undefined
  const one = (where: string, value: string | undefined) =>
    value ? db.prepare(ROW + where).bind(value).first<Row>() : Promise.resolve(null)
  const [bySub, byLegacy, byEmail] = await Promise.all([
    one('vnlf_sub = ?', claims.sub),
    one('id = ?', claims.legacy_id),
    one('email = ?', email),
  ])
  const plan = planUserLink({ ...claims, email }, { bySub, byLegacy, byEmail })
  if ('refuse' in plan) return plan

  let id: string
  if ('use' in plan) {
    id = plan.use
  } else if ('link' in plan) {
    const linked = await db
      .prepare("UPDATE users SET vnlf_sub = ?1, updated_at = datetime('now') WHERE id = ?2 AND (vnlf_sub IS NULL OR vnlf_sub = ?1)")
      .bind(claims.sub, plan.link)
      .run()
    if (!linked.meta.changes) return { refuse: 'conflict' }
    id = plan.link
  } else {
    if (!email) return { refuse: 'vnlf_unconfirmed' }
    id = crypto.randomUUID().replace(/-/g, '')
    const name = (claims.name?.trim() || email.split('@')[0]).slice(0, 80)
    const role = email === ADMIN_EMAIL && claims.email_verified === true ? 'admin' : 'user'
    const made = await db
      .prepare(
        "INSERT INTO users (id, email, password_hash, salt, display_name, role, email_verified, vnlf_sub) VALUES (?, ?, '', '', ?, ?, ?, ?) ON CONFLICT DO NOTHING",
      )
      .bind(id, email, name, role, claims.email_verified === true ? 1 : 0, claims.sub)
      .run()
    if (!made.meta.changes) {
      // Two sign-ins at once: the other one made the row.
      const mine = await one('vnlf_sub = ?', claims.sub)
      if (!mine) return { refuse: 'conflict' }
      id = mine.id
    }
  }
  if (claims.email_verified === true) {
    // The email is proven now: site tokens handed out before (maybe to whoever typed this address first)
    // stop working, through token_version.
    await db
      .prepare("UPDATE users SET email_verified = 1, token_version = token_version + 1, updated_at = datetime('now') WHERE id = ? AND email_verified = 0")
      .bind(id)
      .run()
  }
  const user = await db.prepare('SELECT * FROM users WHERE id = ?').bind(id).first<User>()
  return user ? { user } : { refuse: 'conflict' }
}

