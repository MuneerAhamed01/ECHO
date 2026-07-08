# Folder Standards

Follow the canonical tree in [../architecture/FOLDER_STRUCTURE.md](../architecture/FOLDER_STRUCTURE.md).

## Creating Folders

1. Create folder with `README.md` (and `.gitkeep` if empty)
2. Update `FOLDER_STRUCTURE.md` and `docs/folders/`
3. Update `CURRENT_STATE.md`

## Layer Placement

| Code type | Location |
|-----------|----------|
| Game rules | `echo_engine/lib/src/` |
| UI screens | `echo_app/lib/features/<name>/presentation/` |
| Use cases | `application/` or feature `application/` |
| Platform SDKs | `infrastructure/` only |
| Shared widgets | `presentation/` |

## Feature Modules

Create subfolders only when needed:

```
features/<name>/
  presentation/     # always for screens
  application/      # when use cases exist
  domain/           # when view models exist
  infrastructure/   # when feature-specific adapters exist
```

See [../../packages/echo_app/lib/features/README.md](../../packages/echo_app/lib/features/README.md).
