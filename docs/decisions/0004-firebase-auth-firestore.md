# ADR-0004: Firebase Auth and Firestore Foundation

Date: 2026-07-09
Status: Draft

## Context

Phase 4 requires production Firebase (`flutterfire configure`). Phase 5 needs accounts and cloud-backed data (progress sync, future leaderboards). ADR-0002 established port/adapter infrastructure for Analytics, Crashlytics, and Remote Config, but **no Auth or Firestore ports** exist yet.

Requirements:

- Offline-first MVP must keep working without sign-in
- Guest play with optional account linking later
- Firestore schema prepared before cloud save RFC
- No Flutter imports in `echo_engine`

## Decision

### 1. Auth strategy

| Mode | Behavior |
|------|----------|
| **Anonymous (default)** | Auto sign-in on first launch when Firebase enabled; `uid` stored locally |
| **Optional upgrade** | Link to Apple / Google / email in Settings (Phase 5) |
| **Offline** | When `useFirebase == false`, `AuthPort` returns a local-only guest id |

New port: `AuthPort` in `infrastructure/auth/`.

### 2. Firestore strategy

| Collection | Purpose | Written when |
|------------|---------|--------------|
| `users/{uid}` | Profile metadata, `createdAt`, `lastSeenAt` | First auth |
| `users/{uid}/progress/main` | Cloud copy of `GameProgress` | After sync RFC (not this ADR) |

**Preparation only:** create `FirestorePort`, schema doc, security rules template, and `NoOpFirestore` for dev/CI. No automatic sync in the first implementation slice.

### 3. Progress source of truth

| Environment | Source of truth |
|-------------|-----------------|
| Offline / no auth | Local Hive (`StoragePort`) |
| Signed in (future sync) | Hive primary; Firestore backup on conflict resolution (last-write-wins with version field) |

Documented here; full sync logic is a separate feature RFC after Firestore prep ships.

### 4. Dependencies

Add to `echo_app` only (requires ADR acceptance before `pubspec` change):

- `firebase_auth`
- `cloud_firestore`

### 5. Security rules (template)

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
      match /progress/{docId} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
    }
  }
}
```

Deploy rules in Firebase console when project is configured.

## Consequences

### Positive

- Consistent with existing port/adapter pattern
- Guest play unchanged for offline users
- Schema ready for cloud save without engine changes

### Negative

- Additional Firebase SDK weight
- `flutterfire configure` required per environment
- Widget tests must use `NoOpAuth` / `NoOpFirestore` overrides

## Alternatives Considered

1. **Skip anonymous auth; require sign-in** — rejected: hurts offline-first MVP and store conversion
2. **Realtime Database instead of Firestore** — rejected: structured documents fit progress schema better
3. **Auth in engine** — rejected: violates pure Dart boundary

## Related

- [ADR-0002](0002-flutter-infrastructure.md)
- [firestore-preparation RFC](../features/firestore-preparation/RFC.md)
- [authentication RFC](../features/authentication/RFC.md)
- [FIRESTORE_SCHEMA.md](../features/firestore-preparation/FIRESTORE_SCHEMA.md)
