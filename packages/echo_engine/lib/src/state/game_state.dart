import '../core/board.dart';
import '../core/piece_color.dart';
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
    this.comboMultiplierStep = 0,
    this.highestComboThisMove = 0,
    this.echoesTriggered = 0,
    this.collectedByColor = const {},
    this.obstaclesCleared = const {},
  });

  final String levelId;
  final int turn;
  final EchoQueue echoQueue;
  final EchoConfig echoConfig;
  final Board board;
  final int score;
  final int movesRemaining;
  final GamePhase phase;
  final int comboMultiplierStep;
  final int highestComboThisMove;
  final int echoesTriggered;
  final Map<PieceColor, int> collectedByColor;
  final Map<String, int> obstaclesCleared;

  GameState copyWith({
    String? levelId,
    int? turn,
    EchoQueue? echoQueue,
    EchoConfig? echoConfig,
    Board? board,
    int? score,
    int? movesRemaining,
    GamePhase? phase,
    int? comboMultiplierStep,
    int? highestComboThisMove,
    int? echoesTriggered,
    Map<PieceColor, int>? collectedByColor,
    Map<String, int>? obstaclesCleared,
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
      comboMultiplierStep: comboMultiplierStep ?? this.comboMultiplierStep,
      highestComboThisMove: highestComboThisMove ?? this.highestComboThisMove,
      echoesTriggered: echoesTriggered ?? this.echoesTriggered,
      collectedByColor: collectedByColor ?? this.collectedByColor,
      obstaclesCleared: obstaclesCleared ?? this.obstaclesCleared,
    );
  }
}
