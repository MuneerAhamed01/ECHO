# state/

**Owner:** Engine / game logic  
**Status:** Partial (board fields implemented)

## Purpose

Immutable game snapshots representing board truth at a point in time.

## Contains

- `GameState` — level, turn, echo queue, board, score, moves, phase
- `GamePhase` — playing, won, lost

## Must NOT contain

- Mutable fields
- Flutter or UI types

## See also

- [docs/features/board-grid/RFC.md](../../../../docs/features/board-grid/RFC.md)
- [docs/architecture/ENGINE.md](../../../../docs/architecture/ENGINE.md)
