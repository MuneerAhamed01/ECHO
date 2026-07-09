import 'package:echo_engine/echo_engine.dart';
import 'package:test/test.dart';

void main() {
  group('LevelLoader', () {
    const loader = LevelLoader();

    test('parses valid level JSON', () {
      const json = '''
{
  "schemaVersion": 1,
  "id": "level_001",
  "name": "First Echo",
  "grid": { "rows": 8, "cols": 8 },
  "pieceColors": 5,
  "echoDelayTurns": 3,
  "moveLimit": 25,
  "starThresholds": [1000, 2000, 3000],
  "seed": 42,
  "initialBoard": null
}
''';

      final level = loader.fromJsonString(json);

      expect(level.id, 'level_001');
      expect(level.rows, 8);
      expect(level.cols, 8);
      expect(level.starThresholds, [1000, 2000, 3000]);
      expect(level.echoConfig.delayTurns, 3);
    });

    test('rejects descending star thresholds', () {
      const json = '''
{
  "schemaVersion": 1,
  "id": "level_bad",
  "name": "Bad",
  "grid": { "rows": 8, "cols": 8 },
  "pieceColors": 5,
  "echoDelayTurns": 3,
  "moveLimit": 25,
  "starThresholds": [3000, 2000, 1000],
  "seed": 42,
  "initialBoard": null
}
''';

      expect(() => loader.fromJsonString(json), throwsFormatException);
    });
  });

  group('ObjectiveEvaluator', () {
    const level = LevelDefinition(
      id: 'level_001',
      name: 'Test',
      starThresholds: [1000, 2000, 3000],
      moveLimit: 10,
    );

    test('returns won when score reaches one-star threshold', () {
      expect(
        ObjectiveEvaluator.evaluateAfterPlayerMove(
          score: 1000,
          movesRemaining: 5,
          level: level,
        ),
        GamePhase.won,
      );
    });

    test('returns lost when moves are exhausted below threshold', () {
      expect(
        ObjectiveEvaluator.evaluateAfterPlayerMove(
          score: 500,
          movesRemaining: 0,
          level: level,
        ),
        GamePhase.lost,
      );
    });

    test('starsForScore returns 0 to 3', () {
      expect(ObjectiveEvaluator.starsForScore(500, level), 0);
      expect(ObjectiveEvaluator.starsForScore(1000, level), 1);
      expect(ObjectiveEvaluator.starsForScore(2500, level), 2);
      expect(ObjectiveEvaluator.starsForScore(4000, level), 3);
    });
  });
}
