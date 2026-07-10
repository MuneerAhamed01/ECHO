import 'package:echo_engine/echo_engine.dart';
import 'package:test/test.dart';

void main() {
  group('combo scoring', () {
    test('comboMultiplierForStep follows MR-001 formula', () {
      expect(comboMultiplierForStep(1), 1.0);
      expect(comboMultiplierForStep(2), 1.25);
      expect(comboMultiplierForStep(3), 1.5);
      expect(comboMultiplierForStep(9), 3.0);
      expect(comboMultiplierForStep(20), 3.0);
    });

    test('scoreForMatchWithCombo multiplies base score', () {
      expect(scoreForMatchWithCombo(3, 1), 100);
      expect(scoreForMatchWithCombo(3, 2), 125);
    });
  });

  group('DailyChallengeSeed', () {
    test('same UTC date yields same seed', () {
      final a = DailyChallengeSeed.fromUtcDate(DateTime.utc(2026, 7, 10));
      final b = DailyChallengeSeed.fromUtcDate(DateTime.utc(2026, 7, 10, 23));
      expect(a, b);
    });

    test('different dates yield different seeds', () {
      final a = DailyChallengeSeed.fromUtcDate(DateTime.utc(2026, 7, 10));
      final b = DailyChallengeSeed.fromUtcDate(DateTime.utc(2026, 7, 11));
      expect(a, isNot(b));
    });
  });

  group('ReplayLog', () {
    test('round-trips JSON', () {
      final log = ReplayLog(
        levelId: '1',
        seed: 42,
        finalScore: 1000,
        entries: [
          ReplayEntry(
            turn: 0,
            action: const SwapAction(
              from: Coordinate(row: 0, col: 0),
              to: Coordinate(row: 0, col: 1),
            ),
            eventTypes: const ['ActionApplied', 'ScoreAwarded'],
          ),
        ],
      );
      final restored = ReplayLog.fromJsonString(log.toJsonString());
      expect(restored.levelId, '1');
      expect(restored.finalScore, 1000);
      expect(restored.entries, hasLength(1));
      expect(restored.entries.first.action, isA<SwapAction>());
    });
  });

  group('EndlessMode', () {
    test('levelForWave increases difficulty', () {
      final w1 = EndlessMode.levelForWave(
        kind: EndlessModeKind.endless,
        wave: 1,
        seed: 1,
      );
      final w10 = EndlessMode.levelForWave(
        kind: EndlessModeKind.endless,
        wave: 10,
        seed: 1,
      );
      expect(w10.pieceColorCount, greaterThanOrEqualTo(w1.pieceColorCount));
    });
  });

  group('Ice obstacle', () {
    test('damaged ice clears after last hit', () {
      const ice = IceObstacle(hitPoints: 1);
      expect(ice.damaged(), isNull);
      const thick = IceObstacle(hitPoints: 2);
      expect(thick.damaged()?.hitPoints, 1);
    });
  });

  group('multi-objective', () {
    test('all required objectives must complete', () {
      final level = LevelDefinition(
        id: 't',
        name: 't',
        starThresholds: const [100, 200, 300],
        objectives: const [
          ReachScoreObjective(threshold: 100),
          TriggerEchoesObjective(count: 2),
        ],
      );
      final incomplete = GameState(
        levelId: 't',
        turn: 1,
        echoQueue: const EchoQueue(),
        echoConfig: EchoConfig.defaultConfig,
        board: Board.empty(rows: 3, cols: 3),
        score: 150,
        movesRemaining: 5,
        phase: GamePhase.playing,
        echoesTriggered: 0,
      );
      expect(ObjectiveEvaluator.areAllRequiredComplete(incomplete, level), isFalse);

      final complete = incomplete.copyWith(echoesTriggered: 2);
      expect(ObjectiveEvaluator.areAllRequiredComplete(complete, level), isTrue);
    });
  });
}
