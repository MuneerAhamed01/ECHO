import 'package:echo_app/features/progress/domain/game_progress.dart';
import 'package:echo_app/features/progress/infrastructure/progress_repository.dart';

/// Loads saved progress from local storage.
class LoadProgressUseCase {
  const LoadProgressUseCase(this._repository);

  final ProgressRepository _repository;

  Future<GameProgress> call() => _repository.load();
}
