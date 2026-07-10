import '../core/obstacle.dart';
import '../state/game_phase.dart';
import '../state/game_state.dart';
import 'level_definition.dart';
import 'level_objective.dart';

/// Progress snapshot for one objective (for HUD).
class ObjectiveProgress {
  const ObjectiveProgress({
    required this.objective,
    required this.current,
    required this.target,
    required this.isComplete,
  });

  final LevelObjective objective;
  final int current;
  final int target;
  final bool isComplete;
}

/// Evaluates win, lose, and star outcomes for a level.
class ObjectiveEvaluator {
  const ObjectiveEvaluator._();

  static GamePhase evaluateAfterPlayerMove({
    required int score,
    required int movesRemaining,
    required LevelDefinition level,
    GameState? state,
  }) {
    final allComplete = state == null
        ? score >= level.starThresholds.first
        : areAllRequiredComplete(state, level);

    if (allComplete) {
      return GamePhase.won;
    }

    if (movesRemaining <= 0) {
      return GamePhase.lost;
    }

    return GamePhase.playing;
  }

  /// MR-002: all required objectives must be complete to win.
  static bool areAllRequiredComplete(GameState state, LevelDefinition level) {
    for (final objective in level.effectiveObjectives) {
      if (!isObjectiveComplete(state, objective)) {
        return false;
      }
    }
    return true;
  }

  static bool isObjectiveComplete(GameState state, LevelObjective objective) {
    return progressFor(state, objective).isComplete;
  }

  static List<ObjectiveProgress> progressList(
    GameState state,
    LevelDefinition level,
  ) {
    return [
      for (final objective in level.effectiveObjectives)
        progressFor(state, objective),
    ];
  }

  static ObjectiveProgress progressFor(
    GameState state,
    LevelObjective objective,
  ) {
    return switch (objective) {
      ReachScoreObjective(:final threshold) => ObjectiveProgress(
          objective: objective,
          current: state.score,
          target: threshold,
          isComplete: state.score >= threshold,
        ),
      CollectColorObjective(:final color, :final count) => ObjectiveProgress(
          objective: objective,
          current: state.collectedByColor[color] ?? 0,
          target: count,
          isComplete: (state.collectedByColor[color] ?? 0) >= count,
        ),
      ClearObstacleObjective(:final obstacleType, :final count) =>
        ObjectiveProgress(
          objective: objective,
          current: state.obstaclesCleared[obstacleType] ?? 0,
          target: count,
          isComplete: (state.obstaclesCleared[obstacleType] ?? 0) >= count,
        ),
      TriggerEchoesObjective(:final count) => ObjectiveProgress(
          objective: objective,
          current: state.echoesTriggered,
          target: count,
          isComplete: state.echoesTriggered >= count,
        ),
      SurviveTurnsObjective(:final turns) => ObjectiveProgress(
          objective: objective,
          current: state.turn,
          target: turns,
          isComplete: state.turn >= turns,
        ),
    };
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

/// Counts remaining obstacles of [type] on the board.
int countObstaclesOnBoard(GameState state, ObstacleType type) {
  var total = 0;
  for (final coordinate in state.board.allCoordinates()) {
    final obstacle = state.board.cellAt(coordinate).obstacle;
    if (obstacle?.type == type) {
      total++;
    }
  }
  return total;
}
