import 'package:echo_engine/echo_engine.dart';
import 'package:test/test.dart';

import 'test_boards.dart';

void main() {
  group('findMatchRuns', () {
    test('detects horizontal and vertical matches', () {
      final board = boardFromColors([
        [PieceColor.red, PieceColor.red, PieceColor.red, PieceColor.blue],
        [PieceColor.green, PieceColor.yellow, PieceColor.purple, PieceColor.orange],
        [PieceColor.green, PieceColor.blue, PieceColor.blue, PieceColor.blue],
      ]);

      final runs = findMatchRuns(board);

      expect(runs, hasLength(2));
      expect(runs[0].size, 3);
      expect(runs[1].size, 3);
    });

    test('merges overlapping cells into one clear set', () {
      final board = boardFromColors([
        [PieceColor.red, PieceColor.red, PieceColor.red],
        [PieceColor.red, PieceColor.blue, PieceColor.green],
        [PieceColor.red, PieceColor.yellow, PieceColor.purple],
      ]);

      final matches = findMatches(board);

      expect(matches, hasLength(5));
    });

    test('returns empty when no matches exist', () {
      final board = boardFromColors([
        [PieceColor.red, PieceColor.blue, PieceColor.green],
        [PieceColor.yellow, PieceColor.purple, PieceColor.orange],
      ]);

      expect(findMatches(board), isEmpty);
    });
  });
}
