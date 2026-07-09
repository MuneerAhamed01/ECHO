# core/

**Owner:** Engine / game logic  
**Status:** Implemented (board grid)

## Purpose

Board primitives: coordinates, grid cells, pieces, and the immutable board model.

## Contains

- `Coordinate` — grid position
- `PieceColor` — candy color enum (5 default + orange)
- `Piece` — colored candy
- `Cell` — optional piece holder
- `Board` — immutable rows × cols grid

## May contain

- Grid dimensions, cell identifiers

## Must NOT contain

- Flutter imports
- Match rules or scoring logic

## See also

- [docs/features/board-grid/RFC.md](../../../../docs/features/board-grid/RFC.md)
- [docs/architecture/ENGINE.md](../../../../docs/architecture/ENGINE.md)
