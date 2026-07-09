import '../core/board.dart';
import '../core/coordinate.dart';
import '../core/piece_color.dart';
import '../rng/random_source.dart';
import 'gravity.dart';
import 'match_clearer.dart';
import 'match_detector.dart';
import 'refill.dart';
import 'scoring.dart';

/// Result of running the match resolution pipeline on a board.
class RulesResult {
  const RulesResult({
    required this.board,
    required this.scoreDelta,
    required this.clearedCoordinates,
    required this.cascadeCount,
  });

  final Board board;
  final int scoreDelta;
  final List<Coordinate> clearedCoordinates;
  final int cascadeCount;
}

/// Resolves matches, gravity, and refills until the board is stable.
RulesResult resolveBoard(
  Board board,
  Set<PieceColor> colors,
  RandomSource random,
) {
  var current = board;
  var scoreDelta = 0;
  final cleared = <Coordinate>[];
  var cascadeCount = 0;

  while (true) {
    final runs = findMatchRuns(current);
    if (runs.isEmpty) {
      break;
    }

    cascadeCount++;
    final matches = runs.expand((run) => run.cells).toSet();

    for (final run in runs) {
      scoreDelta += scoreForMatch(run.size);
    }

    cleared.addAll(matches);
    current = clearMatches(current, matches);
    current = applyGravity(current);
    current = refillBoard(current, colors, random);
  }

  return RulesResult(
    board: current,
    scoreDelta: scoreDelta,
    clearedCoordinates: cleared,
    cascadeCount: cascadeCount,
  );
}
