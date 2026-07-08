# Release Process

## Release Types

| Type | Audience | Version bump | Distribution |
|------|----------|--------------|--------------|
| Internal QA | Developer | `+build` only | Local / simulator |
| Alpha | Trusted testers | `0.x.y+build` | TestFlight / Play internal |
| Store release | Public | `1.0.0+build` (first) | App Store / Google Play |

## Pre-Release Checklist

- [ ] All sprint tasks for this release marked done in [CURRENT_SPRINT.md](../sprints/CURRENT_SPRINT.md)
- [ ] [MVP_SCOPE.md](../vision/MVP_SCOPE.md) acceptance criteria met (for MVP release)
- [ ] `melos run analyze` clean
- [ ] `melos run test` green
- [ ] Manual QA on iOS + Android (device or simulator)
- [ ] Version bumped in `packages/echo_app/pubspec.yaml` per [VERSIONING.md](VERSIONING.md)
- [ ] [CHANGELOG.md](../changelog/CHANGELOG.md) updated
- [ ] Release notes written in `docs/releases/vX.Y.Z.md`
- [ ] [CURRENT_STATE.md](../state/CURRENT_STATE.md) updated

## Solo-Dev Release Steps

1. **Finalize** — merge all feature branches to `main`; confirm CI green
2. **Version** — bump `pubspec.yaml` version and build number
3. **Document** — update CHANGELOG, write `docs/releases/vX.Y.Z.md`, update CURRENT_STATE
4. **Tag** — `git tag vX.Y.Z && git push origin vX.Y.Z`
5. **Build** — `cd packages/echo_app && flutter build ipa` / `flutter build appbundle`
6. **Upload** — App Store Connect / Google Play Console
7. **Verify** — install from TestFlight / internal track; smoke test

## Release Notes

Store user-facing notes in `docs/releases/vX.Y.Z.md`. Include only what players care about — no internal refactors.

Link to the matching [CHANGELOG.md](../changelog/CHANGELOG.md) entry.

## Hotfix Process

1. Branch `fix/<issue>` from the release tag
2. Fix, test, bump patch version
3. Fast-track QA on affected flows only
4. Tag, build, upload

## Firebase / Environment

Production releases should use:

```bash
flutter build ipa --dart-define=APP_ENV=prod --dart-define=ENABLE_FIREBASE=true
```

Requires `flutterfire configure` completed. See [GETTING_STARTED.md](../GETTING_STARTED.md).

## Related

- [VERSIONING.md](VERSIONING.md) — semver rules
- [DEFINITION_OF_DONE.md](DEFINITION_OF_DONE.md)
- [../releases/README.md](../releases/README.md)
