import 'package:echo_engine/echo_engine.dart';
import 'package:test/test.dart';

import 'test_boards.dart';

void main() {
  group('isValidSwap', () {
    test('accepts adjacent swaps that create a match', () {
      final board = boardFromColors([
        [PieceColor.green, PieceColor.red, PieceColor.red, PieceColor.blue],
        [PieceColor.yellow, PieceColor.purple, PieceColor.orange, PieceColor.green],
      ]);

      expect(
        isValidSwap(
          board,
          const Coordinate(row: 0, col: 0),
          const Coordinate(row: 0, col: 1),
        ),
        isTrue,
      );
    });

    test('rejects swaps that do not create a match', () {
      final board = boardFromColors([
        [PieceColor.red, PieceColor.blue, PieceColor.green],
        [PieceColor.yellow, PieceColor.purple, PieceColor.orange],
      ]);

      expect(
        isValidSwap(
          board,
          const Coordinate(row: 0, col: 0),
          const Coordinate(row: 0, col: 1),
        ),
        isFalse,
      );
    });

    test('rejects non-adjacent swaps', () {
      final board = boardFromColors([
        [PieceColor.red, PieceColor.blue, PieceColor.green],
      ]);

      expect(
        isValidSwap(
          board,
          const Coordinate(row: 0, col: 0),
          const Coordinate(row: 0, col: 2),
        ),
        isFalse,
      );
    });
  });
}
