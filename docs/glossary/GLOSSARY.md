# Glossary

| Term | Definition |
|------|------------|
| **Echo** | Mechanic where a player action replays automatically after N turns |
| **EchoQueue** | Immutable list of scheduled echo replays in the engine |
| **EchoConfig** | Per-level configuration for echo delay (`delayTurns`) |
| **EngineEvent** | Domain event emitted by the engine (not a UI event) |
| **GameSession** | Authoritative engine object that owns game state |
| **GameViewState** | UI projection of engine state for Flutter rendering |
| **PlayerAction** | Sealed class representing player intent (Swap, Tap, etc.) |
| **LevelDefinition** | Static data describing a playable level |
| **Foundation Phase** | Current project phase — infrastructure, not gameplay |
