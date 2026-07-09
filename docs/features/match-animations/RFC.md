# Match Animations

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: app
Priority: P1

## Problem

Instant board state updates feel flat. MVP quality bar requires basic animations for swaps, clears, and falls per [ANIMATIONS.md](../../standards/ANIMATIONS.md) and [MVP_SCOPE.md](../../vision/MVP_SCOPE.md).

## User Story

As a player, I want smooth animations when pieces swap, clear, and fall so that the game feels polished and satisfying.

## Dependencies

- [game-board-ui](../game-board-ui/RFC.md) — board rendering foundation
- [echo-indicator-ui](../echo-indicator-ui/RFC.md) — echo highlight timing

## Engine Impact

- [ ] No engine changes

## UI Impact

- [x] App changes required

### Animation types

| Animation | Trigger | Duration token |
|-----------|---------|----------------|
| Swap | Player/echo swap accepted | `EchoTheme.durationFast` (~150ms) |
| Clear | Match detected (from events or state diff) | `EchoTheme.durationNormal` (~250ms) |
| Fall | After clear, pieces drop | `EchoTheme.durationNormal` |
| Refill | New pieces appear from top | `EchoTheme.durationFast` |

### Implementation approach

- **Option A (MVP):** Animate visual layer while engine state updates immediately; brief stagger for cascades
- Use `AnimatedPositioned` / `TweenAnimationBuilder` on `BoardCell`
- `GameController` may expose `lastClearedCoordinates` from events for clear animation targeting

### Performance

- Target 60 fps on mid-range devices
- Avoid rebuilding entire grid per frame; animate only changed cells

## Data / Storage

- None

## Analytics Events

| Event | When |
|-------|------|
| — | None |

## Acceptance Criteria

- [x] Swap animates piece exchange before/at state update
- [x] Matched cells play clear animation (scale down + fade)
- [x] Pieces animate falling to new positions
- [x] New pieces animate in from top of column
- [x] Echo replay uses distinct timing (slightly slower or glow per echo RFC)
- [x] Uses `EchoTheme` duration tokens only
- [x] No hardcoded colors
- [x] No jank on 8×8 board in profile mode (manual check)
- [x] `melos run test` passes (widget tests may pump animations)

## Out of Scope

- Particle effects, screen shake
- Golden image tests
- Spine/Lottie animations
- Audio sync ([settings-sound](../settings-sound/RFC.md))

## Test Plan

- **Engine tests:** None
- **App tests:** `packages/echo_app/test/widget/board_animations_test.dart` (pump + settle)
- **Manual QA:** Play level with cascades; verify smooth fall/clear

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- RFC → Shipped when complete

## Feature Prompt (for implementation)

```
Scope: packages/echo_app/lib/features/game/presentation/widgets/
Layer: app
Reference: docs/features/match-animations/RFC.md, docs/standards/ANIMATIONS.md
Do NOT: Engine changes; game rules in animation code; hardcoded colors/durations
Acceptance: Swap/clear/fall animations visible; uses EchoTheme durations
Docs: CURRENT_STATE.md, RFC → Shipped
```
