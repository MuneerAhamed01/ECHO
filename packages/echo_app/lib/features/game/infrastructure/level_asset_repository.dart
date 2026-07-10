import 'package:echo_engine/echo_engine.dart';

/// Loads level definitions from bundled JSON, with procedural fallback for
/// campaign stubs (RFC-007 staged content).
class LevelAssetRepository {
  LevelAssetRepository(this._readAsset);

  final Future<String> Function(String path) _readAsset;

  final _loader = const LevelLoader();

  Future<LevelDefinition> load(String levelId) async {
    try {
      final json = await _readAsset('assets/levels/$levelId.json');
      return _loader.fromJsonString(json);
    } catch (_) {
      return _proceduralLevel(levelId);
    }
  }

  LevelDefinition _proceduralLevel(String levelId) {
    if (levelId.startsWith('daily_')) {
      final seed = int.tryParse(levelId.replaceFirst('daily_', '')) ?? 42;
      return LevelDefinition(
        id: levelId,
        name: 'Daily Challenge',
        seed: seed,
        moveLimit: 25,
        starThresholds: const [1200, 2400, 3600],
        echoConfig: const EchoConfig(delayTurns: 3),
        objectives: const [ReachScoreObjective(threshold: 1200)],
      );
    }
    if (levelId.startsWith('endless_')) {
      final parts = levelId.split('_');
      final wave = int.tryParse(parts.length > 1 ? parts[1] : '1') ?? 1;
      final seed = int.tryParse(parts.length > 2 ? parts[2] : '1') ?? 1;
      return EndlessMode.levelForWave(
        kind: EndlessModeKind.endless,
        wave: wave,
        seed: seed,
      );
    }

    final number = int.tryParse(levelId.replaceAll(RegExp(r'[^0-9]'), '')) ?? 1;
    final world = ((number - 1) ~/ 10) + 1;
    final indexInWorld = ((number - 1) % 10) + 1;
    final scoreTarget = 800 + (number * 50);

    return LevelDefinition(
      id: levelId,
      name: 'World $world — Level $indexInWorld',
      rows: 8,
      cols: 8,
      pieceColorCount: (4 + (world ~/ 3)).clamp(4, 6),
      moveLimit: (30 - world).clamp(15, 30),
      seed: 1000 + number,
      starThresholds: [scoreTarget, scoreTarget * 2, scoreTarget * 3],
      echoConfig: EchoConfig(delayTurns: 2 + (world ~/ 4).clamp(0, 2)),
      objectives: [
        ReachScoreObjective(threshold: scoreTarget),
        if (world >= 2) TriggerEchoesObjective(count: 1 + (indexInWorld ~/ 3)),
      ],
    );
  }
}
