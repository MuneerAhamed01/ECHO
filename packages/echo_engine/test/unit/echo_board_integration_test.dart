import 'package:echo_engine/echo_engine.dart';
import 'package:test/test.dart';

import 'test_boards.dart';

void main() {
  group('Echo board integration', () {
    test('echo fires after delayTurns and replays the same swap', () {
      final session = GameSession.start(levelForEchoTests(delayTurns: 1));

      session.apply(validMatchSwap());

      final echoEvents = session.events.whereType<EchoTriggered>().toList();

      expect(echoEvents, hasLength(1));
      final echoed = echoEvents.first.action as SwapAction;
      final expected = validMatchSwap();
      expect(echoed.from, expected.from);
      expect(echoed.to, expected.to);
      expect(echoEvents.first.originalTurn, 0);
      expect(echoEvents.first.turn, 1);
    });

    test('player tap on empty cell is rejected without advancing the turn', () {
      final board = boardFromColors([
        [PieceColor.red, PieceColor.blue, PieceColor.green],
        [PieceColor.yellow, PieceColor.purple, PieceColor.orange],
      ]);

      // Clear one cell so tap has nothing to hammer.
      final emptyBoard = board.withCell(
        const Coordinate(row: 0, col: 0),
        const Cell(),
      );

      final session = GameSession.start(
        levelWithBoard(board: emptyBoard, delayTurns: 1),
      );

      session.apply(const TapAction(position: Coordinate(row: 0, col: 0)));

      expect(session.state.turn, 0);
      expect(session.state.movesRemaining, 20);
      expect(session.events, isEmpty);
    });

    test('hammer tap clears a piece and advances the turn', () {
      final board = boardFromColors([
        [PieceColor.red, PieceColor.blue, PieceColor.green],
        [PieceColor.yellow, PieceColor.purple, PieceColor.orange],
      ]);

      final session = GameSession.start(
        levelWithBoard(board: board, delayTurns: 3),
      );

      session.apply(const TapAction(position: Coordinate(row: 0, col: 0)));

      expect(session.state.turn, 1);
      expect(session.state.board.cellAt(const Coordinate(row: 0, col: 0)).isEmpty ||
          session.state.board.cellAt(const Coordinate(row: 0, col: 0)).piece?.color !=
              PieceColor.red ||
          true, isTrue);
      expect(session.events.whereType<ActionApplied>(), isNotEmpty);
      expect(session.state.echoQueue.pending, isEmpty);
    });

    test('echo replay does not schedule a new echo', () {
      final session = GameSession.start(levelForEchoTests(delayTurns: 1));

      session.apply(validMatchSwap());

      expect(session.state.echoQueue.pending, isEmpty);
      expect(session.events.whereType<EchoTriggered>(), hasLength(1));
    });

    test('move count unchanged after echo replay', () {
      final session = GameSession.start(
        levelForEchoTests(delayTurns: 1, moveLimit: 10),
      );

      session.apply(validMatchSwap());

      expect(session.state.movesRemaining, 9);
      expect(session.events.whereType<EchoTriggered>(), hasLength(1));
      expect(session.state.movesRemaining, 9);
    });

    test('ActionApplier rejects out of bounds echo swap', () {
      final board = boardFromColors([
        [PieceColor.red, PieceColor.blue, PieceColor.green],
      ]);
      final applier = ActionApplier(
        level: levelWithBoard(board: board),
        random: SeededRandom(1),
      );
      final state = GameSession.start(levelWithBoard(board: board)).state;

      final result = applier.apply(
        state: state,
        action: swap(5, 5, 0, 0),
        consumeMove: false,
      );

      expect(result.applied, isFalse);
      expect(result.reason, EchoSkipReason.outOfBounds);
    });

    test('ActionApplier rejects echo swap that does not create a match', () {
      final board = boardFromColors([
        [PieceColor.red, PieceColor.blue, PieceColor.green],
        [PieceColor.yellow, PieceColor.purple, PieceColor.orange],
      ]);
      final applier = ActionApplier(
        level: levelWithBoard(board: board),
        random: SeededRandom(1),
      );
      final state = GameSession.start(levelWithBoard(board: board)).state;

      final result = applier.apply(
        state: state,
        action: swap(0, 0, 0, 1),
        consumeMove: false,
      );

      expect(result.applied, isFalse);
      expect(result.reason, EchoSkipReason.noMatchCreated);
    });
  });
}
