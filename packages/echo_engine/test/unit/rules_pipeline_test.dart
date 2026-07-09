import 'package:echo_engine/echo_engine.dart';
import 'package:test/test.dart';

import 'test_boards.dart';

void main() {
  test('resolveBoard clears matches, applies gravity, and refills', () {
    final board = boardForMatchTests();
    final swapped = board.withSwapped(
      const Coordinate(row: 0, col: 2),
      const Coordinate(row: 0, col: 3),
    );

    final result = resolveBoard(
      swapped,
      kDefaultPieceColors,
      SeededRandom(99),
    );

    expect(result.scoreDelta, greaterThan(0));
    expect(result.cascadeCount, greaterThanOrEqualTo(1));
    expect(findMatches(result.board), isEmpty);
    expect(
      result.board.allCoordinates().every(
        (coordinate) => result.board.cellAt(coordinate).isOccupied,
      ),
      isTrue,
    );
  });
}
