# ADR-0003: Echo Replay Behavior on Board

Date: 2026-07-09
Status: Accepted

## Context

The Echo mechanic schedules player actions for delayed replay. With a match-3 board, replayed actions may become illegal due to board changes (pieces moved, cells cleared, swapped positions occupied differently). Three open questions in [ECHO_MECHANIC.md](../vision/ECHO_MECHANIC.md) must be resolved before engine board integration.

## Decision

### 1. Echo actions can be blocked by board state

When an echo fires, the engine **re-attempts the original `PlayerAction`** against the current board. If the action is illegal (out of bounds, non-adjacent swap, no valid match after swap, blocked cell), the replay is **skipped**.

### 2. No echo chains in MVP

Only **player-initiated** actions enter `EchoQueue`. Echo replays do **not** schedule new echoes. `EchoQueue.schedule()` is called only from `GameSession.apply()` for player actions.

### 3. Illegal echo replays are silently skipped

Skipped echoes:
- Do **not** consume a player move
- Do **not** increment the turn counter again
- Do **not** fail the level or penalize the player
- Emit `EchoSkipped(action, turn, originalTurn, reason)` for UI/debug

Successful echo replays:
- Mutate the board via the same rules pipeline as player actions
- Emit `EchoTriggered(action, turn, originalTurn)` (existing event)
- Run match detection, gravity, and refill after the replay

### Player vs echo action application

| Aspect | Player action | Echo replay |
|--------|---------------|-------------|
| Schedules new echo | Yes | No |
| Consumes move | Yes (if valid) | No |
| Illegal action | Rejected; move not consumed | Skipped silently |
| Board mutation | Yes (if valid) | Yes (if valid) |

## Consequences

### Positive
- Predictable MVP behavior — players learn Echo without chain complexity
- No deadlock from illegal echoes blocking game flow
- `EchoSkipped` gives UI a hook for subtle feedback without punishing the player

### Negative
- Echo may feel less impactful when board changes make replays irrelevant
- Future "echo chains" feature requires a new ADR and level design review

## Alternatives Considered

1. **Echo chains (replay schedules new echo)** — rejected for MVP; increases cognitive load and balance complexity
2. **Fail echo loudly (error event, lose move)** — rejected; punishes players for board evolution they cannot fully control
3. **Force echo (teleport pieces to make swap valid)** — rejected; breaks match-3 fairness and determinism

## Related

- [ECHO_MECHANIC.md](../vision/ECHO_MECHANIC.md)
- [echo-board-integration RFC](../features/echo-board-integration/RFC.md)
