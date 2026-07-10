import '../echo/echo_config.dart';
import '../levels/level_definition.dart';
import '../levels/level_objective.dart';

/// Endless / survival / zen mode helpers (RFC-012).
enum EndlessModeKind {
  endless,
  survival,
  zen,
  puzzle,
}

class EndlessMode {
  const EndlessMode._();

  /// Daily endless seed from date hash (MR-016).
  static int dailySeed(DateTime utc) {
    final key =
        '${utc.year.toString().padLeft(4, '0')}-'
        '${utc.month.toString().padLeft(2, '0')}-'
        '${utc.day.toString().padLeft(2, '0')}';
    var hash = 0;
    for (var i = 0; i < key.length; i++) {
      hash = 0x1fffffff & (hash + key.codeUnitAt(i));
      hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
      hash ^= hash >> 6;
    }
    return hash.abs() == 0 ? 42 : hash.abs();
  }

  /// Builds a level for [wave] with increasing difficulty.
  static LevelDefinition levelForWave({
    required EndlessModeKind kind,
    required int wave,
    required int seed,
  }) {
    final colors = (4 + (wave ~/ 3)).clamp(4, 6);
    final moves = kind == EndlessModeKind.zen
        ? 999
        : (30 - wave).clamp(10, 30);
    final scoreTarget = 500 + (wave * 250);

    return LevelDefinition(
      id: 'endless_w$wave',
      name: 'Endless Wave $wave',
      seed: seed + wave,
      pieceColorCount: colors,
      moveLimit: moves,
      starThresholds: [scoreTarget, scoreTarget * 2, scoreTarget * 3],
      echoConfig: EchoConfig(delayTurns: 2 + (wave ~/ 5).clamp(0, 2)),
      objectives: [
        if (kind == EndlessModeKind.zen)
          ReachScoreObjective(threshold: scoreTarget)
        else
          ReachScoreObjective(threshold: scoreTarget),
      ],
    );
  }
}
