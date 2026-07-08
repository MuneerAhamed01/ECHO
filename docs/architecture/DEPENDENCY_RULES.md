# Dependency Rules

Canonical import and layer boundaries. For the repo tree, see [FOLDER_STRUCTURE.md](FOLDER_STRUCTURE.md).

## Package-Level Rules

| Package | May import | Must NOT import |
|---------|-----------|-----------------|
| `echo_engine` | Dart SDK packages | `flutter`, `echo_app`, any Flutter plugin |
| `echo_app` | `flutter`, `echo_engine` (barrel only), Riverpod, go_router | `echo_engine/lib/src/*` directly |

### Public API

```dart
// Correct
import 'package:echo_engine/echo_engine.dart';

// Wrong — bypasses barrel, breaks encapsulation
import 'package:echo_engine/src/engine/game_session.dart';
```

## Layer-Level Rules (echo_app)

```
Presentation  →  Application  →  echo_engine
     ↓              ↓
Infrastructure (ports only)
```

| Layer | Location | May import | Must NOT import |
|-------|----------|-----------|-----------------|
| Presentation | `features/*/presentation/`, `app/`, `navigation/`, `theme/` | Riverpod, engine barrel, theme, shared presentation | `firebase_*`, `hive_*`, game rules |
| Application | `application/`, `features/*/application/` | engine, infrastructure ports, di | Widgets, Flutter layout |
| Infrastructure | `infrastructure/`, `firebase/`, `bootstrap/` | Platform SDKs, ports | Game rules, widgets |
| Config | `config/` | freezed, json_annotation | Side effects |
| DI | `di/` | Riverpod, port interfaces | Concrete SDK calls |

## Forbidden Patterns

| Pattern | Why | Fix |
|---------|-----|-----|
| `import 'package:flutter/...'` in `echo_engine` | Breaks pure Dart boundary | Move to `echo_app` |
| Match detection in a Widget | Untestable, wrong layer | `echo_engine/src/rules/` |
| `FirebaseAnalytics.instance` in a screen | Couples UI to SDK | `ref.read(analyticsProvider)` |
| `Hive.openBox()` in a controller | Bypasses port | `ref.read(storageProvider)` |
| Mutable `GameState` | Breaks replay/determinism | `copyWith` immutable transitions |

## Engine Internal Rules

Modules under `echo_engine/lib/src/` may import each other but must not leak internals through the barrel until intentionally exported.

Export new public types only through `lib/echo_engine.dart`.

## Changing Boundaries

Any of the following requires an **ADR** in `docs/decisions/`:

- New top-level package in the monorepo
- New dependency with architectural impact
- Moving game logic out of `echo_engine`
- Allowing Flutter in the engine package

## Enforcement

- **Compiler:** `echo_engine` pubspec has no Flutter dependency
- **CI:** `melos run analyze` on every push
- **Cursor rules:** `.cursor/rules/00-project.mdc`, `10-engine.mdc`, `20-flutter.mdc`
- **Review:** [DEFINITION_OF_DONE.md](../workflow/DEFINITION_OF_DONE.md) layer check

## Related

- [OVERVIEW.md](OVERVIEW.md)
- [FOLDER_STRUCTURE.md](FOLDER_STRUCTURE.md)
- [DATA_FLOW.md](DATA_FLOW.md)
- [../decisions/0001-melos-monorepo.md](../decisions/0001-melos-monorepo.md)
