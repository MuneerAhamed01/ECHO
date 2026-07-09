# Settings Sound Toggle

Status: Shipped
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: app
Priority: P1

## Problem

[MVP_SCOPE.md](../../vision/MVP_SCOPE.md) requires a settings screen with sound toggle minimum. Current settings screen is a placeholder with only a back button.

## User Story

As a player, I want to turn sound on or off so that I can play in quiet environments.

## Dependencies

- Existing `StoragePort` / `HiveStorage` infrastructure
- No blocker dependencies

## Engine Impact

- [ ] No engine changes

## UI Impact

- [x] App changes required

### New types (`packages/echo_app/lib/`)

| Path | Type | Responsibility |
|------|------|----------------|
| `infrastructure/audio/audio_port.dart` | `AudioPort` | `playSfx`, `playMusic`, `setEnabled` |
| `infrastructure/audio/no_op_audio.dart` | `NoOpAudio` | MVP stub when no assets |
| `features/settings/application/settings_controller.dart` | `SettingsController` | Load/save sound preference |
| `features/settings/presentation/widgets/sound_toggle.dart` | `SoundToggle` | Switch bound to controller |

### Storage

| Key | Type | Default |
|-----|------|---------|
| `sound_enabled` | bool | `true` |

Uses existing `StoragePort.readBool` / `writeBool`.

### `SettingsScreen` updates

- Add `SoundToggle` list tile: "Sound Effects" with `Switch`
- Persist on change via `SettingsController`
- `AudioPort.setEnabled(false)` mutes all playback

### Bootstrap

- Register `AudioPort` in `providers.dart` (default `NoOpAudio` for MVP)
- `SettingsController` reads preference on app start

## Data / Storage

- Key: `sound_enabled` in Hive settings box

## Analytics Events

| Event | When |
|-------|------|
| — | None |

## Acceptance Criteria

- [x] Settings screen shows sound on/off toggle
- [x] Preference persists across app restart
- [x] `AudioPort` respects enabled flag (stub OK without real audio files)
- [x] Default: sound enabled
- [x] Unit test: settings controller load/save
- [x] Widget test: toggle renders and updates state
- [x] `melos run test` passes

## Out of Scope

- Separate music vs SFX toggles
- Volume slider
- Real audio asset integration (Phase 4)
- Haptic settings

## Test Plan

- **Engine tests:** None
- **App tests:**
  - `packages/echo_app/test/unit/settings_controller_test.dart`
  - `packages/echo_app/test/widget/settings_screen_test.dart`
- **Manual QA:** Toggle off → restart → still off

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- RFC → Shipped when complete

## Feature Prompt (for implementation)

```
Scope: packages/echo_app/lib/features/settings/, packages/echo_app/lib/infrastructure/audio/
Layer: app
Reference: docs/features/settings-sound/RFC.md
Do NOT: Engine changes; new dependencies without ADR
Acceptance: Sound toggle persists; settings widget test passes
Docs: CURRENT_STATE.md, RFC → Shipped
```
