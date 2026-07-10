# RFC-008: Daily, Weekly & Monthly Challenges

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-10
Layer: engine + app
Priority: P2
Phase: 4c

## Problem

Campaign alone does not drive repeat sessions. Seeded daily puzzles and weekly missions increase retention without server dependency in Phase 4.

## User Story

As a player, I want a new puzzle each day and weekly goals so I have a reason to return.

## Dependencies

- [RFC-003](rfc-003-level-objectives/RFC.md)
- [RFC-007](rfc-007-progression-campaign/RFC.md)
- [RFC-009](rfc-009-missions-achievements/RFC.md) — weekly missions overlap

## Engine Impact

- [x] Engine changes required (minimal)

| Component | Detail |
|-----------|--------|
| `DailyChallengeSeed` | `hash(YYYY-MM-DD)` → level params |
| `ChallengeLevelFactory` | Builds `LevelDefinition` from seed + template |

**Manual review:** [MR-010](../MANUAL_REVIEW_REQUIRED.md#mr-010-daily-challenge-reset-time)

## UI Impact

- [x] App changes required

| Screen | Detail |
|--------|--------|
| Daily challenge card | On dashboard / home (Phase 5 dashboard or interim home) |
| Weekly mission strip | 3 missions per week, local progress |
| Monthly collection | Badge progress (cosmetic unlock in RFC-010) |

## Data / Storage

| Key | Purpose |
|-----|---------|
| `daily_challenge_last_played` | date string |
| `daily_streak` | int |
| `weekly_mission_progress` | JSON |

## Acceptance Criteria

- [ ] Same daily seed for all players on same UTC date
- [ ] Daily streak increments on consecutive days
- [ ] Weekly missions reset Monday UTC
- [ ] No network required
- [ ] Engine test: deterministic daily level from date
- [ ] `melos run test` passes

## Out of Scope

- Server-validated leaderboards for daily score
- Push notifications (Phase 5+)
- Remote Config challenge modifiers

## Manual Override

_(Fill after review — see MR-010)_

## Feature Prompt

```
Scope: echo_engine challenge factory; app daily/weekly UI; Hive keys
Layer: engine + app
Reference: docs/features/phase4/rfc-008-recurring-challenges/RFC.md
Do NOT: Firebase; leaderboards
Acceptance: Daily seed + streak + weekly missions local; tests pass
Docs: CURRENT_STATE.md, PROGRESS_SCHEMA.md
```
