# Progress Save Schema

Canonical schema for local game progress stored via `StoragePort` / Hive.

## Storage key

```
game_progress
```

Stored as JSON string in Hive box `echo_app_settings` (or dedicated box `echo_game_progress` if preferred at implementation).

## Schema (version 1)

```json
{
  "version": 1,
  "highestUnlockedLevel": 3,
  "levels": {
    "level_001": {
      "completed": true,
      "stars": 2,
      "bestScore": 2100
    },
    "level_002": {
      "completed": true,
      "stars": 3,
      "bestScore": 3500
    },
    "level_003": {
      "completed": false,
      "stars": 0,
      "bestScore": 800
    }
  }
}
```

## Field reference

| Field | Type | Description |
|-------|------|-------------|
| `version` | int | Schema version; MVP uses `1` |
| `highestUnlockedLevel` | int | Highest level number unlocked (1-based index) |
| `levels` | map | Per-level progress keyed by level `id` |
| `levels[id].completed` | bool | True if player ever won this level |
| `levels[id].stars` | int | Best stars earned (0–3) |
| `levels[id].bestScore` | int | Highest score achieved on this level |

## Unlock rules

- **Level 1** always unlocked on first launch (`highestUnlockedLevel >= 1`)
- Completing level N unlocks level N+1
- `highestUnlockedLevel = max(highestUnlockedLevel, completedLevelIndex + 1)`
- Linear unlock only — no skipping

## Update rules on level complete

When player wins level `level_N` with `score` and `stars`:

1. Set `levels[level_N].completed = true`
2. `levels[level_N].stars = max(existing, newStars)`
3. `levels[level_N].bestScore = max(existing, score)`
4. If N was highest unlocked: `highestUnlockedLevel = N + 1`

## Default state (first launch)

```json
{
  "version": 1,
  "highestUnlockedLevel": 1,
  "levels": {}
}
```

## Migration

- MVP: only `version: 1`; unknown version → reset to default (log warning)

## Related

- [progress-persistence RFC](RFC.md)
- [level-select RFC](../level-select/RFC.md)
