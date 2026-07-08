# echo_engine Folder

**Owner:** Game logic / simulation

## Responsibility

Pure Dart game engine. All rules, state, Echo mechanic.

## Structure

See `packages/echo_engine/README.md` and `docs/architecture/ENGINE.md`.

## NEVER Put Here

- Flutter imports
- UI widgets or layout
- Analytics calls
- Storage / database code
- Asset paths

## Import Rule

```
echo_engine → dart SDK only
echo_app    → may import echo_engine
```
