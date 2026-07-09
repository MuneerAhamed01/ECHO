import '../actions/player_action.dart';

/// Domain events emitted by the engine after state transitions.
///
/// The Flutter app listens to these to drive animations and analytics.
sealed class EngineEvent {
  const EngineEvent();
}

final class TurnAdvanced extends EngineEvent {
  const TurnAdvanced({required this.turn});

  final int turn;
}

final class ActionApplied extends EngineEvent {
  const ActionApplied({required this.action, required this.turn});

  final PlayerAction action;
  final int turn;
}

final class EchoTriggered extends EngineEvent {
  const EchoTriggered({
    required this.action,
    required this.turn,
    required this.originalTurn,
  });

  final PlayerAction action;
  final int turn;
  final int originalTurn;
}

final class EchoSkipped extends EngineEvent {
  const EchoSkipped({
    required this.action,
    required this.turn,
    required this.originalTurn,
    required this.reason,
  });

  final PlayerAction action;
  final int turn;
  final int originalTurn;
  final EchoSkipReason reason;
}

/// Why an echo replay could not be applied to the current board.
enum EchoSkipReason {
  outOfBounds,
  notAdjacent,
  noMatchCreated,
  invalidAction,
}
