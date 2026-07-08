import '../echo/echo_config.dart';
import '../echo/echo_queue.dart';

/// Immutable snapshot of the full game simulation state.
class GameState {
  const GameState({
    required this.levelId,
    required this.turn,
    required this.echoQueue,
    required this.echoConfig,
  });

  final String levelId;
  final int turn;
  final EchoQueue echoQueue;
  final EchoConfig echoConfig;

  GameState copyWith({
    String? levelId,
    int? turn,
    EchoQueue? echoQueue,
    EchoConfig? echoConfig,
  }) {
    return GameState(
      levelId: levelId ?? this.levelId,
      turn: turn ?? this.turn,
      echoQueue: echoQueue ?? this.echoQueue,
      echoConfig: echoConfig ?? this.echoConfig,
    );
  }
}
