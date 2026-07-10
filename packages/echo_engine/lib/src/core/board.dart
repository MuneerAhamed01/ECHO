import 'cell.dart';
import 'coordinate.dart';

/// Immutable match-3 board grid.
class Board {
  const Board({
    required this.rows,
    required this.cols,
    required this.cells,
  });

  final int rows;
  final int cols;
  final List<List<Cell>> cells;

  /// Creates a board with empty cells.
  factory Board.empty({required int rows, required int cols}) {
    if (rows <= 0 || cols <= 0) {
      throw ArgumentError('Board dimensions must be positive');
    }

    return Board(
      rows: rows,
      cols: cols,
      cells: List.generate(
        rows,
        (_) => List.filled(cols, const Cell()),
      ),
    );
  }

  /// Creates a board from a validated cell grid.
  factory Board.fromCells({
    required int rows,
    required int cols,
    required List<List<Cell>> cells,
  }) {
    if (rows <= 0 || cols <= 0) {
      throw ArgumentError('Board dimensions must be positive');
    }
    if (cells.length != rows) {
      throw ArgumentError('Row count does not match cells');
    }
    for (final row in cells) {
      if (row.length != cols) {
        throw ArgumentError('Column count does not match cells');
      }
    }

    return Board(
      rows: rows,
      cols: cols,
      cells: cells
          .map((row) => List<Cell>.unmodifiable(row))
          .toList(growable: false),
    );
  }

  Cell cellAt(Coordinate position) {
    _assertInBounds(position);
    return cells[position.row][position.col];
  }

  Board withCell(Coordinate position, Cell cell) {
    _assertInBounds(position);

    final updatedRows = <List<Cell>>[];
    for (var row = 0; row < rows; row++) {
      if (row == position.row) {
        final updatedRow = List<Cell>.from(cells[row]);
        updatedRow[position.col] = cell;
        updatedRows.add(List<Cell>.unmodifiable(updatedRow));
      } else {
        updatedRows.add(cells[row]);
      }
    }

    return Board(rows: rows, cols: cols, cells: updatedRows);
  }

  Board withSwapped(Coordinate a, Coordinate b) {
    _assertInBounds(a);
    _assertInBounds(b);

    final cellA = cellAt(a);
    final cellB = cellAt(b);

    // Swap pieces only; keep obstacles/portals anchored to cells.
    return withCell(a, cellA.withPiece(cellB.piece))
        .withCell(b, cellB.withPiece(cellA.piece));
  }

  bool isInBounds(Coordinate position) {
    return position.row >= 0 &&
        position.row < rows &&
        position.col >= 0 &&
        position.col < cols;
  }

  bool areAdjacent(Coordinate a, Coordinate b) {
    if (!isInBounds(a) || !isInBounds(b)) {
      return false;
    }

    final rowDelta = (a.row - b.row).abs();
    final colDelta = (a.col - b.col).abs();

    return (rowDelta == 1 && colDelta == 0) ||
        (rowDelta == 0 && colDelta == 1);
  }

  List<Coordinate> allCoordinates() {
    return [
      for (var row = 0; row < rows; row++)
        for (var col = 0; col < cols; col++) Coordinate(row: row, col: col),
    ];
  }

  void _assertInBounds(Coordinate position) {
    if (!isInBounds(position)) {
      throw RangeError('Coordinate out of bounds: $position');
    }
  }
}
