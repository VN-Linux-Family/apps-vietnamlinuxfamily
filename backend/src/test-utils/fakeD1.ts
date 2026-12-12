// A small D1 stand-in on node:sqlite for `node --test`: prepare/bind/first/run/all and batch, which
// is all the code under test uses. Test-only; the Worker never imports it.
import { readFileSync } from 'node:fs'
import { DatabaseSync } from 'node:sqlite'

type Value = string | number | null

class Statement {
  private db: DatabaseSync
  private sql: string
  private values: Value[]
  constructor(db: DatabaseSync, sql: string, values: Value[] = []) {
    this.db = db
    this.sql = sql
    this.values = values
  }
  bind(...values: unknown[]) {
    return new Statement(this.db, this.sql, values.map((v) => (v === undefined ? null : (v as Value))))
  }
  async first<T>(): Promise<T | null> {
    return ((this.db.prepare(this.sql).get(...this.values) as T | undefined) ?? null)
  }
  async all<T>(): Promise<{ results: T[] }> {
    return { results: this.db.prepare(this.sql).all(...this.values) as T[] }
  }
  async run() {
    const r = this.db.prepare(this.sql).run(...this.values)
    return { success: true, meta: { changes: Number(r.changes), last_row_id: Number(r.lastInsertRowid) } }
  }
}

// migrations: files of migrations/ to run after schema.sql, for tables it does not have (help_requests is in
// 0002). schema.sql already has the columns later migrations added to its own tables: those statements are skipped.
export function fakeD1(migrations: string[] = []): D1Database {
  const db = new DatabaseSync(':memory:')
  db.exec(readFileSync(new URL('../../schema.sql', import.meta.url), 'utf8'))
  for (const file of migrations) {
    const sql = readFileSync(new URL(`../../migrations/${file}`, import.meta.url), 'utf8')
      .split('\n').filter((line) => !line.trimStart().startsWith('--')).join('\n')
    for (const statement of sql.split(/;\s*(?:\n|$)/).map((s) => s.trim()).filter(Boolean)) {
      try {
        db.exec(statement)
      } catch (error) {
        if (!/duplicate column name/.test(String(error))) throw error
      }
    }
  }
  return {
    prepare: (sql: string) => new Statement(db, sql),
    batch: async (stmts: Statement[]) => Promise.all(stmts.map((s) => s.run())),
  } as unknown as D1Database
}
