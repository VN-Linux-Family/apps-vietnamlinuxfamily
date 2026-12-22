// VNLF App Explorer API — Main Entry
import { Hono } from 'hono'
import { cors } from 'hono/cors'
import { logger } from 'hono/logger'
import type { Env } from './types'
import { writeIndex } from './lib/dump'
import { writeHelpFiles } from './lib/helpFiles'

import authRoutes from './routes/auth'
import vnlfAuthRoutes from './routes/vnlfAuth'
import appsRoutes from './routes/apps'
import reviewsRoutes from './routes/reviews'
import uploadRoutes from './routes/upload'
import categoriesRoutes from './routes/categories'
import alternativesRoutes from './routes/alternatives'
import installersRoutes from './routes/installers'
import moderationRoutes from './routes/moderation'
import appRequestsRoutes from './routes/appRequests'
import helpRoutes from './routes/help'
import backupsRoutes from './routes/backups'
import { appReports, appReportsModeration } from './routes/appReports'

const app = new Hono<{ Bindings: Env }>()

// Global middleware
app.use('*', logger())
app.use('*', cors({
  origin: ['http://localhost:5173', 'http://localhost:5174', 'https://apps.vietnamlinuxfamily.net'],
  allowHeaders: ['Content-Type', 'Authorization'],
  allowMethods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
  maxAge: 86400,
}))

// Health check
app.get('/', (c) => c.json({
  name: 'VNLF App Explorer API',
  version: '1.0.0',
  status: 'ok',
}))

// Mount routes
app.route('/api/auth/vnlf', vnlfAuthRoutes)
app.route('/api/auth', authRoutes)
app.route('/api/apps', appsRoutes)
app.route('/api', reviewsRoutes)        // /api/apps/:id/reviews, /api/reviews/:id/...
app.route('/api/upload', uploadRoutes)
app.route('/api/categories', categoriesRoutes)
app.route('/api/alternatives', alternativesRoutes)
app.route('/api/installers', installersRoutes)
app.route('/api/moderation/app-reports', appReportsModeration)
app.route('/api/moderation', moderationRoutes)
app.route('/api/app-requests', appRequestsRoutes)
app.route('/api/help', helpRoutes)
app.route('/api/backups', backupsRoutes)
app.route('/api/app-reports', appReports)

// Serve R2 files (local dev — in production use R2 custom domain)
app.get('/r2/*', async (c) => {
  const key = c.req.path.replace('/r2/', '')
  const object = await c.env.MEDIA.get(key)
  if (!object) return c.json({ error: 'File not found' }, 404)

  const headers = new Headers()
  headers.set('Content-Type', object.httpMetadata?.contentType || 'application/octet-stream')
  headers.set('Cache-Control', object.httpMetadata?.cacheControl || 'public, max-age=3600')
  return new Response(object.body, { headers })
})

// 404 handler
app.notFound((c) => c.json({ error: 'Not found' }, 404))

// Error handler
app.onError((err, c) => {
  console.error('Unhandled error:', err)
  return c.json({ error: 'Internal server error' }, 500)
})

export default {
  fetch: app.fetch,
  // The cron trigger in wrangler.json runs every 15 minutes and does one job a run, each every 30 minutes, so neither
  // comes near the free plan's 10 ms of CPU: on the hour and half hour data/v1/index.json, the App Center's list of apps
  // (lib/dump.ts); in between the files of "Cộng đồng giúp tìm" (lib/helpFiles.ts).
  async scheduled(controller: ScheduledController, env: Env, ctx: ExecutionContext) {
    const quarter = Math.floor(new Date(controller.scheduledTime).getUTCMinutes() / 15)
    ctx.waitUntil(quarter % 2 === 0 ? writeIndex(env) : writeHelpFiles(env))
  },
}
