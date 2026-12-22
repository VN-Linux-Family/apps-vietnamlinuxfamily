# VNLF App Explorer

A community-driven Linux application explorer built by the [Vietnam Linux Family (VNLF)](https://vietnamlinuxfamily.net). Discover, share, and review your favorite Linux applications.

## Tech Stack

- **Frontend**: React + Vite, vanilla CSS
- **Backend**: Hono (Cloudflare Workers)
- **Database**: Cloudflare D1 (SQLite)
- **Storage**: Cloudflare R2 (media uploads)
- **Cache**: Cloudflare KV

## Getting Started

### Prerequisites

- Node.js 18+
- Yarn or npm
- [Wrangler CLI](https://developers.cloudflare.com/workers/wrangler/) (for backend)

### Backend Setup

```bash
cd backend
yarn install

# Initialize local D1 database
yarn db:init
yarn db:seed

# Start dev server (http://localhost:8787)
yarn dev
```

### Frontend Setup

```bash
cd frontend
yarn install

# Start dev server (http://localhost:5173)
yarn dev

# Sign-in helpers (node --test, no browser)
yarn test
```

Every button or link that needs an account goes straight to VNLF ID (`signIn()` / `signInHref()` and
`<SignInLink>` / `<SignInNow>` in `src/components/SignIn.jsx`), and comes back to the page it was
pressed on. `/login` and `/register` go straight on too; `/login` only stays to show why the last
sign-in came back (`?error=`). A 401 from the API forgets the site token and signs in again.

### Environment Variables

Create a `.env` file in the project root:

```
RESEND_API_KEY=your_resend_api_key
```

For production, set Worker secrets:

```bash
cd backend
npx wrangler secret put JWT_SECRET
npx wrangler secret put RESEND_API_KEY
```

## Deployment

### Backend (Cloudflare Workers)

```bash
cd backend
yarn deploy        # Deploy Worker
yarn db:migrate    # Apply schema to remote D1
```

### Database changes

`backend/schema.sql` is the full schema for new databases (`yarn db:init`). An existing
database gets each file in `backend/migrations/` once, in order, before the Worker
that needs it is deployed:

```bash
cd backend
npx wrangler d1 execute vnlf-db --remote --file=migrations/0001_add_apps_flatpak_id.sql
npx wrangler d1 execute vnlf-db --remote --file=migrations/0002_alternatives.sql
npx wrangler d1 execute vnlf-db --remote --file=migrations/0003_alternatives_seed.sql
npx wrangler d1 execute vnlf-db --remote --file=migrations/0004_chitup_office.sql   # CHITUP Office + its place in the alternatives
# … 0005 to 0011 in order, then:
npx wrangler d1 execute vnlf-db --remote --file=migrations/0012_review_replies_limit.sql   # the limit on replies
npx wrangler d1 execute vnlf-db --remote --file=migrations/0013_install_source_more.sql    # vendor-flatpak, website, caramos
npx wrangler d1 execute vnlf-db --remote --file=migrations/0014_help_comments.sql          # comments on community help requests
```

### App list for the CaramOS App Center (`data/v1/index.json`)

The CaramOS App Center downloads the whole list of apps as one static file from the media
bucket, `https://apps-media.vietnamlinuxfamily.net/data/v1/index.json`, and searches it on the
computer: no Worker, KV or D1 per search. `backend/src/lib/dump.ts` writes it:

- The cron trigger in `backend/wrangler.json` runs every 15 minutes and writes this file every other
  run (the runs in between write the community help files below); adding, changing or deleting
  an app, and changing its icon, rewrites it at once.
- It holds every category with its number of apps, and every app without its long description,
  screenshots, reviews, licence, source code link or install command. An app's page still comes
  from `GET /api/apps/:slug`. About 450 KB (110 KB gzipped) for 977 apps.
- D1 builds the whole file as one string, so the Worker stays within the free plan's 10 ms of CPU.
  Past D1's 2,000,000-byte string limit (about 3,000 apps) it is built from one row per app.
- `yarn test` runs the SQL on SQLite with `schema.sql`. To try the cron locally:
  `npx wrangler dev --test-scheduled`, then open `http://localhost:8787/__scheduled` and
  `http://localhost:8787/r2/data/v1/index.json`.

### Alternatives and community help

The list of Linux alternatives to Windows/macOS software lives in D1 (`migrations/0002`):
software, their names, the alternatives with votes and notes, and the help requests that
CaramOS computers send for installers nobody has an alternative for yet.

- Pages: `/alternatives`, `/alternatives/:slug`, `/alternatives/new`, `/community-help`,
  `/community-help/:id`, `/moderation` (admins and moderators), `/verify` (the link in the
  verification email).
- API: `backend/src/routes/alternatives.ts`, `installers.ts`, `moderation.ts`; the comment at the
  top of each file lists its routes. `GET /api/alternatives/export` is what the CaramOS App Center
  downloads to recognise a Windows installer on the computer itself.
- The requests, their comments and the history are static files in the media bucket, written by
  `backend/src/lib/helpFiles.ts`: `data/v1/help.json`, `data/v1/help/<id>.json` (only for a request
  with comments) and `data/v1/help-history.json`. The site and the App Center read them from
  `https://apps-media.vietnamlinuxfamily.net`, so opening the list or a request runs no Worker, KV or
  D1. The API is called to comment, delete, report, suggest and moderate; each change writes the
  files it touches, and the cron writes them again every 30 minutes. They are `no-store`: the App
  Center keeps its own copy on the computer, and that is the only cache.
- An app name sent with "Nhờ tìm app" shows at once, and a moderator hides what does not belong; one that
  looks like an advert or a phone number, and a sender's sixth new name in a day, wait for a moderator
  (`showsAtOnce`, `mayName`). Installer file names always wait.
- The site reads those files from another host, so the bucket needs its CORS rule once:
  `npx wrangler r2 bucket cors set vnlf-app-media --file r2-cors.json` (in `backend/`).
- Comments show at once: a verified email, 10 an hour and 30 a day per member. Reports from three
  members take one off until a moderator keeps or hides it (Moderation, "Bình luận bị báo cáo").
- Voting, adding, notes and proposals need a verified email. Text people type (notes, new
  program names, installer names from computers) shows only after a moderator approves it.
- The first list comes from the old frontend list: `node tools/alternatives/make-seed.mjs`
  writes `migrations/0003_alternatives_seed.sql` from `tools/alternatives/legacy-alternatives.js`
  and the hand edits in `tools/alternatives/curation.mjs`.
- Name matching (`src/lib/names.ts`) is shared with the App Center; `yarn test` in `backend/`
  runs its cases and checks that the seed file is up to date.

### Flathub ids (install box)

`apps.flatpak_id` holds the Flathub app id (`org.gimp.GIMP`). With it, the app page shows
"Cài trên CaramOS" (`caramos-app://install/<id>`, App Center releases after 0.3.1), the command
`curl -fsSL https://apps.vietnamlinuxfamily.net/cai.sh | bash -s <id>`
(`frontend/public/cai.sh`) and a `.flatpakref` link. To propose ids for the apps
already listed (reads the public API and Flathub, writes files for review only):

```bash
cd backend
node tools/match-flatpak-ids.mjs      # writes tools/flatpak-ids/*.sql, *.csv, *.md
npx wrangler d1 execute vnlf-db --remote --file=tools/flatpak-ids/flatpak-ids.sql   # after review
```

### Pages for the CaramOS App Center's apps (`backend/tools/app-center`)

Every app of the App Center's catalog has a page here (owner, 2026-12-12), so its reviews show in the App
Center. The Flathub ones come in with the Flathub import, under their Flathub id. The others get a page whose
slug, id and `app_center_id` are the catalog id: the App Center finds it with no list of exceptions. The page
has the catalog's Vietnamese and English summary, its strengths, downsides and licence note, and what the App
Center asks before installing it. It also has "Nguồn cài" (`install_source`), the warning of a community build
(`packaged_by`) and the "Cài trên CaramOS" button. Ubuntu packages also get their `apt install` command. The
icon is the catalog's own picture, copied to the media bucket.

When the catalog gets new apps:

```bash
cd backend
# extra.json: a site category and a developer for each new app (the sync stops and names the ones missing)
node tools/app-center/sync.mjs --app-center ../../CaramOS-app-center --upload   # SQL + icons to R2
npx wrangler d1 execute vnlf-db --remote --file=tools/app-center/app-center-apps.sql
```

The SQL only adds what is not there (`INSERT OR IGNORE`, `NOT EXISTS`): a page already on the site keeps its
text, icon and package type, and running the file again changes nothing. The cron rewrites `index.json` within
30 minutes; after that the App Center and `/sitemap.xml` have the new pages. `yarn test` checks the committed
SQL on the schema.

### Sitemap

`/sitemap.xml` is a Pages Function (`frontend/functions/sitemap.xml.js`). It lists the main pages and every app
of `data/v1/index.json`. `frontend/public/robots.txt` points to it.

### Frontend (Cloudflare Pages)

```bash
cd frontend
yarn deploy        # Build & deploy to Cloudflare Pages
```

## Features

- Browse and search Linux applications by category and tags
- User registration and authentication
- App submission with icon/screenshot uploads
- Review and rating system
- Linux alternatives to Windows/macOS software, with community votes, notes and moderation
- Community help for Windows installers opened on CaramOS computers
- Internationalization (Vietnamese & English)
- Dark mode support
- Responsive design

## License

MIT