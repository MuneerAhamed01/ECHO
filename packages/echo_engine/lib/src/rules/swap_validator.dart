import '../core/board.dart';
import '../core/coordinate.dart';
import 'match_detector.dart';

/// Returns true when swapping [a] and [b] would create at least one match.
bool isValidSwap(Board board, Coordinate a, Coordinate b) {
  if (!board.areAdjacent(a, b)) {
    return false;
  }

  if (board.cellAt(a).blocksSwap || board.cellAt(b).blocksSwap) {
    return false;
  }

  final swapped = board.withSwapped(a, b);
  return findMatches(swapped).isNotEmpty;
}
