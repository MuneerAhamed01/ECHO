# Echo Mechanic — Canonical Spec

> This document is the source of truth for the Echo mechanic. Changes require an ADR.

## Definition

**Echo** is a game mechanic where every player action is automatically replayed after a fixed number of turns.

## Rules (Foundation)

1. When a player submits an action on turn `N`, it is applied immediately.
2. The same action is scheduled to replay on turn `N + delayTurns`.
3. `delayTurns` is configurable per level via `EchoConfig`.
4. Default delay: **3 turns** (adjustable per level).

## Engine Implementation

```
PlayerAction → applied immediately → enqueued in EchoQueue
Turn advances → EchoQueue drains actions for current turn → replayed
```

Key types (in `echo_engine`):
- `PlayerAction` — player intent (Swap, Tap, etc.)
- `EchoQueue` — immutable pending echo list
- `EchoConfig` — delay configuration
- `GameSession` — applies actions, advances turns, triggers echoes

## Events

| Event | When |
|-------|------|
| `ActionApplied` | Player action processed |
| `TurnAdvanced` | Turn counter incremented |
| `EchoTriggered` | Scheduled echo replays successfully |
| `EchoSkipped` | Echo replay skipped (illegal on current board) |

## UI Responsibility

Flutter listens to `EngineEvent` and animates. UI never decides when Echo fires.

## Board Replay Behavior

Resolved by [ADR-0003](../decisions/0003-echo-on-board-behavior.md):

- [x] Can Echo actions be blocked by new board state? **Yes** — illegal replays are skipped
- [x] Do Echo replays also schedule new Echoes (chain)? **No** in MVP
- [x] What happens if an Echo action is illegal on replay? **Silent skip** + `EchoSkipped` event

## Worked Example

```
Turn 0: Player swaps (0,0)↔(0,1) → scheduled echo at turn 3
Turn 1: Player swaps (2,2)↔(2,3) → scheduled echo at turn 4
Turn 2: (no echo)
Turn 3: Echo replays swap (0,0)↔(0,1) — or skips if illegal
Turn 4: Echo replays swap (2,2)↔(2,3)
```
