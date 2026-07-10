import '../core/board.dart';
import '../core/cell.dart';
import '../core/coordinate.dart';
import '../core/piece.dart';

/// Moves pieces down within each column, respecting gravity-blocking obstacles.
Board applyGravity(Board board) {
  final updatedCells = List.generate(
    board.rows,
    (row) => List.generate(board.cols, (col) {
      final cell = board.cellAt(Coordinate(row: row, col: col));
      // Preserve obstacles/portals; clear pieces for re-placement.
      return Cell(obstacle: cell.obstacle, portal: cell.portal);
    }),
  );

  for (var col = 0; col < board.cols; col++) {
    final pieces = <Piece>[];
    for (var row = board.rows - 1; row >= 0; row--) {
      final cell = board.cellAt(Coordinate(row: row, col: col));
      if (cell.piece != null && !cell.blocksGravity) {
        pieces.add(cell.piece!);
      } else if (cell.piece != null && cell.blocksGravity) {
        // Piece stuck on blocking obstacle stays.
        updatedCells[row][col] = Cell(
          piece: cell.piece,
          obstacle: cell.obstacle,
          portal: cell.portal,
        );
      }
    }

    var writeRow = board.rows - 1;
    for (final piece in pieces) {
      while (writeRow >= 0 &&
          updatedCells[writeRow][col].blocksGravity) {
        writeRow--;
      }
      if (writeRow < 0) {
        break;
      }
      final existing = updatedCells[writeRow][col];
      updatedCells[writeRow][col] = Cell(
        piece: piece,
        obstacle: existing.obstacle,
        portal: existing.portal,
      );
      writeRow--;
    }
  }

  return Board.fromCells(
    rows: board.rows,
    cols: board.cols,
    cells: updatedCells,
  );
}

/// After gravity, teleport pieces through portal pairs (deterministic TL scan).
Board resolvePortals(Board board) {
  final portals = <String, List<Coordinate>>{};
  for (final coordinate in board.allCoordinates()) {
    final portal = board.cellAt(coordinate).portal;
    if (portal != null) {
      portals.putIfAbsent(portal.pairId, () => []).add(coordinate);
    }
  }

  var updated = board;
  for (final entry in portals.entries) {
    final pair = entry.value;
    if (pair.length != 2) {
      continue;
    }
    pair.sort((a, b) {
      final rowCmp = a.row.compareTo(b.row);
      return rowCmp != 0 ? rowCmp : a.col.compareTo(b.col);
    });
    final a = pair[0];
    final b = pair[1];
    final cellA = updated.cellAt(a);
    final cellB = updated.cellAt(b);
    // Swap pieces through portals when one side empty and other occupied.
    if (cellA.piece != null && cellB.piece == null && !cellB.blocksGravity) {
      updated = updated
          .withCell(a, cellA.withPiece(null))
          .withCell(b, cellB.withPiece(cellA.piece));
    } else if (cellB.piece != null &&
        cellA.piece == null &&
        !cellA.blocksGravity) {
      updated = updated
          .withCell(b, cellB.withPiece(null))
          .withCell(a, cellA.withPiece(cellB.piece));
    }
  }
  return updated;
}
