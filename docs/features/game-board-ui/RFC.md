# Game Board UI

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: app

## Problem

`GameScreen` shows debug text and tap buttons instead of a playable board. Players cannot see pieces, make swaps, or observe match outcomes. This blocks the MVP vertical slice.

## User Story

As a player, I want to see the puzzle board and swap adjacent candies so that I can play the match-3 game with touch input.

## Dependencies

- [board-grid](../board-grid/RFC.md)
- [match-rules](../match-rules/RFC.md)
- [echo-board-integration](../echo-board-integration/RFC.md)
- [levels-and-objectives](../levels-and-objectives/RFC.md)
- Blocks: [echo-indicator-ui](../echo-indicator-ui/RFC.md), [match-animations](../match-animations/RFC.md)

## Engine Impact

- [ ] No engine changes

## UI Impact

- [x] App changes required

### Expanded `GameViewState` (`packages/echo_app/lib/features/game/presentation/controllers/game_controller.dart`)

```dart
@freezed
class GameViewState with _$GameViewState {
  const factory GameViewState({
    required int turn,
    required int pendingEchoCount,
    required List<EngineEvent> lastEvents,
    required List<List<CellViewModel>> cells,
    required int score,
    required int movesRemaining,
    required GamePhase phase,
    required List<int> starThresholds,
    Coordinate? selectedCell,
  }) = _GameViewState;
}

class CellViewModel {
  const CellViewModel({this.color, this.isEmpty = false});
  final PieceColor? color;
  final bool isEmpty;
}
```

### New widgets (`packages/echo_app/lib/features/game/presentation/widgets/`)

| Widget | Responsibility |
|--------|----------------|
| `board_grid.dart` | Renders N×M grid from `GameViewState.cells` |
| `board_cell.dart` | Single cell; piece color via theme tokens |
| `game_hud.dart` | Score, moves remaining, star progress |
| `game_overlay.dart` | Win/lose overlay with retry/continue |

### Input handling

- **Tap cell** → select (highlight via `selectedCell`)
- **Tap adjacent cell** → submit `SwapAction(from, to)` to `GameController`
- **Tap same cell** → deselect
- **Tap non-adjacent** → move selection
- Disabled when `phase != playing`

### `GameController` changes

- Load `LevelDefinition` from assets via `LevelLoader` (not inline stub)
- `submitSwap(Coordinate from, Coordinate to)` → `_session.apply(SwapAction(...))`
- Project full board state into `GameViewState`
- On win: trigger `SaveProgressUseCase` ([progress-persistence](../progress-persistence/RFC.md))
- Remove debug tap buttons

### `GameScreen` layout

```
┌─────────────────────────┐
│ GameHUD (score, moves)  │
├─────────────────────────┤
│                         │
│      BoardGrid          │
│                         │
├─────────────────────────┤
│ EchoIndicator (separate │
│ RFC)                    │
└─────────────────────────┘
```

## Data / Storage

- Loads level JSON from route param `levelId`

## Analytics Events

| Event | When |
|-------|------|
| — | Deferred |

## Acceptance Criteria

- [x] Board renders all cells with correct colors from engine state
- [x] Swap gesture submits `SwapAction` only for adjacent cells
- [x] Invalid swaps show no board change (engine rejects)
- [x] HUD shows score, moves remaining, star thresholds
- [x] Win/lose overlay appears when `phase` changes
- [x] No match detection or game rules in widgets
- [x] Theme tokens only (`EchoTheme`, `AppColors`) — no hardcoded colors
- [x] Widget test: board renders 8×8 grid from mock state
- [x] `melos run test` passes

## Out of Scope

- Echo visual effects ([echo-indicator-ui](../echo-indicator-ui/RFC.md))
- Match/clear animations ([match-animations](../match-animations/RFC.md))
- Special piece visuals
- Haptic feedback
- Drag-to-swap (tap-to-select + tap-to-swap is sufficient for MVP)

## Test Plan

- **Engine tests:** None
- **App tests:**
  - `packages/echo_app/test/widget/board_grid_test.dart`
  - `packages/echo_app/test/widget/game_screen_test.dart`
- **Manual QA:** Play level 1 start-to-finish on simulator

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- `packages/echo_app/lib/features/game/README.md`
- RFC → Shipped when complete

## Feature Prompt (for implementation)

```
Scope: packages/echo_app/lib/features/game/presentation/
Layer: app
Reference: docs/features/game-board-ui/RFC.md
Do NOT: Match rules in widgets; engine changes; hardcoded colors
Acceptance: Board widget test passes; swap input works; HUD shows score/moves
Docs: CURRENT_STATE.md, RFC → Shipped
```
