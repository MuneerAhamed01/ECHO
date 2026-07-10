import '../core/board.dart';
import '../core/cell.dart';
import '../core/coordinate.dart';
import '../core/piece.dart';
import '../core/piece_color.dart';
import 'random_source.dart';

/// Generates and refills boards using injected randomness.
class BoardGenerator {
  const BoardGenerator(this.random);

  final RandomSource random;

  /// Fills empty cells top-to-bottom, left-to-right.
  Board refill(Board board, Set<PieceColor> availableColors) {
    _assertColorsAvailable(availableColors);

    var updated = board;
    for (var row = 0; row < board.rows; row++) {
      for (var col = 0; col < board.cols; col++) {
        final position = Coordinate(row: row, col: col);
        if (updated.cellAt(position).isEmpty) {
          final color = _pickColor(availableColors);
          final existing = updated.cellAt(position);
          // Don't refill cells blocked by gravity obstacles without a piece slot.
          if (existing.blocksGravity && existing.obstacle != null) {
            continue;
          }
          updated = updated.withCell(
            position,
            Cell(
              piece: Piece(color: color),
              obstacle: existing.obstacle,
              portal: existing.portal,
            ),
          );
        }
      }
    }

    return updated;
  }

  /// Creates an initial board with no pre-existing matches of 3+.
  Board generateInitial({
    required int rows,
    required int cols,
    required Set<PieceColor> colors,
  }) {
    _assertColorsAvailable(colors);

    final colorList = colors.toList(growable: false);
    var board = Board.empty(rows: rows, cols: cols);

    for (var row = 0; row < rows; row++) {
      for (var col = 0; col < cols; col++) {
        final position = Coordinate(row: row, col: col);
        final color = _pickColorAvoidingMatches(
          board: board,
          position: position,
          colors: colorList,
        );
        board = board.withCell(
          position,
          Cell(piece: Piece(color: color)),
        );
      }
    }

    return board;
  }

  void _assertColorsAvailable(Set<PieceColor> colors) {
    if (colors.isEmpty) {
      throw ArgumentError('At least one piece color is required');
    }
  }

  PieceColor _pickColor(Set<PieceColor> colors) {
    final colorList = colors.toList(growable: false);
    return colorList[random.nextInt(colorList.length)];
  }

  PieceColor _pickColorAvoidingMatches({
    required Board board,
    required Coordinate position,
    required List<PieceColor> colors,
  }) {
    final validColors = <PieceColor>[
      for (final color in colors)
        if (!_createsMatch(board, position, color)) color,
    ];

    if (validColors.isEmpty) {
      return colors[random.nextInt(colors.length)];
    }

    return validColors[random.nextInt(validColors.length)];
  }

  bool _createsMatch(Board board, Coordinate position, PieceColor color) {
    final row = position.row;
    final col = position.col;

    if (col >= 2) {
      final left1 = board.cellAt(Coordinate(row: row, col: col - 1)).piece?.color;
      final left2 = board.cellAt(Coordinate(row: row, col: col - 2)).piece?.color;
      if (left1 == color && left2 == color) {
        return true;
      }
    }

    if (row >= 2) {
      final up1 = board.cellAt(Coordinate(row: row - 1, col: col)).piece?.color;
      final up2 = board.cellAt(Coordinate(row: row - 2, col: col)).piece?.color;
      if (up1 == color && up2 == color) {
        return true;
      }
    }

    return false;
  }
}
