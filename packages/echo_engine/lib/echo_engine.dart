/// Pure Dart game engine for the Echo puzzle game.
///
/// This package has **zero Flutter dependencies**. All game rules,
/// state transitions, and the Echo mechanic live here.
library;

export 'src/actions/player_action.dart';
export 'src/challenge/daily_challenge_seed.dart';
export 'src/core/board.dart';
export 'src/core/cell.dart';
export 'src/core/coordinate.dart';
export 'src/core/obstacle.dart';
export 'src/core/piece.dart';
export 'src/core/piece_color.dart';
export 'src/echo/echo_config.dart';
export 'src/echo/echo_queue.dart';
export 'src/engine/game_session.dart';
export 'src/events/engine_event.dart';
export 'src/levels/level_definition.dart';
export 'src/levels/level_objective.dart';
export 'src/levels/level_validator.dart';
export 'src/levels/objective_evaluator.dart';
export 'src/levels/world_definition.dart';
export 'src/modes/endless_mode.dart';
export 'src/rng/board_generator.dart';
export 'src/rng/random_source.dart';
export 'src/rng/seeded_random.dart';
export 'src/rules/action_applier.dart';
export 'src/rules/gravity.dart';
export 'src/rules/match_detector.dart';
export 'src/rules/rules_pipeline.dart';
export 'src/rules/scoring.dart';
export 'src/rules/special_creator.dart';
export 'src/rules/swap_validator.dart';
export 'src/serialization/level_json.dart';
export 'src/serialization/replay_log.dart';
export 'src/state/game_phase.dart';
export 'src/state/game_state.dart';
