import '../levels/level_definition.dart';

/// Validates level definitions before use.
class LevelValidator {
  const LevelValidator._();

  static void validate(LevelDefinition level) {
    if (level.rows < 7 || level.rows > 9) {
      throw FormatException('rows must be between 7 and 9');
    }
    if (level.cols < 7 || level.cols > 9) {
      throw FormatException('cols must be between 7 and 9');
    }
    if (level.pieceColorCount < 3 || level.pieceColorCount > 6) {
      throw FormatException('pieceColorCount must be between 3 and 6');
    }
    if (level.moveLimit <= 0) {
      throw FormatException('moveLimit must be positive');
    }
    if (level.echoConfig.delayTurns < 1) {
      throw FormatException('echoDelayTurns must be at least 1');
    }
    if (level.starThresholds.length != 3) {
      throw FormatException('starThresholds must contain exactly 3 values');
    }
    for (var index = 1; index < level.starThresholds.length; index++) {
      if (level.starThresholds[index] <= level.starThresholds[index - 1]) {
        throw FormatException('starThresholds must be strictly ascending');
      }
    }
    if (level.initialBoard != null) {
      final board = level.initialBoard!;
      if (board.rows != level.rows || board.cols != level.cols) {
        throw FormatException('initialBoard dimensions must match grid');
      }
    }
  }
}
