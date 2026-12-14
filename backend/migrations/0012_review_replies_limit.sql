-- 0012: replies to reviews are limited per account (routes/reviews.ts, REPLIES_PER_HOUR and REPLIES_PER_DAY). The
-- route counts the account's replies of the last hour and day, as "Báo cáo app" counts an account's reports: this
-- index keeps that count small.
--   npx wrangler d1 execute vnlf-db --remote --file=migrations/0012_review_replies_limit.sql
CREATE INDEX IF NOT EXISTS idx_replies_user ON review_replies(user_id, created_at);
