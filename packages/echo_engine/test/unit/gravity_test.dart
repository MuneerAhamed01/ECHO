import 'package:echo_engine/echo_engine.dart';
import 'package:test/test.dart';

import 'test_boards.dart';

void main() {
  test('applyGravity moves pieces to the bottom of each column', () {
    final board = boardFromColors([
      [null, PieceColor.red, null],
      [PieceColor.blue, null, PieceColor.green],
      [null, PieceColor.yellow, null],
    ]);

    final result = applyGravity(board);

    expect(result.cellAt(const Coordinate(row: 2, col: 0)).piece?.color, PieceColor.blue);
    expect(result.cellAt(const Coordinate(row: 2, col: 1)).piece?.color, PieceColor.yellow);
    expect(result.cellAt(const Coordinate(row: 2, col: 2)).piece?.color, PieceColor.green);
    expect(result.cellAt(const Coordinate(row: 1, col: 1)).piece?.color, PieceColor.red);
    expect(result.cellAt(const Coordinate(row: 0, col: 0)).isEmpty, isTrue);
    expect(result.cellAt(const Coordinate(row: 0, col: 1)).isEmpty, isTrue);
  });
}
