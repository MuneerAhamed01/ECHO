# Firestore Preparation

Status: Draft
Owner: Muneer Ahamed
Created: 2026-07-09
Layer: app
Priority: P0
Phase: 5 (holdable)

## Problem

Firebase is wired for Analytics, Crashlytics, and Remote Config (ADR-0002), but `flutterfire configure` has not been run and there is no Firestore port or schema. Cloud save, auth-linked profiles, and future leaderboards need a prepared data layer before feature work begins.

## User Story

As a developer, I want Firestore infrastructure and schema defined behind a testable port so that cloud features can ship without rewriting storage abstractions.

## Dependencies

- [ADR-0002](../../decisions/0002-flutter-infrastructure.md) — port/adapter pattern
- [ADR-0004](../../decisions/0004-firebase-auth-firestore.md) — auth + Firestore decision (Draft)
- Blocks: [authentication](../authentication/RFC.md), future cloud save

## Engine Impact

- [ ] No engine changes

## UI Impact

- [ ] No user-visible UI in this slice
- Bootstrap and DI changes only

### New types (`packages/echo_app/lib/`)

| Path | Type | Responsibility |
|------|------|----------------|
| `infrastructure/firestore/firestore_port.dart` | `FirestorePort` | `ensureUserDocument`, `readProgress`, `writeProgress` (stubs OK) |
| `infrastructure/firestore/noop_firestore.dart` | `NoOpFirestore` | Dev/test default |
| `infrastructure/firestore/firebase_firestore_adapter.dart` | `FirebaseFirestoreAdapter` | Production adapter |
| `firebase/firestore.rules` | rules file | Template from ADR-0004 (reference copy in repo) |

### `FirestorePort` API (minimum)

```dart
abstract interface class FirestorePort {
  Future<void> ensureUserDocument({required String uid, String? displayName});
  Future<Map<String, dynamic>?> readDocument(String path);
  Future<void> writeDocument(String path, Map<String, dynamic> data);
}
```

Paths use constants: `users/{uid}`, `users/{uid}/progress/main`.

### Bootstrap

- Register `FirestorePort` in `providers.dart` — `NoOpFirestore` when Firebase disabled
- `FirebaseFirestoreAdapter` when `config.useFirebase == true`
- Run `flutterfire configure` for staging/prod (document in README, not committed secrets)

### Schema

See [FIRESTORE_SCHEMA.md](FIRESTORE_SCHEMA.md).

## Data / Storage

- Firestore collections as documented
- Local Hive remains source of truth until cloud sync RFC
- `clientRevision` field reserved for future conflict resolution

## Analytics Events

| Event | When |
|-------|------|
| — | None in prep slice |

## Acceptance Criteria

- [ ] `FirestorePort` interface with `NoOpFirestore` and `FirebaseFirestoreAdapter`
- [ ] `cloud_firestore` dependency added (after ADR-0004 accepted)
- [ ] `ensureUserDocument` creates `users/{uid}` per schema
- [ ] Firestore rules template committed under `firebase/`
- [ ] Widget/unit tests use `NoOpFirestore` — no network in CI
- [ ] `melos run analyze` and `melos run test` pass
- [ ] `flutterfire configure` steps documented in `packages/echo_app/README.md`

## Out of Scope

- Automatic progress sync (separate cloud-save RFC)
- Leaderboard writes
- Firestore offline persistence tuning
- Backend Cloud Functions
- Multi-device conflict resolution logic

## Test Plan

- **Engine tests:** None
- **App tests:**
  - `test/unit/noop_firestore_test.dart` — stub returns expected defaults
  - `test/unit/firestore_path_constants_test.dart` — path builders
- **Manual QA:** Enable Firebase in staging → verify user doc created in console

## Doc Updates Required

- `docs/decisions/0004-firebase-auth-firestore.md` → Accepted when implemented
- `docs/state/CURRENT_STATE.md`
- `packages/echo_app/README.md` — flutterfire steps
- RFC → Shipped when complete

## Feature Prompt (for implementation)

```
Scope: packages/echo_app/lib/infrastructure/firestore/, packages/echo_app/lib/firebase/, docs/features/firestore-preparation/
Layer: app
Reference: docs/features/firestore-preparation/RFC.md, docs/decisions/0004-firebase-auth-firestore.md
Do NOT: Engine changes; cloud sync logic; write from widgets
Acceptance: FirestorePort + NoOpFirestore + adapter; tests pass without network
Docs: CURRENT_STATE.md, ADR-0004 → Accepted, RFC → Shipped
```
