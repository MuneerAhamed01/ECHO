# Technology Stack

Single reference for all technologies in use. Version source of truth: `pubspec.yaml` files and [`.fvmrc`](../../.fvmrc).

## Core

| Technology | Version | Purpose | Package |
|------------|---------|---------|---------|
| Dart | ^3.12.0 | Language | workspace |
| Flutter | 3.44.3 (FVM) | UI framework | `echo_app` |
| Melos | ^6.3.0 | Monorepo management | workspace root |

## echo_engine

| Technology | Purpose |
|------------|---------|
| Pure Dart SDK | Game engine — no Flutter |
| `test` package | Unit tests |

## echo_app — Runtime

| Technology | Version | Purpose |
|------------|---------|---------|
| flutter_riverpod | ^2.6.1 | State management + DI |
| go_router | ^14.8.1 | Declarative navigation |
| freezed_annotation | ^3.1.0 | Immutable models |
| json_annotation | ^4.12.0 | JSON serialization |
| hive / hive_flutter | ^2.2.3 / ^1.1.0 | Local key-value storage |
| logger | ^2.6.1 | Structured logging |
| firebase_core | ^3.15.2 | Firebase bootstrap |
| firebase_analytics | ^11.6.0 | Event telemetry |
| firebase_crashlytics | ^4.3.10 | Crash reporting |
| firebase_remote_config | ^5.5.0 | Feature flags |

Firebase is **disabled by default** in dev. See [GETTING_STARTED.md](../GETTING_STARTED.md).

## echo_app — Dev

| Technology | Version | Purpose |
|------------|---------|---------|
| build_runner | ^2.5.4 | Code generation |
| freezed | ^3.1.0 | Immutable model codegen |
| json_serializable | ^6.9.5 | JSON codegen |
| flutter_lints | ^6.0.0 | Lint rules |

## Tooling & CI

| Technology | Purpose |
|------------|---------|
| GitHub Actions | CI — analyze + test on push/PR |
| FVM | Pinned Flutter SDK version |
| `tools/scripts/check_docs.sh` | Validates CURRENT_STATE updates |

## Architecture Decisions

| Topic | ADR |
|-------|-----|
| Monorepo + Riverpod + go_router | [0001-melos-monorepo.md](../decisions/0001-melos-monorepo.md) |
| Firebase ports, Hive, Freezed, logger | [0002-flutter-infrastructure.md](../decisions/0002-flutter-infrastructure.md) |

## Adding a New Dependency

1. Evaluate if a port/adapter is needed (infrastructure) or direct use is acceptable
2. Write an ADR if the dependency affects architecture or layer boundaries
3. Add to `pubspec.yaml` in the correct package only
4. Update [CURRENT_STATE.md](../state/CURRENT_STATE.md) dependencies table
5. Run `melos bootstrap`

## Not Yet Adopted

| Technology | Status | Notes |
|------------|--------|-------|
| riverpod_generator | Planned | Codegen for providers |
| integration_test | Planned | E2E tests before store release |
| l10n / arb | Planned | English only for MVP |

## Related

- [DEPENDENCY_RULES.md](DEPENDENCY_RULES.md)
- [../state/CURRENT_STATE.md](../state/CURRENT_STATE.md)
- [../GETTING_STARTED.md](../GETTING_STARTED.md)
