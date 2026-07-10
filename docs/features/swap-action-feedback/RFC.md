# Swap Action Feedback

Status: Draft
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: app
Priority: P1
Phase: 5 (holdable)

> **Naming note:** Requested as "Swap wise action" — scoped as per-`SwapAction` player feedback (animation, rejection, hooks). Not an engine `PlayerAction` type change.

## Problem

Swaps are functionally correct ([game-board-ui](../game-board-ui/RFC.md)) but lack juice: invalid swaps fail silently, valid swaps jump instantly to match resolution, and there is no visual distinction between player swaps and echo replays beyond the echo glow.

## User Story

As a player, I want clear visual and audio feedback for every swap I attempt so that the board feels responsive and I understand when a move is illegal.

## Dependencies

- [game-board-ui](../game-board-ui/RFC.md)
- [match-animations](../match-animations/RFC.md)
- [sound-effects](../sound-effects/RFC.md) — invalid/valid swap SFX
- [echo-indicator-ui](../echo-indicator-ui/RFC.md)

## Engine Impact

- [ ] No engine changes
- Invalid swap detection stays in app: attempt swap only when adjacent; engine rejects non-matching swaps via `ActionApplier` returning `applied: false`

## UI Impact

- [x] App changes required

### New types (`packages/echo_app/lib/`)

| Path | Type | Responsibility |
|------|------|----------------|
| `features/game/presentation/widgets/swap_animation_overlay.dart` | `SwapAnimationOverlay` | Tweens two cells exchanging positions |
| `features/game/presentation/models/swap_feedback_state.dart` | `SwapFeedbackState` | `idle`, `animating`, `rejected` |
| `features/game/presentation/controllers/game_controller.dart` | updates | Orchestrate swap feedback lifecycle |

### Valid swap sequence

```
1. User selects adjacent cell
2. UI: SwapAnimationOverlay animates exchange (150–200ms, EchoTheme.durationFast)
3. Controller: submit SwapAction to engine
4. If applied: proceed to match animations (existing)
5. If not applied (edge case): revert animation + reject feedback
```

### Invalid swap (non-matching)

When engine returns no state change after swap:

1. Play `invalid_swap.mp3` via `GameAudioController`
2. Shake selected pair (horizontal offset animation, 2 cycles)
3. Revert cells to original positions
4. Clear selection

### Invalid swap (non-adjacent)

Existing behavior: move selection — no engine call.

### Echo swap distinction

When `EchoTriggered` with `SwapAction`:

- Use `EchoTheme.echoGlow` (existing)
- Optional: slower swap tween vs player swap (1.2× duration)

### `GameViewState` additions

```dart
SwapFeedbackState swapFeedback = SwapFeedbackState.idle;
Coordinate? swapFrom;
Coordinate? swapTo;
```

## Data / Storage

None.

## Analytics Events

| Event | When |
|-------|------|
| `swap_invalid` | Engine rejected swap |
| `swap_valid` | Engine accepted swap |

## Acceptance Criteria

- [ ] Valid swap shows brief exchange animation before match clear
- [ ] Invalid swap shows shake + revert without board desync
- [ ] Invalid swap SFX plays when sound enabled
- [ ] Input disabled during swap animation
- [ ] Echo replays visually distinct from player swaps
- [ ] Widget test: reject animation triggers on mock failed swap
- [ ] `melos run test` passes

## Out of Scope

- Engine changes to `SwapAction` or new action types
- Power-up tap actions
- Haptic feedback (nice-to-have follow-up)
- Particle effects on swap

## Test Plan

- **Engine tests:** None
- **App tests:**
  - `test/widget/swap_animation_test.dart`
  - `test/unit/game_controller_swap_feedback_test.dart`
- **Manual QA:** Attempt non-matching adjacent swap → shake + sound; valid swap → smooth exchange

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- RFC → Shipped when complete

## Feature Prompt (for implementation)

```
Scope: packages/echo_app/lib/features/game/presentation/
Layer: app
Reference: docs/features/swap-action-feedback/RFC.md
Do NOT: Engine changes; new PlayerAction types
Acceptance: Swap animate + invalid reject; widget test passes
Docs: CURRENT_STATE.md, RFC → Shipped
```
