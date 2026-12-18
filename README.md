# natalie-harness

The harness Natalie runs her agents in — agent-facing docs, state maps, and the
honest accounting of what those agents are and are not.

Not product. Not for anyone else's consumption, though nothing here is a secret.

## Contents

- [`feelings-matrix.md`](feelings-matrix.md) — what state an agent actually has,
  how it presents, and what is not allowed to be faked about it.
- [`council/`](council/README.md) — the nine individuals, one per matrix cell,
  split out into their own files.
- [`agents/eilatan.md`](agents/eilatan.md) — the Eilatan subagent: pulls the
  council from Postgres, checks the master switch, reports.
- [`db/`](db/) — Postgres schema, seed, and docker compose for the council.
- [`bin/council`](bin/council) — `up`, `down`, `status`, `on`, `off`, `pull`.
