# echo_engine Folder

**Owner:** Game logic / simulation

## Responsibility

Pure Dart game engine. All rules, state, Echo mechanic.

## src/ module ownership

| Module | Status | Purpose |
|--------|--------|---------|
| `core/` | Scaffolded | Coordinates, grid primitives |
| `actions/` | Implemented | PlayerAction sealed hierarchy |
| `echo/` | Implemented | EchoQueue, scheduling config |
| `engine/` | Scaffolded | GameSession orchestrator |
| `state/` | Scaffolded | Immutable GameState snapshots |
| `levels/` | Scaffolded | LevelDefinition, objectives |
| `events/` | Implemented | EngineEvent types |
| `rules/` | Scaffolded | Match detection, gravity, scoring |
| `rng/` | Scaffolded | Seeded randomness |
| `serialization/` | Scaffolded | Save/replay JSON |

Each `src/` module has its own `README.md`. Public API exported only via `lib/echo_engine.dart`.

## test/ layout

| Folder | Purpose |
|--------|---------|
| `unit/` | Engine logic tests (required for new public APIs) |

## NEVER Put Here

- Flutter imports
- UI widgets or layout
- Analytics calls
- Storage / database code
- Asset paths

## Import Rule

```
echo_engine → dart SDK only
echo_app    → may import echo_engine (barrel only)
```

## See also

- [packages/echo_engine/README.md](../../packages/echo_engine/README.md)
- [architecture/ENGINE.md](../architecture/ENGINE.md)
- [architecture/FOLDER_STRUCTURE.md](../architecture/FOLDER_STRUCTURE.md)
