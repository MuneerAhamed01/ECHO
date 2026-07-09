# Level Select

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: app

## Problem

Home screen hardcodes "Play Level 1". Players cannot choose levels, see unlock status, or view earned stars. MVP requires level select with linear progression.

## User Story

As a player, I want to see all available levels with lock/unlock status and my star ratings so that I can track progression and replay levels.

## Dependencies

- [levels-and-objectives](../levels-and-objectives/RFC.md) — level catalog
- [progress-persistence](../progress-persistence/RFC.md) — unlock + stars
- Blocks: none (terminal app feature for navigation flow)

## Engine Impact

- [ ] No engine changes

## UI Impact

- [x] App changes required

### New feature module (`packages/echo_app/lib/features/level_select/`)

```
level_select/
  presentation/
    screens/level_select_screen.dart
    widgets/level_tile.dart
    controllers/level_select_controller.dart
```

### Route

- Path: `/levels`
- Registered in `app_router.dart`
- Home screen navigates to `/levels` instead of direct `/play/level-1`

### `LevelSelectScreen` behavior

| Level state | Visual |
|-------------|--------|
| Locked | Greyed tile, lock icon, not tappable |
| Unlocked, not completed | Number + empty stars |
| Completed | Number + filled stars (1–3) |

### `LevelSelectController`

- Loads level catalog (10 levels from assets manifest or static list)
- Loads `GameProgress` via `LoadProgressUseCase`
- Exposes `List<LevelSelectItem>` with `id`, `name`, `isLocked`, `stars`

### Navigation

- Tap unlocked level → `context.go('/play/$levelId')`
- Back → Home

## Data / Storage

- Reads [PROGRESS_SCHEMA.md](../progress-persistence/PROGRESS_SCHEMA.md)
- Level metadata from assets or bundled level index JSON

## Analytics Events

| Event | When |
|-------|------|
| `level_select_opened` | Screen shown (future) |
| `level_selected` | Player taps level (future) |

## Acceptance Criteria

- [x] `/levels` route shows grid of 10 levels
- [x] Level 1 unlocked on first launch; others locked
- [x] Completed levels show correct star count (0–3)
- [x] Locked levels are not tappable
- [x] Tapping unlocked level starts game at `/play/:levelId`
- [x] Home screen links to level select (not hardcoded level 1)
- [x] Uses theme tokens only (no hardcoded colors)
- [x] Widget test: level select renders 10 tiles
- [x] `melos run test` passes

## Out of Scope

- World/map scrolling layout (simple grid OK for MVP)
- Level preview thumbnails
- Search / filter
- Daily challenge entry point

## Test Plan

- **Engine tests:** None
- **App tests:** `packages/echo_app/test/widget/level_select_screen_test.dart`
- **Manual QA:** Unlock flow after completing level 1

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- `packages/echo_app/lib/features/README.md`
- RFC → Shipped when complete

## Feature Prompt (for implementation)

```
Scope: packages/echo_app/lib/features/level_select/, packages/echo_app/lib/navigation/app_router.dart, packages/echo_app/lib/features/home/
Layer: app
Reference: docs/features/level-select/RFC.md
Do NOT: Engine changes; game rules in widgets; hardcoded colors
Acceptance: Level select widget test passes; unlock states correct; Home → /levels
Docs: CURRENT_STATE.md, RFC → Shipped
```
