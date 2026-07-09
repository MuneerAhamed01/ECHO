import 'package:echo_app/features/progress/domain/game_progress.dart';
import 'package:echo_app/features/progress/domain/level_progress.dart';
import 'package:echo_app/features/progress/infrastructure/progress_repository.dart';
import 'package:echo_app/infrastructure/storage/in_memory_storage.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProgressRepository', () {
    late InMemoryStorage storage;
    late ProgressRepository repository;

    setUp(() async {
      storage = InMemoryStorage();
      await storage.initialize();
      repository = ProgressRepository(storage);
    });

    test('returns default progress when storage is empty', () async {
      final progress = await repository.load();

      expect(progress.highestUnlockedLevel, 1);
      expect(progress.levels, isEmpty);
    });

    test('round-trips saved progress', () async {
      const progress = GameProgress(
        highestUnlockedLevel: 2,
        levels: {
          'level_001': LevelProgress(
            completed: true,
            stars: 2,
            bestScore: 1200,
          ),
        },
      );

      await repository.save(progress);
      final loaded = await repository.load();

      expect(loaded.highestUnlockedLevel, 2);
      expect(loaded.levels['level_001']?.stars, 2);
      expect(loaded.levels['level_001']?.bestScore, 1200);
    });
  });
}
