import 'dart:convert';

import 'package:echo_app/features/progress/domain/game_progress.dart';
import 'package:echo_app/infrastructure/storage/storage_port.dart';

/// Reads and writes [GameProgress] via [StoragePort].
class ProgressRepository {
  ProgressRepository(this._storage);

  final StoragePort _storage;

  Future<GameProgress> load() async {
    final raw = _storage.readString(GameProgress.storageKey);
    if (raw == null || raw.isEmpty) {
      return const GameProgress();
    }

    final json = jsonDecode(raw);
    if (json is! Map<String, dynamic>) {
      return const GameProgress();
    }

    final progress = GameProgress.fromJson(json);
    if (progress.version != GameProgress.currentVersion) {
      return const GameProgress();
    }

    return progress;
  }

  Future<void> save(GameProgress progress) async {
    await _storage.writeString(
      GameProgress.storageKey,
      jsonEncode(progress.toJson()),
    );
  }
}
