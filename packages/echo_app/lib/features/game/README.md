# game/

**Owner:** Game feature  
**Status:** Implemented (presentation scaffold)

## Purpose

Active gameplay screen: board rendering, input capture, Echo UI indicators.

## Structure

```
game/
  presentation/
    screens/game_screen.dart
    controllers/game_controller.dart
```

## Routes

- `/play/:levelId` — `GameScreen`

## Rules

- `GameController` bridges `GameSession` → UI state
- No match detection or scoring in widgets

## See also

- [../README.md](../README.md)
- [docs/features/board-grid/RFC.md](../../../../../docs/features/board-grid/RFC.md)
