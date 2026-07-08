# Release Process

> Placeholder — to be expanded before first store release.

## Versioning

Semantic versioning: `MAJOR.MINOR.PATCH+BUILD`

## Pre-Release Checklist

- [ ] All sprint tasks for release marked done
- [ ] `CHANGELOG.md` updated
- [ ] `melos run analyze` clean
- [ ] `melos run test` green
- [ ] Manual QA on iOS + Android
- [ ] Version bumped in `packages/echo_app/pubspec.yaml`

## Release Notes

Store in `docs/releases/vX.Y.Z.md` with user-facing changes only.
