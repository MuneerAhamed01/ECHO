import '../actions/player_action.dart';

/// A player action scheduled for future Echo replay.
class ScheduledEcho {
  const ScheduledEcho({
    required this.action,
    required this.scheduledAtTurn,
    required this.triggerAtTurn,
  });

  final PlayerAction action;
  final int scheduledAtTurn;
  final int triggerAtTurn;
}

/// Immutable queue of pending Echo replays.
class EchoQueue {
  const EchoQueue({this.pending = const []});

  final List<ScheduledEcho> pending;

  EchoQueue schedule({
    required PlayerAction action,
    required int currentTurn,
    required int delayTurns,
  }) {
    final echo = ScheduledEcho(
      action: action,
      scheduledAtTurn: currentTurn,
      triggerAtTurn: currentTurn + delayTurns,
    );
    return EchoQueue(pending: [...pending, echo]);
  }

  /// Returns echoes that trigger on [turn] and the remaining queue.
  (List<ScheduledEcho>, EchoQueue) drainForTurn(int turn) {
    final triggered = <ScheduledEcho>[];
    final remaining = <ScheduledEcho>[];

    for (final echo in pending) {
      if (echo.triggerAtTurn == turn) {
        triggered.add(echo);
      } else if (echo.triggerAtTurn > turn) {
        remaining.add(echo);
      }
    }

    return (triggered, EchoQueue(pending: remaining));
  }

  EchoQueue copyWith({List<ScheduledEcho>? pending}) {
    return EchoQueue(pending: pending ?? this.pending);
  }
}
