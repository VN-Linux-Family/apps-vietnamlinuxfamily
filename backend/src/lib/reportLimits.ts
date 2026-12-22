// Limits for what CaramOS computers send without an account (POST /api/installers/report, POST /api/app-requests):
// report_limits (migrations/0002). No imports, so `npm test` can load it.

const REPORTS_PER_HOUR = 30
// New app names of one sender that show at once in a day; the ones after wait for a moderator.
export const NAMES_PER_DAY = 5

// Counts a report for this sender: 'too_many' past the hourly limit, 'new' the first time today
// for this software, 'seen' when it was already counted today (the history and count stay as they are).
export async function countReport(db: D1Database, who: string, group: string): Promise<'too_many' | 'new' | 'seen'> {
  const hour = `hour:${new Date().toISOString().slice(0, 13)}`
  const counter = await db.prepare(`INSERT INTO report_limits (who, what) VALUES (?, ?)
    ON CONFLICT (who, what) DO UPDATE SET count = count + 1 RETURNING count`).bind(who, hour).first<{ count: number }>()
  if ((counter?.count || 0) > REPORTS_PER_HOUR) return 'too_many'
  const seen = await db.prepare(`INSERT OR IGNORE INTO report_limits (who, what) VALUES (?, ?)`).bind(who, `seen:${group}`).run()
  if (Math.random() < 0.05) {
    await db.prepare(`DELETE FROM report_limits WHERE created_at < datetime('now', '-2 days')`).run()
  }
  return seen.meta.changes ? 'new' : 'seen'
}

// Counts a new app name of this sender (who changes every day): whether it may show at once.
export async function mayName(db: D1Database, who: string): Promise<boolean> {
  const counter = await db.prepare(`INSERT INTO report_limits (who, what) VALUES (?, 'names')
    ON CONFLICT (who, what) DO UPDATE SET count = count + 1 RETURNING count`).bind(who).first<{ count: number }>()
  return (counter?.count || 0) <= NAMES_PER_DAY
}
