# Dashboard (Home Hub)

Status: Draft
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: app
Priority: P1
Phase: 5 (holdable)

## Problem

`HomeScreen` is a minimal placeholder (title + Play + Settings). Players lack at-a-glance progress, a clear continue path, and a premium first impression expected for store launch.

## User Story

As a player, I want a home dashboard showing my progress and quick actions so that I feel oriented and motivated to keep playing.

## Dependencies

- [progress-persistence](../progress-persistence/RFC.md) — stars, unlocks, scores
- [level-select](../level-select/RFC.md) — level catalog
- Optional: [authentication](../authentication/RFC.md) — account badge on dashboard
- Replaces: minimal `HomeScreen`

## Engine Impact

- [ ] No engine changes

## UI Impact

- [x] App changes required

### New types (`packages/echo_app/lib/`)

| Path | Type | Responsibility |
|------|------|----------------|
| `features/dashboard/presentation/screens/dashboard_screen.dart` | `DashboardScreen` | Replaces/enhances home |
| `features/dashboard/presentation/controllers/dashboard_controller.dart` | `DashboardController` | Loads progress summary |
| `features/dashboard/presentation/models/dashboard_view_state.dart` | `DashboardViewState` | Freezed projection |
| `features/dashboard/presentation/widgets/progress_summary_card.dart` | `ProgressSummaryCard` | Levels completed, total stars |
| `features/dashboard/presentation/widgets/continue_level_card.dart` | `ContinueLevelCard` | Next uncompleted or last played level |
| `features/dashboard/presentation/widgets/quick_actions_row.dart` | `QuickActionsRow` | Play, Levels, Settings |

### `DashboardViewState`

```dart
@freezed
class DashboardViewState with _$DashboardViewState {
  const factory DashboardViewState({
    required int levelsCompleted,
    required int totalStars,
    required int totalLevels,
    int? continueLevelId,
    @Default(false) bool isLoading,
  }) = _DashboardViewState;
}
```

### Layout (mobile)

```
┌─────────────────────────────┐
│  Echo Puzzle          [⚙]   │
├─────────────────────────────┤
│  Progress Summary Card      │
│  7/10 levels · 18★          │
├─────────────────────────────┤
│  Continue: Level 8          │
│  [ Continue ]               │
├─────────────────────────────┤
│  [ All Levels ]  [ Play ]   │
└─────────────────────────────┘
```

### Navigation

- Route `/` renders `DashboardScreen` (rename from `HomeScreen` or alias)
- Continue → `/play/:levelId`
- All Levels → `/levels`
- Settings → `/settings`

### Theming

- Use `AppTheme` tokens only — no hardcoded colors
- Hero tagline retained: "Plan ahead — your moves come back."

## Data / Storage

- Read-only via `LoadProgressUseCase`
- `continueLevelId` = lowest unlocked incomplete level, else highest unlocked

## Analytics Events

| Event | When |
|-------|------|
| `dashboard_view` | Screen shown |
| `dashboard_continue_tap` | Continue card tapped |
| `dashboard_play_tap` | Play quick action |

## Acceptance Criteria

- [ ] Dashboard replaces placeholder home with progress summary
- [ ] Continue card navigates to correct level
- [ ] Stars and completion count match persisted progress
- [ ] Loading state while progress loads
- [ ] Widget test: dashboard renders with mock progress
- [ ] Unit test: `continueLevelId` selection logic
- [ ] `melos run test` passes
- [ ] Responsive layout respects `AppBreakpoints`

## Out of Scope

- Daily challenge widget
- Leaderboard preview
- In-app notifications
- Animated background / parallax
- Tablet multi-column layout (v1.1)

## Test Plan

- **Engine tests:** None
- **App tests:**
  - `test/unit/dashboard_controller_test.dart`
  - `test/widget/dashboard_screen_test.dart`
- **Manual QA:** Complete 3 levels → dashboard shows 3/N and correct continue level

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- `docs/architecture/DATA_FLOW.md` — update `/` route description
- RFC → Shipped when complete

## Feature Prompt (for implementation)

```
Scope: packages/echo_app/lib/features/dashboard/, navigation route /
Layer: app
Reference: docs/features/dashboard/RFC.md
Do NOT: Engine changes; cloud data; new dependencies
Acceptance: Dashboard with progress + continue; widget test passes
Docs: CURRENT_STATE.md, DATA_FLOW.md, RFC → Shipped
```
