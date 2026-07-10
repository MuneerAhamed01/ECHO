import '../core/board.dart';
import '../core/coordinate.dart';
import '../core/piece_color.dart';

/// Clears matched cells (pieces only; obstacles remain until damaged).
Board clearMatches(Board board, Set<Coordinate> matches) {
  var updated = board;
  for (final coordinate in matches) {
    final cell = updated.cellAt(coordinate);
    updated = updated.withCell(coordinate, cell.withPiece(null));
  }
  return updated;
}

/// Tallies cleared piece colors from matched cells.
Map<PieceColor, int> tallyClearedColors(
  Board before,
  Set<Coordinate> matches,
) {
  final tallies = <PieceColor, int>{};
  for (final coordinate in matches) {
    final color = before.cellAt(coordinate).piece?.color;
    if (color != null) {
      tallies[color] = (tallies[color] ?? 0) + 1;
    }
  }
  return tallies;
}

/// Damages obstacles adjacent to matched cells (ice/crate).
({Board board, Map<String, int> cleared}) damageAdjacentObstacles(
  Board board,
  Set<Coordinate> matches,
) {
  final neighbors = <Coordinate>{};
  for (final match in matches) {
    for (final delta in const [
      (0, 1),
      (0, -1),
      (1, 0),
      (-1, 0),
    ]) {
      final neighbor = Coordinate(
        row: match.row + delta.$1,
        col: match.col + delta.$2,
      );
      if (board.isInBounds(neighbor) && !matches.contains(neighbor)) {
        neighbors.add(neighbor);
      }
    }
  }

  var updated = board;
  final cleared = <String, int>{};

  for (final coordinate in neighbors) {
    final cell = updated.cellAt(coordinate);
    final obstacle = cell.obstacle;
    if (obstacle == null) {
      continue;
    }
    final next = obstacle.damaged();
    if (next == null) {
      cleared[obstacle.type.name] = (cleared[obstacle.type.name] ?? 0) + 1;
      updated = updated.withCell(coordinate, cell.withObstacle(null));
    } else if (!identical(next, obstacle) && next.hitPoints != obstacle.hitPoints) {
      updated = updated.withCell(coordinate, cell.withObstacle(next));
    }
  }

  return (board: updated, cleared: cleared);
}
