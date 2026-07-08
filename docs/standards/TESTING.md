# Testing Standards

## Layout

| Package | Folder | Runner |
|---------|--------|--------|
| `echo_engine` | `test/unit/` | `dart test` / `melos run test:engine` |
| `echo_app` | `test/unit/`, `test/widget/` | `flutter test` / `melos run test:app` |

## Engine Tests

- Pure Dart — no Flutter binding
- Fast — run on every change
- Cover: happy path, edge cases, determinism
- Name: `group('ClassName', () { test('does X', () { ... }); });`

## Widget Tests

- Use `createTestOverrides()` — no Hive/Firebase init
- Smoke test new screens: title renders, no crash
- `pumpWidget` + `pumpAndSettle`

## What to Test

| Layer | Test |
|-------|------|
| Engine rules | Unit tests |
| Use cases | Unit tests |
| Controllers | Unit tests with mocked ports |
| Screens | Widget smoke tests |
| Pixels / golden | Future — not MVP |

## Commands

```bash
melos run test:engine    # fast
melos run test:app       # Flutter
melos run test           # all
```
