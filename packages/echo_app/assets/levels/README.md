# levels/

Level definition JSON files loaded by the app and passed to `echo_engine`.

## Naming

```
level_001.json
level_002.json
...
level_010.json
```

Minimum **10 levels** required for MVP.

## Schema

See [docs/features/levels-and-objectives/LEVEL_SCHEMA.md](../../../docs/features/levels-and-objectives/LEVEL_SCHEMA.md) for the canonical JSON schema.

## Loading

- App reads JSON from assets at runtime
- Parses via `LevelLoader` (engine) — see [levels-and-objectives RFC](../../../docs/features/levels-and-objectives/RFC.md)
- Passes `LevelDefinition` to `GameSession.start()`

## Example

```json
{
  "schemaVersion": 1,
  "id": "level_001",
  "name": "First Echo",
  "grid": { "rows": 8, "cols": 8 },
  "pieceColors": 5,
  "echoDelayTurns": 3,
  "moveLimit": 25,
  "starThresholds": [1000, 2000, 3000],
  "seed": 42,
  "initialBoard": null
}
```
