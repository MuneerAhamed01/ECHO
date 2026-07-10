import '../core/board.dart';
import '../core/coordinate.dart';
import '../core/piece.dart';
import '../core/piece_color.dart';
import '../rng/random_source.dart';
import 'gravity.dart';
import 'match_clearer.dart';
import 'match_detector.dart';
import 'refill.dart';
import 'scoring.dart';
import 'special_creator.dart';

/// Score awarded for a single cascade step.
class CascadeScoreStep {
  const CascadeScoreStep({
    required this.cascadeStep,
    required this.points,
    required this.multiplier,
  });

  final int cascadeStep;
  final int points;
  final double multiplier;
}

/// Result of running the match resolution pipeline on a board.
class RulesResult {
  const RulesResult({
    required this.board,
    required this.scoreDelta,
    required this.clearedCoordinates,
    required this.cascadeCount,
    this.scoreSteps = const [],
    this.collectedByColor = const {},
    this.obstaclesCleared = const {},
  });

  final Board board;
  final int scoreDelta;
  final List<Coordinate> clearedCoordinates;
  final int cascadeCount;
  final List<CascadeScoreStep> scoreSteps;
  final Map<PieceColor, int> collectedByColor;
  final Map<String, int> obstaclesCleared;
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
  final scoreSteps = <CascadeScoreStep>[];
  final collected = <PieceColor, int>{};
  final obstaclesCleared = <String, int>{};

  while (true) {
    final runs = findMatchRuns(current);
    if (runs.isEmpty) {
      break;
    }

    cascadeCount++;
    final multiplier = comboMultiplierForStep(cascadeCount);
    final matches = runs.expand((run) => run.cells).toSet();

    var stepPoints = 0;
    for (final run in runs) {
      stepPoints += scoreForMatchWithCombo(run.size, cascadeCount);
    }
    scoreDelta += stepPoints;
    scoreSteps.add(
      CascadeScoreStep(
        cascadeStep: cascadeCount,
        points: stepPoints,
        multiplier: multiplier,
      ),
    );

    final tallies = tallyClearedColors(current, matches);
    for (final entry in tallies.entries) {
      collected[entry.key] = (collected[entry.key] ?? 0) + entry.value;
    }

    // Place specials after clear so they survive the clear step.
    final specials = computeSpecialsFromRuns(current, runs);
    cleared.addAll(matches);
    current = clearMatches(current, matches);
    current = placePendingSpecials(current, specials);

    final damage = damageAdjacentObstacles(current, matches);
    current = damage.board;
    for (final entry in damage.cleared.entries) {
      obstaclesCleared[entry.key] =
          (obstaclesCleared[entry.key] ?? 0) + entry.value;
    }

    current = applyGravity(current);
    current = resolvePortals(current);
    current = refillBoard(current, colors, random);
  }

  return RulesResult(
    board: current,
    scoreDelta: scoreDelta,
    clearedCoordinates: cleared,
    cascadeCount: cascadeCount,
    scoreSteps: scoreSteps,
    collectedByColor: collected,
    obstaclesCleared: obstaclesCleared,
  );
}

/// Activates a special piece at [position] (line/bomb/cross clears).
RulesResult activateSpecial(
  Board board,
  Coordinate position,
  Set<PieceColor> colors,
  RandomSource random,
) {
  final cell = board.cellAt(position);
  final piece = cell.piece;
  if (piece == null || piece.kind == PieceKind.normal) {
    return RulesResult(
      board: board,
      scoreDelta: 0,
      clearedCoordinates: const [],
      cascadeCount: 0,
    );
  }

  final toClear = cellsClearedBySpecial(board, position, piece);
  var current = clearMatches(board, toClear);
  final damage = damageAdjacentObstacles(current, toClear);
  current = damage.board;
  current = applyGravity(current);
  current = resolvePortals(current);
  current = refillBoard(current, colors, random);

  // Continue cascading.
  final cascade = resolveBoard(current, colors, random);
  final collected = tallyClearedColors(board, toClear);
  for (final entry in cascade.collectedByColor.entries) {
    collected[entry.key] = (collected[entry.key] ?? 0) + entry.value;
  }

  return RulesResult(
    board: cascade.board,
    scoreDelta: scoreForMatchWithCombo(toClear.length.clamp(3, 10), 1) +
        cascade.scoreDelta,
    clearedCoordinates: [...toClear, ...cascade.clearedCoordinates],
    cascadeCount: 1 + cascade.cascadeCount,
    scoreSteps: cascade.scoreSteps,
    collectedByColor: collected,
    obstaclesCleared: {
      ...damage.cleared,
      for (final e in cascade.obstaclesCleared.entries)
        e.key: (damage.cleared[e.key] ?? 0) + e.value,
    },
  );
}

Set<Coordinate> cellsClearedBySpecial(
  Board board,
  Coordinate position,
  Piece piece,
) {
  final cells = <Coordinate>{position};
  switch (piece.kind) {
    case PieceKind.lineRow:
      for (var col = 0; col < board.cols; col++) {
        cells.add(Coordinate(row: position.row, col: col));
      }
    case PieceKind.lineCol:
      for (var row = 0; row < board.rows; row++) {
        cells.add(Coordinate(row: row, col: position.col));
      }
    case PieceKind.bomb:
    case PieceKind.cross:
      for (var row = position.row - 1; row <= position.row + 1; row++) {
        for (var col = position.col - 1; col <= position.col + 1; col++) {
          final c = Coordinate(row: row, col: col);
          if (board.isInBounds(c)) {
            cells.add(c);
          }
        }
      }
      if (piece.kind == PieceKind.cross) {
        for (var col = 0; col < board.cols; col++) {
          cells.add(Coordinate(row: position.row, col: col));
        }
        for (var row = 0; row < board.rows; row++) {
          cells.add(Coordinate(row: row, col: position.col));
        }
      }
    case PieceKind.rainbow:
      final color = piece.color;
      for (final coordinate in board.allCoordinates()) {
        if (board.cellAt(coordinate).piece?.color == color) {
          cells.add(coordinate);
        }
      }
    case PieceKind.normal:
      break;
  }
  return cells;
}
