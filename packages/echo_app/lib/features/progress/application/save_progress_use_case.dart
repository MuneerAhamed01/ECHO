import 'package:echo_app/features/progress/domain/game_progress.dart';
import 'package:echo_app/features/progress/domain/level_index.dart';
import 'package:echo_app/features/progress/infrastructure/progress_repository.dart';

/// Persists level completion, stars, and unlock state.
class SaveProgressUseCase {
  const SaveProgressUseCase(this._repository);

  final ProgressRepository _repository;

  Future<GameProgress> call({
    required String levelId,
    required int stars,
    required int score,
  }) async {
    final current = await _repository.load();
    final updated = current.recordLevelWin(
      levelId: levelId,
      levelIndex: levelIndexFromId(levelId),
      stars: stars,
      score: score,
    );
    await _repository.save(updated);
    return updated;
  }
}
