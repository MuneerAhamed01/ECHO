import 'package:echo_engine/echo_engine.dart';
import 'package:test/test.dart';

import 'test_boards.dart';

void main() {
  group('EchoQueue', () {
    test('schedules echo at currentTurn + delayTurns', () {
      const queue = EchoQueue();
      const action = SwapAction(
        from: Coordinate(row: 0, col: 0),
        to: Coordinate(row: 0, col: 1),
      );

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
      const action = SwapAction(
        from: Coordinate(row: 1, col: 1),
        to: Coordinate(row: 1, col: 2),
      );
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
      final board = boardFromColors([
        [PieceColor.green, PieceColor.red, PieceColor.red, PieceColor.blue],
        [PieceColor.yellow, PieceColor.purple, PieceColor.orange, PieceColor.green],
        [PieceColor.blue, PieceColor.yellow, PieceColor.purple, PieceColor.orange],
      ]);

      final session = GameSession.start(
        levelWithBoard(board: board, delayTurns: 1),
      );

      session.apply(swap(0, 0, 0, 1));

      final echoEvents = session.events.whereType<EchoTriggered>().toList();

      expect(echoEvents, hasLength(1));
      expect(echoEvents.first.originalTurn, 0);
      expect(echoEvents.first.turn, 1);
    });
  });
}
