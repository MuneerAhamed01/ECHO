# Authentication

Status: Draft
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: app
Priority: P0
Phase: 5 (foundation)

## Problem

MVP is offline-only with anonymous local progress. Growth features (cloud save, cross-device play, future leaderboards) require a stable user identity. Players should not be forced to create an account before playing.

## User Story

As a player, I want to play immediately as a guest and optionally sign in later so that my progress can be backed up without a sign-up wall.

## Dependencies

- [firestore-preparation](../firestore-preparation/RFC.md)
- [ADR-0004](../../decisions/0004-firebase-auth-firestore.md)
- [progress-persistence](../progress-persistence/RFC.md) — local progress model
- Blocks: cloud save, dashboard account section

## Engine Impact

- [ ] No engine changes

## UI Impact

- [x] App changes required

### New types (`packages/echo_app/lib/`)

| Path | Type | Responsibility |
|------|------|----------------|
| `infrastructure/auth/auth_port.dart` | `AuthPort` | `currentUser`, `signInAnonymously`, `signOut`, `authStateChanges` |
| `infrastructure/auth/noop_auth.dart` | `NoOpAuth` | Local guest id when Firebase off |
| `infrastructure/auth/firebase_auth_adapter.dart` | `FirebaseAuthAdapter` | Firebase Auth wrapper |
| `features/auth/application/auth_controller.dart` | `AuthController` | Riverpod notifier for auth state |
| `features/auth/presentation/widgets/account_section.dart` | `AccountSection` | Settings: sign-in status, sign out |

### Auth flows

| Flow | Trigger | Result |
|------|---------|--------|
| **Cold start (Firebase on)** | App bootstrap | `signInAnonymously()` if no session |
| **Cold start (Firebase off)** | App bootstrap | `NoOpAuth` returns `local-guest` id |
| **Sign out** | Settings (future) | Clear session; new anonymous session |
| **Provider link** | Settings (Phase 5b) | Apple / Google — out of scope here |

On first anonymous sign-in, call `FirestorePort.ensureUserDocument(uid)`.

### Settings integration

Add `AccountSection` to `SettingsScreen`:

- Shows "Playing as Guest" or display name
- Sign out button (creates fresh anonymous session)
- Placeholder for "Link Account" (disabled until provider link ships)

### Bootstrap

- `AuthPort` registered in `providers.dart`
- `AuthController` listens to `authStateChanges` on app start
- No auth gate on home route — always playable

## Data / Storage

| Key | Storage | Purpose |
|-----|---------|---------|
| `auth_uid` | Hive settings | Cache last uid for offline display |
| Firebase Auth token | SDK managed | Session |

Local `game_progress` unchanged; not merged on auth in this RFC.

## Analytics Events

| Event | When |
|-------|------|
| `auth_anonymous_sign_in` | First anonymous session |
| `auth_sign_out` | User signs out |

## Acceptance Criteria

- [ ] `AuthPort` with `NoOpAuth` and `FirebaseAuthAdapter`
- [ ] `firebase_auth` dependency (after ADR-0004 accepted)
- [ ] Anonymous auto sign-in when Firebase enabled
- [ ] `ensureUserDocument` called on new uid
- [ ] Settings shows guest/account status
- [ ] App playable without sign-in prompt blocking home
- [ ] Unit tests for `AuthController` and `NoOpAuth`
- [ ] Widget test: account section renders guest state
- [ ] `melos run test` passes

## Out of Scope

- Apple / Google / email provider sign-in
- Account deletion (GDPR) — document as follow-up
- Progress merge on sign-in
- Auth-required routes
- Social profile avatars

## Test Plan

- **Engine tests:** None
- **App tests:**
  - `test/unit/auth_controller_test.dart`
  - `test/unit/noop_auth_test.dart`
  - `test/widget/account_section_test.dart`
- **Manual QA:** Fresh install with Firebase → guest session in console; settings shows guest

## Doc Updates Required

- `docs/state/CURRENT_STATE.md`
- `docs/decisions/0004-firebase-auth-firestore.md` → Accepted
- RFC → Shipped when complete

## Feature Prompt (for implementation)

```
Scope: packages/echo_app/lib/infrastructure/auth/, packages/echo_app/lib/features/auth/, settings screen
Layer: app
Reference: docs/features/authentication/RFC.md, docs/decisions/0004-firebase-auth-firestore.md
Do NOT: Engine changes; provider sign-in; progress sync; auth gate on home
Acceptance: Anonymous auth + settings account section; tests pass
Docs: CURRENT_STATE.md, RFC → Shipped
```
