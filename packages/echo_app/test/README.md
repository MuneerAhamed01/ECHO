# test/

Flutter app tests.

## Layout

| Folder | Purpose |
|--------|---------|
| `unit/` | Pure Dart tests (config, use cases, serializers) |
| `widget/` | Widget and screen smoke tests |
| `test_support.dart` | Shared Riverpod overrides for tests |

## Commands

```bash
# From repo root
melos run test:app

# From this package
flutter test
```

Widget tests use `createTestOverrides()` to avoid Hive/Firebase initialization.
