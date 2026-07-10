# RFC-011: Statistics & Replay System

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-10
Layer: engine + app
Priority: P2
Phase: 4c

## Problem

`GameSession` emits events but does not persist history. Players cannot review performance or watch echo timelines.

## User Story

As a player, I want to see my stats and replay a completed level with echo markers so I understand what happened.

## Dependencies

- [RFC-002](rfc-002-echo-system/RFC.md)
- Shipped: `EngineEvent` types in `echo_engine`
- [serialization/](../../../../../packages/echo_engine/lib/src/serialization/) — extend for replay log

## Engine Impact

- [x] Engine changes required

| Component | Detail |
|-----------|--------|
| `ReplayLog` | Immutable list of `(turn, action, events[])` |
| `GameSession.exportReplay()` | Serialize after level end |
| `GameSession.replayFromLog()` | Deterministic re-simulation (test helper) |

### Lifetime stats (engine-agnostic aggregates in app)

Levels completed, total score, highest combo, echoes triggered, tiles matched, longest streak.

## UI Impact

- [x] App changes required

| Screen | Detail |
|--------|--------|
| Statistics | Profile stats grid |
| Replay viewer | Step through turns; highlight echo events |
| Controls | Play/pause, 1×/2× speed, step forward |

## Data / Storage

| Key | Purpose |
|-----|---------|
| `lifetime_stats` | aggregates |
| `last_replay_{levelId}` | optional last run log (size cap) |

## Acceptance Criteria

- [ ] Replay log round-trips serialize/deserialize
- [ ] Replay re-simulation matches original score in test
- [ ] Stats screen shows RFC-defined metrics
- [ ] Replay viewer shows echo timeline markers
- [ ] `melos run test` passes

## Out of Scope

- Share replay to social (future)
- Server-stored replays
- PvP ghost races

## Feature Prompt

```
Scope: echo_engine replay log serialization; app stats + replay UI
Layer: engine + app
Reference: docs/features/phase4/rfc-011-statistics-replay/RFC.md
Do NOT: Network share; Flutter in engine
Acceptance: Replay round-trip test; stats screen; echo timeline UI
Docs: CURRENT_STATE.md, PROGRESS_SCHEMA.md
```
