# RFC-009: Missions & Achievements

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-10
Layer: engine + app
Priority: P2
Phase: 4c

## Problem

No long-term goals beyond campaign stars. Missions and achievements reward mastery and echo-centric play.

## User Story

As a player, I want missions like "trigger 20 echoes" and permanent achievements so I stay motivated.

## Dependencies

- [RFC-002](rfc-002-echo-system/RFC.md) — echo stats
- [RFC-006](rfc-006-special-tiles-powerups/RFC.md) — bomb creation missions
- [RFC-010](rfc-010-economy-cosmetics/RFC.md) — mission rewards as coins

## Engine Impact

- [ ] No engine changes

Engine emits events; app `MissionEvaluator` listens via `GameSession.events`.

### Mission examples

| Mission | Trigger |
|---------|---------|
| Trigger 20 echoes | `EchoTriggered` count |
| Match 100 blue | `PieceCleared` by color |
| Make 5 bombs | special creation events |
| Win without hints | level win flag |
| 10 combos | cascade depth |

### Achievement examples

| Achievement | Condition |
|-------------|-----------|
| First victory | any level win |
| Complete 10/50/100 levels | progress count |
| Trigger 1000 echoes | lifetime stat |
| Longest combo | max cascade record |

**Manual review:** [MR-011](../MANUAL_REVIEW_REQUIRED.md#mr-011-achievement-persistence)

## UI Impact

- [x] App changes required

- Missions screen (tab or section)
- Achievement toast on unlock
- Profile summary (stats from RFC-011)

## Data / Storage

Hive box `missions` + `achievements` + `lifetime_stats`.

## Acceptance Criteria

- [ ] 10+ achievements defined in catalog
- [ ] 5+ rotating mission templates
- [ ] Progress updates from engine events in tests
- [ ] Achievements persist locally per MR-011
- [ ] `melos run test` passes

## Out of Scope

- Game Center / Play Games sync
- Social sharing achievements

## Feature Prompt

```
Scope: echo_app missions/achievements feature; event listeners; Hive
Layer: app
Reference: docs/features/phase4/rfc-009-missions-achievements/RFC.md
Do NOT: Engine changes; cloud sync
Acceptance: 10 achievements, 5 missions, event-driven progress; tests pass
Docs: PROGRESS_SCHEMA.md, CURRENT_STATE.md
```
