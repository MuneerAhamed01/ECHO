import 'package:echo_app/features/progress/application/save_progress_use_case.dart';
import 'package:echo_app/features/progress/infrastructure/progress_repository.dart';
import 'package:echo_app/infrastructure/storage/in_memory_storage.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('completing level 1 unlocks level 2 and stores best stars', () async {
    final storage = InMemoryStorage();
    await storage.initialize();
    final repository = ProgressRepository(storage);
    final saveProgress = SaveProgressUseCase(repository);

    final updated = await saveProgress(
      levelId: 'level_001',
      stars: 2,
      score: 1200,
    );

    expect(updated.highestUnlockedLevel, 2);
    expect(updated.levels['level_001']?.completed, isTrue);
    expect(updated.levels['level_001']?.stars, 2);
    expect(updated.levels['level_001']?.bestScore, 1200);

    final improved = await saveProgress(
      levelId: 'level_001',
      stars: 3,
      score: 1500,
    );

    expect(improved.levels['level_001']?.stars, 3);
    expect(improved.levels['level_001']?.bestScore, 1500);
  });
}
