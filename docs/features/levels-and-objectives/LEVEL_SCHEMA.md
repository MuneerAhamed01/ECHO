# Level JSON Schema

Canonical schema for level definition files loaded by `echo_engine`.

## File naming

```
packages/echo_app/assets/levels/level_001.json
packages/echo_app/assets/levels/level_002.json
...
packages/echo_app/assets/levels/level_010.json
```

Minimum **10 levels** for MVP.

## Schema (version 1)

```json
{
  "schemaVersion": 1,
  "id": "level_001",
  "name": "First Echo",
  "grid": {
    "rows": 8,
    "cols": 8
  },
  "pieceColors": 5,
  "echoDelayTurns": 3,
  "moveLimit": 25,
  "starThresholds": [1000, 2000, 3000],
  "seed": 42,
  "initialBoard": null
}
```

## Field reference

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `schemaVersion` | int | yes | Schema version; MVP uses `1` |
| `id` | string | yes | Unique level ID; matches filename stem |
| `name` | string | yes | Display name in level select |
| `grid.rows` | int | yes | Board height; MVP range 7–9 |
| `grid.cols` | int | yes | Board width; MVP range 7–9 |
| `pieceColors` | int | yes | Number of colors; MVP range 5–6 |
| `echoDelayTurns` | int | yes | Echo delay; default 3 |
| `moveLimit` | int | yes | Max player moves before lose |
| `starThresholds` | int[3] | yes | Score needed for 1, 2, 3 stars |
| `seed` | int | yes | RNG seed for board generation |
| `initialBoard` | string[][] \| null | yes | `null` = generate from seed; or color name grid |

## `initialBoard` format (optional)

When not `null`, a 2D array of color name strings:

```json
"initialBoard": [
  ["red", "blue", "green", "yellow", "red", "blue", "green", "yellow"],
  ["blue", "green", "yellow", "red", "blue", "green", "yellow", "red"]
]
```

- Must match `grid.rows × grid.cols`
- Must not contain pre-existing matches of 3+ (validated at load time)
- Color names must match `PieceColor` enum values

## Star calculation

| Stars | Condition |
|-------|-----------|
| 0 | Level not completed |
| 1 | Win with `score >= starThresholds[0]` |
| 2 | Win with `score >= starThresholds[1]` |
| 3 | Win with `score >= starThresholds[2]` |

## Win / lose conditions

| Outcome | Condition |
|---------|-----------|
| **Win** | `score >= starThresholds[0]` before moves exhausted |
| **Lose** | `movesRemaining == 0` and `score < starThresholds[0]` |

## Difficulty curve (MVP guidance)

| Levels | Grid | Colors | Moves | Echo delay | Star thresholds |
|--------|------|--------|-------|------------|-----------------|
| 1–3 | 7×7 | 5 | 30 | 3 | [500, 1000, 1500] |
| 4–6 | 8×8 | 5 | 25 | 3 | [1000, 2000, 3000] |
| 7–10 | 8×8–9×9 | 6 | 20–25 | 2–3 | [1500, 3000, 5000] |

## Validation rules (at load time)

- `pieceColors` ≤ 6 and ≥ 3
- `starThresholds` strictly ascending
- `moveLimit` > 0
- `echoDelayTurns` ≥ 1
- `grid.rows` and `grid.cols` between 7 and 9

## Related

- [levels-and-objectives RFC](RFC.md)
- [packages/echo_app/assets/levels/README.md](../../../../packages/echo_app/assets/levels/README.md)
