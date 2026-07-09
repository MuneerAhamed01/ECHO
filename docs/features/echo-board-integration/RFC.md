# Echo Board Integration

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: engine

## Problem

`GameSession` schedules and drains echoes but does not apply replayed actions to the board. Echo is the core differentiator — without board integration, the mechanic has no gameplay impact.

## User Story

As a player, I want my past moves to replay on the board after N turns so that I must plan ahead around my own Echo.

## Dependencies

- [ADR-0003](../../decisions/0003-echo-on-board-behavior.md) — skip illegal, no chains
- [board-grid](../board-grid/RFC.md)
- [match-rules](../match-rules/RFC.md)
- Blocks: [game-board-ui](../game-board-ui/RFC.md), [echo-indicator-ui](../echo-indicator-ui/RFC.md)



## Engine Impact

- [x] Engine changes required



### `GameSession` changes (`packages/echo_engine/lib/src/engine/game_session.dart`)

1. `apply(PlayerAction)` — player path:
  - Validate action via rules pipeline
  - If valid: mutate board, run `resolveBoard`, decrement `movesRemaining`, schedule echo
  - Emit `ActionApplied`, increment turn, drain echoes, emit `TurnAdvanced`
2. `_processEchoesForCurrentTurn()` — echo path:
  - For each due echo: attempt same `PlayerAction` on current board
  - If valid: mutate board, run `resolveBoard`, emit `EchoTriggered`
  - If invalid: emit `EchoSkipped` (per ADR-0003)
  - **Do not** schedule new echo; **do not** consume player move



### New event (`packages/echo_engine/lib/src/events/engine_event.dart`)

```dart
final class EchoSkipped extends EngineEvent {
  const EchoSkipped({
    required this.action,
    required this.turn,
    required this.originalTurn,
    required this.reason,
  });
  final PlayerAction action;
  final int turn;
  final int originalTurn;
  final EchoSkipReason reason;
}

enum EchoSkipReason {
  outOfBounds,
  notAdjacent,
  noMatchCreated,
  invalidAction,
}
```



### Sequence: full turn with echo

```mermaid
sequenceDiagram
  participant Player
  participant GS as GameSession
  participant Rules as RulesPipeline
  participant EQ as EchoQueue

  Player->>GS: apply(SwapAction)
  GS->>Rules: validate + resolve
  Rules-->>GS: new board
  GS->>EQ: schedule(action, turn, delay)
  GS->>GS: turn++
  GS->>EQ: drainForTurn(current)
  alt echo valid
    GS->>Rules: apply echo action + resolve
    GS-->>Player: EchoTriggered
  else echo illegal
    GS-->>Player: EchoSkipped
  end
  GS-->>Player: TurnAdvanced
```





## UI Impact

- [echo-indicator-ui](../echo-indicator-ui/RFC.md) listens for `EchoTriggered` and `EchoSkipped`



## Data / Storage

- None



## Analytics Events


| Event            | When                          |
| ---------------- | ----------------------------- |
| `echo_triggered` | Echo replay succeeds (future) |
| `echo_skipped`   | Echo replay skipped (future)  |




## Acceptance Criteria

- [x] Player `apply()` runs full rules pipeline and schedules echo
- [x] Echo replay uses same rules pipeline as player actions
- [x] Illegal echo replays emit `EchoSkipped`; board unchanged for that echo
- [x] Echo replays do **not** call `EchoQueue.schedule()`
- [x] Echo replays do **not** decrement `movesRemaining`
- [x] `EchoTriggered` emitted on successful replay
- [x] Integration test: swap → wait N turns → echo mutates board correctly
- [x] Integration test: board change makes echo illegal → `EchoSkipped`
- [x] `melos run test:engine` passes



## Out of Scope

- Echo chains (future ADR)
- Forced/teleport echoes
- Multiple echoes on same turn ordering beyond FIFO queue order
- UI animation of echo replay



## Test Plan

- **Engine tests:** `packages/echo_engine/test/unit/echo_board_integration_test.dart`
  - Echo fires after `delayTurns` and swaps same coordinates
  - Echo skipped when target cells out of bounds
  - Echo skipped when swap would not create match
  - No new echo scheduled from echo replay
  - Move count unchanged after echo
- **Widget tests:** None
- **Manual QA:** After [game-board-ui](../game-board-ui/RFC.md) — verify echo visible on board



## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- `docs/vision/ECHO_MECHANIC.md` (event table already updated)
- `docs/architecture/ENGINE.md`
- RFC → Shipped when complete



## Feature Prompt (for implementation)

```
Scope: packages/echo_engine/lib/src/engine/game_session.dart, packages/echo_engine/lib/src/events/
Layer: engine
Reference: docs/features/echo-board-integration/RFC.md, docs/decisions/0003-echo-on-board-behavior.md
Do NOT: Flutter imports; echo chains; UI changes
Acceptance: Echo integration tests pass; EchoSkipped event exists; no move consumption on echo
Docs: CURRENT_STATE.md, ENGINE.md, RFC → Shipped
```

