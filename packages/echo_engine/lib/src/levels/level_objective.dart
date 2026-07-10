import '../core/piece_color.dart';

/// A required or bonus win condition for a level.
sealed class LevelObjective {
  const LevelObjective();

  String get id;
}

/// Reach a score threshold (MVP default).
final class ReachScoreObjective extends LevelObjective {
  const ReachScoreObjective({required this.threshold, this.id = 'reach_score'});

  @override
  final String id;
  final int threshold;
}

/// Collect N pieces of a given color.
final class CollectColorObjective extends LevelObjective {
  const CollectColorObjective({
    required this.color,
    required this.count,
    this.id = 'collect_color',
  });

  @override
  final String id;
  final PieceColor color;
  final int count;
}

/// Clear N obstacles of a given type id (e.g. ice, crate).
final class ClearObstacleObjective extends LevelObjective {
  const ClearObstacleObjective({
    required this.obstacleType,
    required this.count,
    this.id = 'clear_obstacle',
  });

  @override
  final String id;
  final String obstacleType;
  final int count;
}

/// Successfully trigger N echoes.
final class TriggerEchoesObjective extends LevelObjective {
  const TriggerEchoesObjective({
    required this.count,
    this.id = 'trigger_echoes',
  });

  @override
  final String id;
  final int count;
}

/// Survive until turn count reaches [turns] without losing.
final class SurviveTurnsObjective extends LevelObjective {
  const SurviveTurnsObjective({
    required this.turns,
    this.id = 'survive_turns',
  });

  @override
  final String id;
  final int turns;
}
