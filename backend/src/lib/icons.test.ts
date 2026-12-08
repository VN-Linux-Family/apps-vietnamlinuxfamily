// Icon addresses and the clean-up after an upload. Run with `npm test` (Node strips the types).
// The SQL runs on a real SQLite (node:sqlite) with schema.sql, through a small stand-in for the D1 binding.
import { test } from 'node:test'
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { DatabaseSync } from 'node:sqlite'
import { iconKey, mediaKey, deleteIcons, deleteOldIconsLater } from './icons.ts'

const MEDIA_URL = 'https://apps-media.vietnamlinuxfamily.net'
const A1 = '0f0e0d0c0b0a09080706050403020100'

class FakeR2 {
  keys: Set<string>
  lists = 0
  constructor(keys: string[]) { this.keys = new Set(keys) }
  async list({ prefix }: { prefix: string }) {
    this.lists++
    return { objects: [...this.keys].filter((key) => key.startsWith(prefix)).map((key) => ({ key })), truncated: false }
  }
  async delete(keys: string | string[]) {
    for (const key of [keys].flat()) this.keys.delete(key)
  }
}

function d1(iconUrl: string | null) {
  const db = new DatabaseSync(':memory:')
  db.exec(readFileSync(new URL('../../schema.sql', import.meta.url), 'utf8'))
  db.exec(`INSERT INTO users (id, email, password_hash, salt, display_name) VALUES ('u1', 'a@example.org', 'x', 'y', 'A');
           INSERT INTO categories (id, slug, name_vi, name_en) VALUES (1, 'office', 'Văn phòng', 'Office');
           INSERT INTO apps (id, slug, name, short_desc, category_id, user_id)
             VALUES ('${A1}', 'lotus', 'Lotus', 'Gõ tiếng Việt', 1, 'u1');`)
  if (iconUrl) db.prepare("INSERT INTO app_media (app_id, type, image_url) VALUES (?, 'icon', ?)").run(A1, iconUrl)
  return {
    prepare(sql: string) {
      let params: unknown[] = []
      const statement = {
        bind(...values: unknown[]) { params = values; return statement },
        async first() { return db.prepare(sql).get(...(params as any[])) ?? null },
      }
      return statement
    },
  }
}

function later() {
  const waits: Promise<unknown>[] = []
  return { ctx: { waitUntil: (promise: Promise<unknown>) => { waits.push(promise) } }, done: () => Promise.all(waits) }
}

const url = (key: string) => `${MEDIA_URL}/${key}`

test('each upload gets its own address under the app, as screenshots do', () => {
  assert.equal(iconKey(A1, 'f00d', 'png'), `icons/${A1}/f00d.png`)
})

test('mediaKey gives the bucket key of a URL on the media domain, and null for any other URL', () => {
  assert.equal(mediaKey(MEDIA_URL, url(`icons/${A1}/f00d.png`)), `icons/${A1}/f00d.png`)
  assert.equal(mediaKey(MEDIA_URL, url(`icons/${A1}.svg`)), `icons/${A1}.svg`)
  assert.equal(mediaKey(MEDIA_URL, 'https://dl.flathub.org/media/org/gimp/GIMP/icons/128x128/org.gimp.GIMP.png'), null)
  assert.equal(mediaKey(MEDIA_URL, 'https://chitup.com/images/logo.svg'), null)
  assert.equal(mediaKey(MEDIA_URL, 'https://apps-media.vietnamlinuxfamily.net.example.org/icons/x.png'), null)
  assert.equal(mediaKey(MEDIA_URL, null), null)
})

test("deleteIcons deletes only the app's own icons, at either address, and keeps the ones asked", async () => {
  const bucket = new FakeR2([
    `icons/${A1}/old.png`, `icons/${A1}/kept.webp`, `icons/${A1}.svg`, `icons/${A1}.png`,
    `icons/${A1}0/other-app.png`, `icons/${A1}.svg.bak`, 'icons/0123456789abcdef0123456789abcdef.png',
    `screenshots/${A1}/one.png`, 'data/v1/index.json',
  ])
  const deleted = await deleteIcons(bucket, A1, [`icons/${A1}/kept.webp`, null])
  assert.deepEqual(deleted.sort(), [`icons/${A1}.png`, `icons/${A1}.svg`, `icons/${A1}/old.png`])
  assert.deepEqual([...bucket.keys].sort(), [
    'data/v1/index.json', 'icons/0123456789abcdef0123456789abcdef.png', `icons/${A1}.svg.bak`,
    `icons/${A1}/kept.webp`, `icons/${A1}0/other-app.png`, `screenshots/${A1}/one.png`,
  ])
})

test('deleteIcons with nothing to delete asks the bucket for nothing more than the list', async () => {
  const bucket = new FakeR2([`icons/${A1}/kept.png`])
  let deletes = 0
  const counting = { list: bucket.list.bind(bucket), delete: async () => { deletes++ } }
  assert.deepEqual(await deleteIcons(counting as any, A1, [`icons/${A1}/kept.png`]), [])
  assert.equal(deletes, 0)
})

test('after an upload the new icon and the one it replaced stay, and older ones go', async () => {
  const fresh = `icons/${A1}/new.png`
  const replaced = `icons/${A1}.svg`   // the address icons had before
  const bucket = new FakeR2([fresh, replaced, `icons/${A1}/older.png`, `icons/${A1}.png`])
  const { ctx, done } = later()
  deleteOldIconsLater({ DB: d1(url(fresh)) as any, MEDIA: bucket as any, R2_PUBLIC_URL: MEDIA_URL }, ctx, A1,
    [url(fresh), url(replaced)])
  await done()
  assert.deepEqual([...bucket.keys].sort(), [replaced, fresh])
})

test('the next upload deletes the icon the last one replaced', async () => {
  const first = `icons/${A1}/first.png`, second = `icons/${A1}/second.png`, third = `icons/${A1}/third.png`
  const bucket = new FakeR2([first, second, third])
  const { ctx, done } = later()
  deleteOldIconsLater({ DB: d1(url(third)) as any, MEDIA: bucket as any, R2_PUBLIC_URL: MEDIA_URL }, ctx, A1,
    [url(third), url(second)])
  await done()
  assert.deepEqual([...bucket.keys].sort(), [second, third])
})

test('when two uploads cross, the icon the app has at the end is kept', async () => {
  const mine = `icons/${A1}/mine.png`, theirs = `icons/${A1}/theirs.png`, before = `icons/${A1}/before.png`
  const bucket = new FakeR2([mine, theirs, before])
  const { ctx, done } = later()
  // This upload wrote `mine`, but the other upload's row won: the app's icon is `theirs`.
  deleteOldIconsLater({ DB: d1(url(theirs)) as any, MEDIA: bucket as any, R2_PUBLIC_URL: MEDIA_URL }, ctx, A1,
    [url(mine), url(before)])
  await done()
  assert.deepEqual([...bucket.keys].sort(), [before, mine, theirs])
})

test('an icon that was on Flathub before keeps nothing extra and deletes nothing outside the app', async () => {
  const fresh = `icons/${A1}/new.png`
  const bucket = new FakeR2([fresh, 'icons/0123456789abcdef0123456789abcdef.png'])
  const { ctx, done } = later()
  deleteOldIconsLater({ DB: d1(url(fresh)) as any, MEDIA: bucket as any, R2_PUBLIC_URL: MEDIA_URL }, ctx, A1,
    [url(fresh), 'https://dl.flathub.org/media/org/x/icon.png'])
  await done()
  assert.deepEqual([...bucket.keys].sort(), ['icons/0123456789abcdef0123456789abcdef.png', fresh])
})

test('a failed clean-up is only logged', async (t) => {
  const errors: unknown[][] = []
  t.mock.method(console, 'error', (...args: unknown[]) => { errors.push(args) })
  const broken = { list: async () => { throw new Error('R2 down') }, delete: async () => {} }
  const { ctx, done } = later()
  deleteOldIconsLater({ DB: d1(null) as any, MEDIA: broken as any, R2_PUBLIC_URL: MEDIA_URL }, ctx, A1, [])
  await done()
  assert.equal(errors.length, 1)
  assert.equal(errors[0][0], 'old icons not deleted:')
})
