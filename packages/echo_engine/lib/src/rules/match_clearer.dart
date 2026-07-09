import '../core/board.dart';
import '../core/cell.dart';
import '../core/coordinate.dart';

/// Clears matched cells on the board.
Board clearMatches(Board board, Set<Coordinate> matches) {
  var updated = board;
  for (final coordinate in matches) {
    updated = updated.withCell(coordinate, const Cell());
  }
  return updated;
}
