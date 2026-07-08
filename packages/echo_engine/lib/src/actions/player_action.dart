import '../core/coordinate.dart';

/// A player intent submitted to the engine.
///
/// The engine normalizes and applies actions. The Echo system replays
/// scheduled actions after [EchoConfig.delayTurns].
sealed class PlayerAction {
  const PlayerAction();
}

/// Swap two adjacent cells on the board.
final class SwapAction extends PlayerAction {
  const SwapAction({required this.from, required this.to});

  final Coordinate from;
  final Coordinate to;
}

/// Tap a single cell (future: powerups, special tiles).
final class TapAction extends PlayerAction {
  const TapAction({required this.position});

  final Coordinate position;
}
