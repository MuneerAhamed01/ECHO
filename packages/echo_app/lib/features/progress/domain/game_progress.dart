import 'level_progress.dart';

/// Saved game progress for all levels.
class GameProgress {
  const GameProgress({
    this.version = currentVersion,
    this.highestUnlockedLevel = 1,
    this.levels = const {},
  });

  static const storageKey = 'game_progress';
  static const currentVersion = 1;

  final int version;
  final int highestUnlockedLevel;
  final Map<String, LevelProgress> levels;

  GameProgress copyWith({
    int? version,
    int? highestUnlockedLevel,
    Map<String, LevelProgress>? levels,
  }) {
    return GameProgress(
      version: version ?? this.version,
      highestUnlockedLevel: highestUnlockedLevel ?? this.highestUnlockedLevel,
      levels: levels ?? this.levels,
    );
  }

  GameProgress recordLevelWin({
    required String levelId,
    required int levelIndex,
    required int stars,
    required int score,
  }) {
    final existing = levels[levelId] ?? const LevelProgress();
    final updatedLevels = Map<String, LevelProgress>.from(levels);
    updatedLevels[levelId] = existing.copyWith(
      completed: true,
      stars: stars > existing.stars ? stars : existing.stars,
      bestScore: score > existing.bestScore ? score : existing.bestScore,
    );

    final unlocked = levelIndex + 1 > highestUnlockedLevel
        ? levelIndex + 1
        : highestUnlockedLevel;

    return copyWith(
      highestUnlockedLevel: unlocked,
      levels: updatedLevels,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'version': version,
      'highestUnlockedLevel': highestUnlockedLevel,
      'levels': levels.map((key, value) => MapEntry(key, value.toJson())),
    };
  }

  factory GameProgress.fromJson(Map<String, dynamic> json) {
    final rawLevels = json['levels'];
    final levels = <String, LevelProgress>{};
    if (rawLevels is Map) {
      for (final entry in rawLevels.entries) {
        levels[entry.key as String] = LevelProgress.fromJson(
          Map<String, dynamic>.from(entry.value as Map),
        );
      }
    }

    return GameProgress(
      version: json['version'] as int? ?? currentVersion,
      highestUnlockedLevel: json['highestUnlockedLevel'] as int? ?? 1,
      levels: levels,
    );
  }
}
