/// Types of board obstacles (RFC-004).
enum ObstacleType {
  ice,
  crate,
  stone,
}

/// Layered obstacle on a cell.
sealed class Obstacle {
  const Obstacle();

  ObstacleType get type;
  int get hitPoints;
  bool get blocksSwap;
  bool get blocksGravity;

  Obstacle? damaged();
}

/// Ice: 1–3 HP; damaged by adjacent matches.
final class IceObstacle extends Obstacle {
  const IceObstacle({this.hitPoints = 1});

  @override
  ObstacleType get type => ObstacleType.ice;

  @override
  final int hitPoints;

  @override
  bool get blocksSwap => true;

  @override
  bool get blocksGravity => true;

  @override
  Obstacle? damaged() {
    if (hitPoints <= 1) {
      return null;
    }
    return IceObstacle(hitPoints: hitPoints - 1);
  }
}

/// Crate: damaged by adjacent match or bomb.
final class CrateObstacle extends Obstacle {
  const CrateObstacle({this.hitPoints = 1});

  @override
  ObstacleType get type => ObstacleType.crate;

  @override
  final int hitPoints;

  @override
  bool get blocksSwap => true;

  @override
  bool get blocksGravity => true;

  @override
  Obstacle? damaged() {
    if (hitPoints <= 1) {
      return null;
    }
    return CrateObstacle(hitPoints: hitPoints - 1);
  }
}

/// Stone: indestructible.
final class StoneObstacle extends Obstacle {
  const StoneObstacle();

  @override
  ObstacleType get type => ObstacleType.stone;

  @override
  int get hitPoints => 999;

  @override
  bool get blocksSwap => true;

  @override
  bool get blocksGravity => true;

  @override
  Obstacle? damaged() => this;
}

/// Optional portal mechanic on a cell (RFC-005).
class PortalMechanic {
  const PortalMechanic({required this.pairId});

  final String pairId;
}
