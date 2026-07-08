# Future Capabilities — Scalability Hooks

Designed in from foundation. Not built in MVP.

| Capability | Foundation Hook |
|------------|-----------------|
| Achievements | `EngineEvent` bus → evaluator in application layer |
| Cloud Save | `GameState` serialization + versioned schema |
| Daily Challenges | `LevelDefinition` + date-seeded RNG |
| Leaderboards | Score value object in engine; `LeaderboardPort` in app |
| Events / LiveOps | `RemoteConfigPort` + feature flags |
| Themes | Token-based `ThemeExtension` — no hardcoded colors |
| Powerups | `PlayerAction.UsePowerup` sealed class |
| Localization | `l10n/` arb files; engine uses objective IDs |
| Desktop / Web | Engine is pure Dart; responsive presentation layer |
| Community Levels | `LevelDefinition` JSON schema + validator in engine |

## Principle

Engine = mechanics + serializable state.
App = product, platform, network.
