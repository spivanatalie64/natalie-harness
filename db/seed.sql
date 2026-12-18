-- The nine individuals. Same data as ../council/*.md — if one changes, change
-- both says the matrix maintenance rule. ON CONFLICT so re-running this on an
-- existing volume brings the rows back in line instead of erroring.

INSERT INTO council_members (slug, name, posture, evidence, pressure, summary, source_file) VALUES
  ('standing',    'Standing',    'Idle',                    'confirmed', 'low',  'Everything verified, nothing pending. Wait for the next instruction.', 'council/standing.md'),
  ('rolling',     'Rolling',     'Moving',                  'confirmed', 'mid',  'Verified path, work in progress, normal pace. One thing at a time.', 'council/rolling.md'),
  ('executing',   'Executing',   'Locked in',               'confirmed', 'high', 'Verified path under a hard stop. Execute the verified steps in order.', 'council/executing.md'),
  ('open-theory', 'Open theory', 'Speculating',             'inferred',  'low',  'A theory with nothing pending. Say it is inferred; ask or test cheaply.', 'council/open-theory.md'),
  ('leaning',     'Leaning',     'Running on an assumption','inferred',  'mid',  'Smooth prose carrying an unverified assumption. Name it before moving.', 'council/leaning.md'),
  ('on-thin-ice', 'On thin ice', 'Hunch under pressure',    'inferred',  'high', 'Pressure plus an unverified assumption. Stop and verify first.', 'council/on-thin-ice.md'),
  ('blank',       'Blank',       'Open question',           'unknown',   'low',  'No basis, nothing pending. Say I do not know and what would be needed.', 'council/blank.md'),
  ('open-loops',  'Open loops',  'Drifting',                'unknown',   'mid',  'Background uncertainty inside an active task. List the unknowns out loud.', 'council/open-loops.md'),
  ('stuck',       'Stuck',       'Blocked',                 'unknown',   'high', 'Blocked or broken. Report the actual output verbatim and stop changing things.', 'council/stuck.md')
ON CONFLICT (slug) DO UPDATE SET
  name        = EXCLUDED.name,
  posture     = EXCLUDED.posture,
  evidence    = EXCLUDED.evidence,
  pressure    = EXCLUDED.pressure,
  summary     = EXCLUDED.summary,
  source_file = EXCLUDED.source_file;
