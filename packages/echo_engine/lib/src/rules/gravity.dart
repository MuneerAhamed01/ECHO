import '../core/board.dart';
import '../core/cell.dart';
import '../core/coordinate.dart';
import '../core/piece.dart';

/// Moves pieces down within each column.
Board applyGravity(Board board) {
  final updatedCells = <List<Cell>>[];

  for (var row = 0; row < board.rows; row++) {
    updatedCells.add(List.filled(board.cols, const Cell()));
  }

  for (var col = 0; col < board.cols; col++) {
    final pieces = <Piece>[];
    for (var row = board.rows - 1; row >= 0; row--) {
      final piece = board.cellAt(Coordinate(row: row, col: col)).piece;
      if (piece != null) {
        pieces.add(piece);
      }
    }

    for (var index = 0; index < pieces.length; index++) {
      final targetRow = board.rows - 1 - index;
      updatedCells[targetRow][col] = Cell(piece: pieces[index]);
    }
  }

  return Board.fromCells(
    rows: board.rows,
    cols: board.cols,
    cells: updatedCells,
  );
}
