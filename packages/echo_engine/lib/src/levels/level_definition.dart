import '../core/board.dart';
import '../echo/echo_config.dart';
import '../state/game_phase.dart';

/// Static definition of a playable level.
class LevelDefinition {
  const LevelDefinition({
    required this.id,
    required this.name,
    this.echoConfig = EchoConfig.defaultConfig,
    this.rows = 8,
    this.cols = 8,
    this.moveLimit = 25,
    this.seed = 42,
    this.pieceColorCount = 5,
    this.starThresholds = const [1000, 2000, 3000],
    this.initialBoard,
  });

  final String id;
  final String name;
  final EchoConfig echoConfig;
  final int rows;
  final int cols;
  final int moveLimit;
  final int seed;
  final int pieceColorCount;
  final List<int> starThresholds;
  final Board? initialBoard;
}
