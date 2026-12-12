-- The VNLF ID account (sub) each user row belongs to. Set at the first sign-in through VNLF ID.
ALTER TABLE users ADD COLUMN vnlf_sub TEXT;
-- Raised when the email gets proven: site tokens from an older version stop working.
ALTER TABLE users ADD COLUMN token_version INTEGER NOT NULL DEFAULT 0;
CREATE UNIQUE INDEX IF NOT EXISTS idx_users_vnlf_sub ON users(vnlf_sub) WHERE vnlf_sub IS NOT NULL;
