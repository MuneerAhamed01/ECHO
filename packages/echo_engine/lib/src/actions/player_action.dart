import '../core/coordinate.dart';

/// A player intent submitted to the engine.
sealed class PlayerAction {
  const PlayerAction();
}

/// Swap two adjacent cells on the board.
final class SwapAction extends PlayerAction {
  const SwapAction({required this.from, required this.to});

  final Coordinate from;
  final Coordinate to;
}

/// Tap a single cell — hammer / activate special (RFC-006).
final class TapAction extends PlayerAction {
  const TapAction({required this.position});

  final Coordinate position;
}

/// Shuffle the board (RFC-006 powerup).
final class ShuffleAction extends PlayerAction {
  const ShuffleAction();
}

/// Grant one extra move (RFC-006 powerup).
final class ExtraMoveAction extends PlayerAction {
  const ExtraMoveAction();
}
