import 'obstacle.dart';
import 'piece.dart';

/// A board cell that may hold a piece and/or an obstacle.
class Cell {
  const Cell({
    this.piece,
    this.obstacle,
    this.portal,
  });

  final Piece? piece;
  final Obstacle? obstacle;
  final PortalMechanic? portal;

  bool get isEmpty => piece == null;

  bool get isOccupied => piece != null;

  bool get blocksSwap => obstacle?.blocksSwap ?? false;

  bool get blocksGravity => obstacle?.blocksGravity ?? false;

  Cell withPiece(Piece? piece) => Cell(
        piece: piece,
        obstacle: obstacle,
        portal: portal,
      );

  Cell withObstacle(Obstacle? obstacle) => Cell(
        piece: piece,
        obstacle: obstacle,
        portal: portal,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Cell &&
          piece == other.piece &&
          obstacle == other.obstacle &&
          portal == other.portal;

  @override
  int get hashCode => Object.hash(piece, obstacle, portal);

  @override
  String toString() =>
      'Cell(piece: $piece, obstacle: $obstacle, portal: $portal)';
}
