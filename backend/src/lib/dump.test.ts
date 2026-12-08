// Run: cd backend && yarn test
// The SQL runs on a real SQLite (node:sqlite) with schema.sql, through a small stand-in for the D1 binding.
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { createHash } from 'node:crypto'
import { DatabaseSync } from 'node:sqlite'
import { buildIndex, writeIndex, INDEX_KEY } from './dump.ts'

function database(): DatabaseSync {
  const db = new DatabaseSync(':memory:')
  db.exec(readFileSync(new URL('../../schema.sql', import.meta.url), 'utf8'))
  db.exec(`
    INSERT INTO users (id, email, password_hash, salt, display_name) VALUES ('u1', 'a@example.org', 'x', 'y', 'Admin');
    INSERT INTO categories (id, slug, name_vi, name_en) VALUES (1, 'office', 'Văn phòng', 'Office'), (2, 'games', 'Trò chơi', 'Games');
    INSERT INTO apps (id, slug, name, short_desc, short_desc_en, description, description_en, category_id, flatpak_id,
                      install_command, website_url, is_verified, avg_rating, review_count, user_id, created_at)
      VALUES ('a1', 'libreoffice', 'LibreOffice', 'Bộ ứng dụng văn phòng', 'Office suite', 'Mô tả dài', 'Long text', 1,
              'org.libreoffice.LibreOffice', 'sudo snap install libreoffice', 'https://www.libreoffice.org', 1, 4.5, 2, 'u1',
              '2026-01-01 00:00:00'),
             ('a2', 'chitup-office', 'CHITUP Office', 'Của người Việt', NULL, NULL, NULL, 1, NULL, NULL, NULL, 0, 0, 0, 'u1',
              '2026-02-01 00:00:00');
    INSERT INTO app_media (id, app_id, type, image_url, sort_order) VALUES
      ('m1', 'a1', 'icon', 'https://dl.flathub.org/media/lo.png', 0),
      ('m2', 'a1', 'screenshot', 'https://dl.flathub.org/media/lo-1.png', 1);
  `)
  return db
}

// The part of the D1 binding that dump.ts uses.
function d1(db: DatabaseSync) {
  const prepare = (sql: string) => {
    let params: unknown[] = []
    const statement = {
      bind(...values: unknown[]) { params = values; return statement },
      async all() { return { results: db.prepare(sql).all(...(params as any[])) } },
    }
    return statement
  }
  return { prepare, async batch(statements: { all(): Promise<unknown> }[]) { return Promise.all(statements.map((s) => s.all())) } }
}

class FakeR2 {
  objects = new Map<string, { body: string, httpMetadata: any, customMetadata: any }>()
  puts = 0
  async head(key: string) {
    const object = this.objects.get(key)
    return object ? { customMetadata: object.customMetadata } : null
  }
  async put(key: string, body: Uint8Array, options: any) {
    this.puts++
    this.objects.set(key, { body: new TextDecoder().decode(body), ...options })
  }
}

test('the index lists every category with its number of apps, and every app newest first without NULLs', async () => {
  const index = JSON.parse(await buildIndex(d1(database()) as any))
  assert.equal(index.version, 1)
  assert.deepEqual(index.categories, [
    { id: 1, slug: 'office', name_vi: 'Văn phòng', name_en: 'Office', color: '#3D6145', app_count: 2 },
    { id: 2, slug: 'games', name_vi: 'Trò chơi', name_en: 'Games', color: '#3D6145', app_count: 0 },
  ])
  assert.deepEqual(index.apps.map((app: any) => app.slug), ['chitup-office', 'libreoffice'])
  assert.deepEqual(index.apps[1], {
    slug: 'libreoffice', name: 'LibreOffice', short_desc: 'Bộ ứng dụng văn phòng', short_desc_en: 'Office suite',
    flatpak_id: 'org.libreoffice.LibreOffice', icon_url: 'https://dl.flathub.org/media/lo.png',
    website_url: 'https://www.libreoffice.org', avg_rating: 4.5, review_count: 2, category_slug: 'office',
    is_featured: 0, is_verified: 1,
  })
  // No NULL members, and nothing an app list does not need: no long descriptions, screenshots or install commands.
  assert.deepEqual(Object.keys(index.apps[0]).sort(),
    ['avg_rating', 'category_slug', 'is_featured', 'is_verified', 'name', 'review_count', 'short_desc', 'slug'])
})

test('writeIndex writes the file once, and again only when its content changes', async () => {
  const db = database()
  const env = { DB: d1(db), MEDIA: new FakeR2() } as any
  assert.equal(await writeIndex(env, new Date('2026-12-08T06:00:00Z')), true)
  const object = env.MEDIA.objects.get(INDEX_KEY)
  assert.equal(object.httpMetadata.contentType, 'application/json; charset=utf-8')
  assert.equal(object.httpMetadata.cacheControl, 'public, max-age=300')
  assert.equal(object.customMetadata.sha256, createHash('sha256').update(object.body).digest('hex'))
  assert.equal(object.customMetadata.generated, '2026-12-08T06:00:00.000Z')

  assert.equal(await writeIndex(env), false)
  assert.equal(env.MEDIA.puts, 1)

  db.exec(`UPDATE apps SET short_desc = 'Văn bản, bảng tính, trình chiếu' WHERE id = 'a1'`)
  assert.equal(await writeIndex(env), true)
  assert.equal(env.MEDIA.puts, 2)
  assert.match(env.MEDIA.objects.get(INDEX_KEY).body, /Văn bản, bảng tính, trình chiếu/)
})

test('the cron trigger rewrites the index every 30 minutes', () => {
  const config = JSON.parse(readFileSync(new URL('../../wrangler.json', import.meta.url), 'utf8'))
  assert.deepEqual(config.triggers, { crons: ['*/30 * * * *'] })
})
