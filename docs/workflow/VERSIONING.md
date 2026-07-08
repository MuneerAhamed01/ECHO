# Versioning Strategy

## Format

```
MAJOR.MINOR.PATCH+BUILD
```

Defined in `packages/echo_app/pubspec.yaml`:

```yaml
version: 0.1.0+1
#        │ │ │  └── build number (monotonic integer)
#        │ │ └──── patch
#        │ └────── minor
#        └──────── major
```

## Pre-1.0 Rules (Current)

While in Foundation / MVP phases (`0.x.y`):

| Bump | When |
|------|------|
| **Patch** (`0.1.0` → `0.1.1`) | Bug fixes, doc-only releases, internal QA builds |
| **Minor** (`0.1.0` → `0.2.0`) | New features, MVP milestones, breaking engine API changes |
| **Major** (`0.x` → `1.0.0`) | First public store release |

Increment **build number** (`+N`) on every store upload, even if version string is unchanged.

## Post-1.0 Rules

| Bump | When |
|------|------|
| **Major** | Breaking changes, major redesign |
| **Minor** | New features, backward compatible |
| **Patch** | Bug fixes only |

## Engine vs App Version

| Package | Versioning |
|---------|------------|
| `echo_app` | User-facing; drives store version |
| `echo_engine` | Internal (`0.1.0`); not published independently |

Engine breaking changes are absorbed by the app version bump. Document engine API changes in CHANGELOG when they affect behavior.

## Branch Tags

```bash
git tag v0.1.0
git push origin v0.1.0
```

Tag format matches the app version string (without build number).

## Related

- [RELEASE.md](RELEASE.md) — release process
- [../releases/README.md](../releases/README.md) — release notes convention
- [../changelog/CHANGELOG.md](../changelog/CHANGELOG.md)
