# RFC-006: Special Tiles & Powerups

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-10
Layer: engine + app
Priority: P1
Phase: 4b

## Problem

MVP has only normal candies. Match-4/5 should create special tiles; players need in-level tools (hammer, shuffle) for hard puzzles.

## User Story

As a player, I want bombs and line clears from big matches, and optional powerups, so I can overcome difficult boards.

## MVP Baseline

- `TapAction` reserved in `PlayerAction` — rejected in match pipeline
- No special piece types

## Dependencies

- [RFC-001](rfc-001-core-match3/RFC.md) — combo scoring on special clears
- [RFC-004](rfc-004-board-obstacles/RFC.md) — specials damage obstacles
- [RFC-010](rfc-010-economy-cosmetics/RFC.md) — economy for limited powerups later

## Engine Impact

- [x] Engine changes required

### Special tile creation (MR-007)

| Match pattern | Creates |
|---------------|---------|
| 4 in row | Line clear (horizontal) |
| 4 in column | Line clear (vertical) |
| 5 in line | Bomb |
| L or T shape | Cross explosion |

### `Piece` extension

```dart
enum PieceKind { normal, lineRow, lineCol, bomb, rainbow }
```

### In-level powerups (v1 — unlimited per MR-008)

| Powerup | `PlayerAction` |
|---------|----------------|
| Hammer | `TapAction` on single cell — clear piece + damage obstacle |
| Shuffle | Reshuffle board (no matches pre-generated) |
| Extra move | +1 `movesRemaining` |

**Manual review:** [MR-007](../MANUAL_REVIEW_REQUIRED.md#mr-007-special-tile-creation-rules), [MR-008](../MANUAL_REVIEW_REQUIRED.md#mr-008-powerup-economy-in-level)

### Echo-specific objects (deferred subset)

Echo Crystal, Charger, Portal — specify in RFC-013 or follow-up; document hooks only.

## UI Impact

- [x] App changes required

- Special piece visuals
- Powerup bar (bottom HUD)
- Activation mode for hammer (tap target)

## Acceptance Criteria

- [ ] Match-4/5/L/T creates correct special per MR-007
- [ ] Line clear and bomb destroy correct cells
- [ ] Hammer and shuffle work with engine tests
- [ ] Powerup bar in game screen
- [ ] `melos run test` passes

## Out of Scope

- Pre-level boosters (RFC-010)
- Undo last move (replay complexity — RFC-011)
- Freeze/delay echo powerups (RFC-013)

## Manual Override

_(Fill after review — see MR-007, MR-008)_

## Feature Prompt

```
Scope: echo_engine piece types, match creation, PlayerAction; game powerup UI
Layer: engine + app
Reference: docs/features/phase4/rfc-006-special-tiles-powerups/RFC.md
Do NOT: Economy limits until RFC-010; echo powerups
Acceptance: Specials per MR-007; hammer/shuffle; tests pass
Docs: LEVEL_SCHEMA.md, CURRENT_STATE.md
```
