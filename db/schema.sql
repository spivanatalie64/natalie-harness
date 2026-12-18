-- Council database for the feelings matrix.
-- Why two tables: council_members mirrors ../council/*.md so Eilatan can pull
-- the roster without parsing markdown, and settings holds the one global
-- on/off switch that is checked before any of it is read.

CREATE TABLE IF NOT EXISTS council_members (
  slug        TEXT PRIMARY KEY,
  name        TEXT NOT NULL,
  posture     TEXT NOT NULL,
  evidence    TEXT NOT NULL CHECK (evidence IN ('confirmed', 'inferred', 'unknown')),
  pressure    TEXT NOT NULL CHECK (pressure IN ('low', 'mid', 'high')),
  summary     TEXT NOT NULL,
  source_file TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS settings (
  key        TEXT PRIMARY KEY,
  value      BOOLEAN NOT NULL,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- The general on/off switch. Seeded on; bin/council on|off flips it.
INSERT INTO settings (key, value) VALUES ('council_enabled', TRUE)
ON CONFLICT (key) DO NOTHING;
