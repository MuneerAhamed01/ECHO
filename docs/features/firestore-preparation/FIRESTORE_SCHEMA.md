# Firestore Schema

Canonical document shapes for Echo Puzzle cloud data. Version with `schemaVersion` on every root document.

## `users/{uid}`

```json
{
  "schemaVersion": 1,
  "displayName": "Player",
  "createdAt": "2026-07-09T12:00:00.000Z",
  "lastSeenAt": "2026-07-09T12:00:00.000Z",
  "platform": "ios"
}
```

| Field | Type | Required | Notes |
|-------|------|----------|-------|
| `schemaVersion` | int | yes | Migration hook |
| `displayName` | string | no | From auth provider or default |
| `createdAt` | timestamp | yes | Server timestamp on create |
| `lastSeenAt` | timestamp | yes | Updated on app resume |
| `platform` | string | no | `ios` / `android` |

## `users/{uid}/progress/main`

Mirrors local [PROGRESS_SCHEMA.md](../progress-persistence/PROGRESS_SCHEMA.md) with cloud metadata:

```json
{
  "schemaVersion": 1,
  "progress": { },
  "updatedAt": "2026-07-09T12:00:00.000Z",
  "clientRevision": 42
}
```

| Field | Type | Required | Notes |
|-------|------|----------|-------|
| `schemaVersion` | int | yes | Matches progress schema version |
| `progress` | map | yes | Same shape as Hive `game_progress` |
| `updatedAt` | timestamp | yes | Last cloud write |
| `clientRevision` | int | yes | Monotonic counter for conflict detection |

## Future collections (not in prep scope)

| Path | Purpose |
|------|---------|
| `leaderboards/{boardId}/entries/{uid}` | Phase 5 |
| `daily_challenges/{date}` | Phase 5 |

## Indexes

None required for prep. Add composite indexes when leaderboard queries ship.

## Related

- [ADR-0004](../../decisions/0004-firebase-auth-firestore.md)
- [firestore-preparation RFC](RFC.md)
