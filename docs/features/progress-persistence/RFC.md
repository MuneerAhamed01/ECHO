# Progress Persistence

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: app

## Problem

Player progress (unlocked levels, stars, best scores) is lost on app restart. MVP requires offline persistence per [MVP_SCOPE.md](../../vision/MVP_SCOPE.md).

## User Story

As a player, I want my level progress and star ratings saved so that I can continue where I left off after closing the app.

## Dependencies

- [levels-and-objectives](../levels-and-objectives/RFC.md) — level IDs and star calculation
- Blocks: [level-select](../level-select/RFC.md)

## Engine Impact

- [ ] No engine changes

## UI Impact

- [x] App changes required

### New types (`packages/echo_app/lib/`)

| Path | Type | Responsibility |
|------|------|----------------|
| `features/progress/domain/game_progress.dart` | `GameProgress` | Freezed model matching [PROGRESS_SCHEMA.md](PROGRESS_SCHEMA.md) |
| `features/progress/domain/level_progress.dart` | `LevelProgress` | Per-level stars, score, completed |
| `features/progress/application/load_progress_use_case.dart` | `LoadProgressUseCase` | Read from `StoragePort` |
| `features/progress/application/save_progress_use_case.dart` | `SaveProgressUseCase` | Write on level complete |
| `features/progress/infrastructure/progress_repository.dart` | `ProgressRepository` | JSON serialize/deserialize |
| `di/providers.dart` | providers | `progressRepositoryProvider`, use case providers |

### Integration points

- `GameController` calls `SaveProgressUseCase` on level win
- `LevelSelectScreen` reads `LoadProgressUseCase` for lock/star display
- Uses existing `StoragePort` / `HiveStorage` — no new dependency

## Data / Storage

Schema: [PROGRESS_SCHEMA.md](PROGRESS_SCHEMA.md)

Storage key: `game_progress`

## Analytics Events

| Event | When |
|-------|------|
| — | Deferred |

## Acceptance Criteria

- [x] `GameProgress` Freezed model with JSON serialization
- [x] Default progress on first launch: level 1 unlocked only
- [x] Completing level N unlocks level N+1
- [x] Stars and best score updated only if improved
- [x] Progress survives app restart (Hive)
- [x] `LoadProgressUseCase` and `SaveProgressUseCase` unit tested with `InMemoryStorage`
- [x] `GameController` saves progress on win
- [x] `melos run test` passes

## Out of Scope

- Cloud save / account sync
- Multiple save slots
- Progress export/import
- Achievements

## Test Plan

- **Engine tests:** None
- **App tests:**
  - `packages/echo_app/test/unit/progress_repository_test.dart`
  - `packages/echo_app/test/unit/save_progress_use_case_test.dart`
- **Manual QA:** Complete level 1 → restart app → level 2 unlocked, stars visible

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- RFC → Shipped when complete

## Feature Prompt (for implementation)

```
Scope: packages/echo_app/lib/features/progress/, packages/echo_app/lib/di/providers.dart
Layer: app
Reference: docs/features/progress-persistence/RFC.md, docs/features/progress-persistence/PROGRESS_SCHEMA.md
Do NOT: Engine changes; cloud sync; game rules in repository
Acceptance: Progress unit tests pass; restart preserves unlock + stars
Docs: CURRENT_STATE.md, RFC → Shipped
```
