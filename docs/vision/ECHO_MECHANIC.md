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
| `EchoTriggered` | Scheduled echo replays |

## UI Responsibility

Flutter listens to `EngineEvent` and animates. UI never decides when Echo fires.

## Open Questions (resolve via ADR)

- [ ] Can Echo actions be blocked by new board state?
- [ ] Do Echo replays also schedule new Echoes (chain)?
- [ ] What happens if an Echo action is illegal on replay?

## Worked Example

```
Turn 0: Player taps (0,0) → scheduled echo at turn 3
Turn 1: Player taps (1,1) → scheduled echo at turn 4
Turn 2: (no echo)
Turn 3: Echo replays tap (0,0)
Turn 4: Echo replays tap (1,1)
```
