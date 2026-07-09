import '../core/board.dart';
import '../core/coordinate.dart';

/// A contiguous horizontal or vertical match run.
class MatchRun {
  const MatchRun(this.cells);

  final List<Coordinate> cells;

  int get size => cells.length;
}

/// Finds all match runs of 3+ on the board.
List<MatchRun> findMatchRuns(Board board) {
  final runs = <MatchRun>[];

  for (var row = 0; row < board.rows; row++) {
    var col = 0;
    while (col < board.cols) {
      final color = board.cellAt(Coordinate(row: row, col: col)).piece?.color;
      if (color == null) {
        col++;
        continue;
      }

      final runStart = col;
      while (col < board.cols &&
          board.cellAt(Coordinate(row: row, col: col)).piece?.color == color) {
        col++;
      }

      final runLength = col - runStart;
      if (runLength >= 3) {
        runs.add(
          MatchRun([
            for (var c = runStart; c < col; c++)
              Coordinate(row: row, col: c),
          ]),
        );
      }
    }
  }

  for (var col = 0; col < board.cols; col++) {
    var row = 0;
    while (row < board.rows) {
      final color = board.cellAt(Coordinate(row: row, col: col)).piece?.color;
      if (color == null) {
        row++;
        continue;
      }

      final runStart = row;
      while (row < board.rows &&
          board.cellAt(Coordinate(row: row, col: col)).piece?.color == color) {
        row++;
      }

      final runLength = row - runStart;
      if (runLength >= 3) {
        runs.add(
          MatchRun([
            for (var r = runStart; r < row; r++)
              Coordinate(row: r, col: col),
          ]),
        );
      }
    }
  }

  return runs;
}

/// Returns all cells that belong to a match of 3+.
Set<Coordinate> findMatches(Board board) {
  return findMatchRuns(board)
      .expand((run) => run.cells)
      .toSet();
}
