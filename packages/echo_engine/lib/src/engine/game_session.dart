import '../actions/player_action.dart';
import '../core/board.dart';
import '../echo/echo_queue.dart';
import '../events/engine_event.dart';
import '../levels/level_definition.dart';
import '../state/game_phase.dart';
import '../state/game_state.dart';

/// Authoritative game simulation. All mutations go through this class.
class GameSession {
  GameSession._(this._state);

  factory GameSession.start(LevelDefinition level) {
    return GameSession._(
      GameState(
        levelId: level.id,
        turn: 0,
        echoQueue: const EchoQueue(),
        echoConfig: level.echoConfig,
        board: Board.empty(rows: level.rows, cols: level.cols),
        score: 0,
        movesRemaining: level.moveLimit,
        phase: GamePhase.playing,
      ),
    );
  }

  GameState _state;
  final List<EngineEvent> _events = [];

  GameState get state => _state;

  List<EngineEvent> get events => List.unmodifiable(_events);

  /// Apply a player action, schedule its Echo, and advance the turn.
  void apply(PlayerAction action) {
    _events.add(ActionApplied(action: action, turn: _state.turn));

    final updatedQueue = _state.echoQueue.schedule(
      action: action,
      currentTurn: _state.turn,
      delayTurns: _state.echoConfig.delayTurns,
    );

    _state = _state.copyWith(
      turn: _state.turn + 1,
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
      _events.add(
        EchoTriggered(
          action: echo.action,
          turn: _state.turn,
          originalTurn: echo.scheduledAtTurn,
        ),
      );
      // Future: re-apply echo.action to board state here.
    }

    _state = _state.copyWith(echoQueue: remaining);
  }

  void clearEvents() => _events.clear();
}
