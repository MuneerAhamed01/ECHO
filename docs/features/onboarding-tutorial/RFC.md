# Onboarding & Tutorial

Status: Draft
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: app
Priority: P0
Phase: 5 (holdable)

## Problem

[BUSINESS_GOALS.md](../../vision/BUSINESS_GOALS.md) requires players to understand Echo within the first three levels without a tutorial wall. [CURRENT_STATE.md](../../state/CURRENT_STATE.md) lists tutorial as not built. New players currently get no in-context guidance.

## User Story

As a new player, I want gentle in-level hints about Echo so that I learn the mechanic by playing, not by reading a manual.

## Dependencies

- [game-board-ui](../game-board-ui/RFC.md)
- [echo-indicator-ui](../echo-indicator-ui/RFC.md)
- [levels-and-objectives](../levels-and-objectives/RFC.md) — levels 1–3 tutorial flags
- [MVP_SCOPE.md](../../vision/MVP_SCOPE.md) — in-level hints acceptable; no cutscenes

## Engine Impact

- [ ] No engine changes
- Optional: `LevelDefinition` field `tutorialSteps` (JSON) — prefer app-only overlay config for v1

## UI Impact

- [x] App changes required

### New types (`packages/echo_app/lib/`)

| Path | Type | Responsibility |
|------|------|----------------|
| `features/onboarding/domain/tutorial_step.dart` | `TutorialStep` | id, message, trigger, dismiss |
| `features/onboarding/domain/tutorial_catalog.dart` | `TutorialCatalog` | Steps for levels 1–3 |
| `features/onboarding/application/tutorial_controller.dart` | `TutorialController` | Step progression, persistence |
| `features/onboarding/presentation/widgets/tutorial_overlay.dart` | `TutorialOverlay` | Tooltip / coach mark over board |
| `features/onboarding/presentation/widgets/tutorial_banner.dart` | `TutorialBanner` | Non-blocking message bar |

### Tutorial triggers

| Step | Level | Trigger | Message (draft) |
|------|-------|---------|-----------------|
| `welcome` | 1 | First board paint | "Swap adjacent candies to match 3+" |
| `first_swap` | 1 | After first valid swap | "Nice! Matches clear and new pieces fall." |
| `echo_intro` | 1 | After 1st player move scheduled | "Your move will Echo back in {N} turns." |
| `echo_fire` | 1–2 | On first `EchoTriggered` | "That's your Echo — plan around it!" |
| `echo_skip` | 2 | On first `EchoSkipped` (if occurs) | "Echo skipped — the board changed." |
| `plan_ahead` | 3 | Turn 3 | "Think ahead: your Echo can help or block you." |

`{N}` = `level.echoConfig.delayTurns`.

### UX principles

- **Non-blocking:** player can dismiss any overlay and keep playing
- **No modal walls:** max one overlay at a time; banner for low-priority hints
- **Show once:** persist completed step ids in storage
- **Skip for veterans:** if `tutorial_completed` flag set, skip all

### Storage

| Key | Type | Default |
|-----|------|---------|
| `tutorial_completed_steps` | `List<String>` JSON | `[]` |
| `tutorial_all_complete` | bool | `false` |

### Integration

- `GameScreen` wraps board with `TutorialOverlay` when steps pending
- `TutorialController` listens to `GameController` events / turn count
- Level 1–3 only; level 4+ no tutorial

### Onboarding (first launch)

Separate from in-level tutorial:

| Screen | Content |
|--------|---------|
| Optional splash (1 screen) | Logo + tagline + "Tap to continue" |
| No account prompt | Auth is separate RFC |

First-launch flag: `has_seen_welcome` → skip splash on return visits.

## Data / Storage

- Hive settings box via `StoragePort`
- No server sync in this RFC

## Analytics Events

| Event | When |
|-------|------|
| `tutorial_step_shown` | Step displayed |
| `tutorial_step_dismissed` | User dismisses |
| `tutorial_complete` | All steps for levels 1–3 done |

## Acceptance Criteria

- [ ] Levels 1–3 show contextual Echo tutorial steps
- [ ] Steps dismissible; game remains playable underneath
- [ ] Completed steps do not repeat on replay
- [ ] First-launch welcome screen (skippable)
- [ ] `tutorial_all_complete` set when level 3 steps done
- [ ] Unit test: step trigger logic from mock events
- [ ] Widget test: overlay renders with message
- [ ] Manual QA: new install → level 1 hints appear in order
- [ ] `melos run test` passes

## Out of Scope

- Video cutscenes
- Interactive forced gestures (must swipe here)
- Localized strings (English only)
- Tutorial for level select / settings
- Remote Config-driven tutorial copy

## Test Plan

- **Engine tests:** None
- **App tests:**
  - `test/unit/tutorial_controller_test.dart`
  - `test/widget/tutorial_overlay_test.dart`
- **Manual QA:** Fresh install → play level 1 → see echo intro before echo fires

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- `docs/vision/MVP_SCOPE.md` — check off tutorial acceptance
- RFC → Shipped when complete

## Feature Prompt (for implementation)

```
Scope: packages/echo_app/lib/features/onboarding/, GameScreen integration
Layer: app
Reference: docs/features/onboarding-tutorial/RFC.md
Do NOT: Engine changes; blocking modals; cutscenes; auth prompts
Acceptance: Levels 1–3 tutorial steps; dismissible; persistence; tests pass
Docs: CURRENT_STATE.md, MVP_SCOPE.md, RFC → Shipped
```
