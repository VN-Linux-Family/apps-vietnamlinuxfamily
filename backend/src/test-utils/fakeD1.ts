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

export function fakeD1(): D1Database {
  const db = new DatabaseSync(':memory:')
  db.exec(readFileSync(new URL('../../schema.sql', import.meta.url), 'utf8'))
  return {
    prepare: (sql: string) => new Statement(db, sql),
    batch: async (stmts: Statement[]) => Promise.all(stmts.map((s) => s.run())),
  } as unknown as D1Database
}
