/// Pure Dart game engine for the Echo puzzle game.
///
/// This package has **zero Flutter dependencies**. All game rules,
/// state transitions, and the Echo mechanic live here.
library;

export 'src/actions/player_action.dart';
export 'src/core/coordinate.dart';
export 'src/echo/echo_config.dart';
export 'src/echo/echo_queue.dart';
export 'src/engine/game_session.dart';
export 'src/events/engine_event.dart';
export 'src/levels/level_definition.dart';
export 'src/state/game_state.dart';
