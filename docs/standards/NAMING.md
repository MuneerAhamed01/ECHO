# Naming Conventions

## Files

| Type | Convention | Example |
|------|------------|---------|
| Dart source | `snake_case.dart` | `game_controller.dart` |
| Test files | `*_test.dart` | `echo_scheduler_test.dart` |
| RFCs | `docs/features/<name>/RFC.md` | `board-grid/RFC.md` |
| ADRs | `docs/decisions/NNNN-kebab-case.md` | `0001-melos-monorepo.md` |

## Dart Types

| Type | Convention | Example |
|------|------------|---------|
| Classes | `PascalCase` | `GameSession` |
| Sealed classes | `PascalCase` | `PlayerAction` |
| Extensions | `PascalCase` | `EchoTheme` |
| Enums | `PascalCase` | `AppEnvironment` |
| Providers | `camelCase` + `Provider` | `appConfigProvider` |
| Ports | `PascalCase` + `Port` | `LoggerPort` |
| Adapters | `PascalCase` + `Adapter` | `HiveStorage` |

## Routes

- kebab-case paths: `/play/:levelId`
- Screen classes: `PascalCase` + `Screen`

## Variables

- `camelCase` for locals and parameters
- `_prefix` for private members
- No single-letter names except loop indices and coordinates (`r`, `c`)
