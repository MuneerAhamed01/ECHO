import '../core/board.dart';
import '../echo/echo_config.dart';
import '../echo/echo_queue.dart';
import 'game_phase.dart';

/// Immutable snapshot of the full game simulation state.
class GameState {
  const GameState({
    required this.levelId,
    required this.turn,
    required this.echoQueue,
    required this.echoConfig,
    required this.board,
    required this.score,
    required this.movesRemaining,
    required this.phase,
  });

  final String levelId;
  final int turn;
  final EchoQueue echoQueue;
  final EchoConfig echoConfig;
  final Board board;
  final int score;
  final int movesRemaining;
  final GamePhase phase;

  GameState copyWith({
    String? levelId,
    int? turn,
    EchoQueue? echoQueue,
    EchoConfig? echoConfig,
    Board? board,
    int? score,
    int? movesRemaining,
    GamePhase? phase,
  }) {
    return GameState(
      levelId: levelId ?? this.levelId,
      turn: turn ?? this.turn,
      echoQueue: echoQueue ?? this.echoQueue,
      echoConfig: echoConfig ?? this.echoConfig,
      board: board ?? this.board,
      score: score ?? this.score,
      movesRemaining: movesRemaining ?? this.movesRemaining,
      phase: phase ?? this.phase,
    );
  }
}
