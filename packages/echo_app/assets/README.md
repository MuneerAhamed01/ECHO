# Assets

Flutter asset root for `echo_app`.

## Folders

| Folder | Purpose |
|--------|---------|
| `fonts/` | Custom `.ttf` / `.otf` font files |
| `audio/` | SFX and music (`.mp3`, `.wav`) |
| `images/` | UI images, backgrounds, sprites |
| `animations/` | Lottie (`.json`) or Rive (`.riv`) files |
| `levels/` | Level JSON definitions |
| `icons/` | Custom icon assets |

## Conventions

- **Naming:** `snake_case` — e.g. `match_clear.mp3`, `level_01.json`
- **Levels:** `level_<id>.json` loaded by engine deserializer (future)
- **Audio:** keep SFX short; music loops separate

See [docs/design/ASSETS.md](../../../docs/design/ASSETS.md).

## pubspec.yaml

Asset directories are registered in `pubspec.yaml`. Fonts require explicit `fonts:` entries when added.
