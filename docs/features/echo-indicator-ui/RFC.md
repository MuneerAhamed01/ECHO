# Echo Indicator UI

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: app

## Problem

Players cannot see how many echoes are pending or distinguish echo replays from their own moves. Echo is the core differentiator — without clear UI feedback, players will not understand the mechanic.

## User Story

As a player, I want to see pending echoes and when an echo replays so that I can plan my moves around future board changes.

## Dependencies

- [echo-board-integration](../echo-board-integration/RFC.md) — `EchoTriggered`, `EchoSkipped` events
- [game-board-ui](../game-board-ui/RFC.md) — hosts indicator on game screen
- [ADR-0003](../../decisions/0003-echo-on-board-behavior.md)

## Engine Impact

- [ ] No engine changes

## UI Impact

- [x] App changes required

### New widgets (`packages/echo_app/lib/features/game/presentation/widgets/`)

| Widget | Responsibility |
|--------|----------------|
| `echo_indicator.dart` | Shows pending echo count + delay info |
| `echo_replay_highlight.dart` | Brief glow on cells affected by echo replay |

### `EchoIndicator` design

- Display: `"Echo: {pendingCount} pending"` with `EchoTheme.echo` color
- Optional: small icons/chips per pending echo (count only for MVP)
- Position: below board or in HUD area on `GameScreen`

### Echo replay feedback

| Event | UI response |
|-------|-------------|
| `EchoTriggered` | Highlight swapped/affected cells with `EchoTheme.echoGlow`; duration `EchoTheme.durationNormal` |
| `EchoSkipped` | Subtle fade on indicator (optional pulse); no board change animation |

### `GameController` integration

- Expose `pendingEchoCount` from `state.echoQueue` length (already partially done)
- Pass `lastEvents` to widgets for replay detection
- UI reacts to events only — never computes echo timing

## Data / Storage

- None

## Analytics Events

| Event | When |
|-------|------|
| — | Deferred |

## Acceptance Criteria

- [x] Pending echo count visible during gameplay
- [x] `EchoTriggered` causes visible highlight on affected cells
- [x] `EchoSkipped` does not show error dialog (subtle indicator only)
- [x] Uses `EchoTheme` tokens (`echo`, `echoGlow`, durations)
- [x] No echo timing logic in widgets — reads `EngineEvent` only
- [x] Widget test: indicator shows correct pending count
- [x] `melos run test` passes

## Out of Scope

- Echo queue timeline / turn-by-turn preview
- Sound effects on echo
- Tutorial explaining Echo (separate onboarding)
- Animating piece movement during echo (see [match-animations](../match-animations/RFC.md))

## Test Plan

- **Engine tests:** None
- **App tests:** `packages/echo_app/test/widget/echo_indicator_test.dart`
- **Manual QA:** Make 2 swaps, verify count shows 2 pending; wait for echo, see highlight

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- `docs/design/DESIGN_SYSTEM.md` (if new echo tokens needed)
- RFC → Shipped when complete

## Feature Prompt (for implementation)

```
Scope: packages/echo_app/lib/features/game/presentation/widgets/echo_*
Layer: app
Reference: docs/features/echo-indicator-ui/RFC.md, docs/decisions/0003-echo-on-board-behavior.md
Do NOT: Echo scheduling in UI; engine changes; hardcoded colors
Acceptance: Echo indicator widget test passes; replay highlight on EchoTriggered
Docs: CURRENT_STATE.md, RFC → Shipped
```
