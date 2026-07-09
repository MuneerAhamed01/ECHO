import '../actions/player_action.dart';
import '../core/board.dart';
import '../core/piece_color.dart';
import '../echo/echo_queue.dart';
import '../events/engine_event.dart';
import '../levels/level_definition.dart';
import '../levels/objective_evaluator.dart';
import '../rng/board_generator.dart';
import '../rng/seeded_random.dart';
import '../rules/action_applier.dart';
import '../state/game_phase.dart';
import '../state/game_state.dart';

/// Authoritative game simulation. All mutations go through this class.
class GameSession {
  GameSession._(
    this._state,
    this._level,
    this._actionApplier,
  );

  factory GameSession.start(LevelDefinition level) {
    final random = SeededRandom(level.seed);
    final generator = BoardGenerator(random);
    final board = level.initialBoard ??
        generator.generateInitial(
          rows: level.rows,
          cols: level.cols,
          colors: pieceColorsForCount(level.pieceColorCount),
        );

    return GameSession._(
      GameState(
        levelId: level.id,
        turn: 0,
        echoQueue: const EchoQueue(),
        echoConfig: level.echoConfig,
        board: board,
        score: 0,
        movesRemaining: level.moveLimit,
        phase: GamePhase.playing,
      ),
      level,
      ActionApplier(level: level, random: random),
    );
  }

  final LevelDefinition _level;
  final ActionApplier _actionApplier;

  GameState _state;
  final List<EngineEvent> _events = [];

  GameState get state => _state;

  LevelDefinition get level => _level;

  List<EngineEvent> get events => List.unmodifiable(_events);

  /// Apply a player action, schedule its Echo, and advance the turn.
  void apply(PlayerAction action) {
    if (_state.phase != GamePhase.playing) {
      return;
    }

    final turn = _state.turn;
    final result = _actionApplier.apply(
      state: _state,
      action: action,
      consumeMove: true,
    );

    if (!result.applied) {
      return;
    }

    _state = result.state!.copyWith(
      phase: ObjectiveEvaluator.evaluateAfterPlayerMove(
        score: result.state!.score,
        movesRemaining: result.state!.movesRemaining,
        level: _level,
      ),
    );

    _events.add(ActionApplied(action: action, turn: turn));

    final updatedQueue = _state.echoQueue.schedule(
      action: action,
      currentTurn: turn,
      delayTurns: _state.echoConfig.delayTurns,
    );

    _state = _state.copyWith(
      turn: turn + 1,
      echoQueue: updatedQueue,
    );

    _events.add(TurnAdvanced(turn: _state.turn));
    _processEchoesForCurrentTurn();
  }

  void _processEchoesForCurrentTurn() {
    final (triggered, remaining) =
        _state.echoQueue.drainForTurn(_state.turn);

    if (triggered.isEmpty) {
      return;
    }

    for (final echo in triggered) {
      final result = _actionApplier.apply(
        state: _state,
        action: echo.action,
        consumeMove: false,
      );

      if (result.applied) {
        _state = result.state!;
        _events.add(
          EchoTriggered(
            action: echo.action,
            turn: _state.turn,
            originalTurn: echo.scheduledAtTurn,
          ),
        );
      } else {
        _events.add(
          EchoSkipped(
            action: echo.action,
            turn: _state.turn,
            originalTurn: echo.scheduledAtTurn,
            reason: result.reason!,
          ),
        );
      }
    }

    _state = _state.copyWith(echoQueue: remaining);
  }

  void clearEvents() => _events.clear();
}
