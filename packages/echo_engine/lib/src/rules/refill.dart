import '../core/board.dart';
import '../core/piece_color.dart';
import '../rng/board_generator.dart';
import '../rng/random_source.dart';

/// Refills empty cells using the board generator.
Board refillBoard(
  Board board,
  Set<PieceColor> colors,
  RandomSource random,
) {
  return BoardGenerator(random).refill(board, colors);
}
