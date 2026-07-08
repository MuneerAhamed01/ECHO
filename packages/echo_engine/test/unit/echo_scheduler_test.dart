import 'package:echo_engine/echo_engine.dart';
import 'package:test/test.dart';

void main() {
  group('EchoQueue', () {
    test('schedules echo at currentTurn + delayTurns', () {
      const queue = EchoQueue();
      const action = TapAction(position: Coordinate(row: 0, col: 0));

      final updated = queue.schedule(
        action: action,
        currentTurn: 2,
        delayTurns: 3,
      );

      expect(updated.pending, hasLength(1));
      expect(updated.pending.first.triggerAtTurn, 5);
      expect(updated.pending.first.scheduledAtTurn, 2);
    });

    test('drains echoes that trigger on the given turn', () {
      const action = TapAction(position: Coordinate(row: 1, col: 1));
      const queue = EchoQueue(
        pending: [
          ScheduledEcho(
            action: action,
            scheduledAtTurn: 0,
            triggerAtTurn: 3,
          ),
        ],
      );

      final (triggered, remaining) = queue.drainForTurn(3);

      expect(triggered, hasLength(1));
      expect(remaining.pending, isEmpty);
    });
  });

  group('GameSession', () {
    test('emits EchoTriggered after delay turns', () {
      final session = GameSession.start(
        const LevelDefinition(
          id: 'level-1',
          name: 'Tutorial',
          echoConfig: EchoConfig(delayTurns: 2),
        ),
      );

      session.apply(const TapAction(position: Coordinate(row: 0, col: 0)));
      session.apply(const TapAction(position: Coordinate(row: 1, col: 1)));

      final echoEvents =
          session.events.whereType<EchoTriggered>().toList();

      expect(echoEvents, hasLength(1));
      expect(echoEvents.first.originalTurn, 0);
      expect(echoEvents.first.turn, 2);
    });
  });
}
