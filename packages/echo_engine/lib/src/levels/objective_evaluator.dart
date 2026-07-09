import '../levels/level_definition.dart';
import '../state/game_phase.dart';

/// Evaluates win, lose, and star outcomes for a level.
class ObjectiveEvaluator {
  const ObjectiveEvaluator._();

  static GamePhase evaluateAfterPlayerMove({
    required int score,
    required int movesRemaining,
    required LevelDefinition level,
  }) {
    if (score >= level.starThresholds.first) {
      return GamePhase.won;
    }

    if (movesRemaining <= 0) {
      return GamePhase.lost;
    }

    return GamePhase.playing;
  }

  static int starsForScore(int score, LevelDefinition level) {
    if (score < level.starThresholds[0]) {
      return 0;
    }
    if (score < level.starThresholds[1]) {
      return 1;
    }
    if (score < level.starThresholds[2]) {
      return 2;
    }
    return 3;
  }
}
