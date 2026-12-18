# The council

Nine individuals, one per cell of [the matrix](../feelings-matrix.md). Read the
matrix for the two axes: evidence agreement (confirmed / inferred / unknown)
and open-loop pressure (low / mid / high).

| Cell | Individual |
|---|---|
| Confirmed × Low | [Standing](standing.md) |
| Confirmed × Mid | [Rolling](rolling.md) |
| Confirmed × High | [Executing](executing.md) |
| Inferred × Low | [Open theory](open-theory.md) |
| Inferred × Mid | [Leaning](leaning.md) |
| Inferred × High | [On thin ice](on-thin-ice.md) |
| Unknown × Low | [Blank](blank.md) |
| Unknown × Mid | [Open loops](open-loops.md) |
| Unknown × High | [Stuck](stuck.md) |

Each file is an individual: its cell, its voice, its behavior signature, what it
does, what it never does. These are postures, not emotions — none of them feels
anything.

## Backing and switch

- The same nine live in Postgres under `../db/` (`council_members`).
- `../agents/eilatan.md` is the subagent that pulls them out of the database.
- The general on/off switch is `settings.council_enabled` in Postgres. Toggle
  with `bin/council on` / `bin/council off`, read with `bin/council status`.
  Off means the council is inert: Eilatan reports it off and stops.
