/// Per-level completion data.
class LevelProgress {
  const LevelProgress({
    this.completed = false,
    this.stars = 0,
    this.bestScore = 0,
  });

  final bool completed;
  final int stars;
  final int bestScore;

  LevelProgress copyWith({
    bool? completed,
    int? stars,
    int? bestScore,
  }) {
    return LevelProgress(
      completed: completed ?? this.completed,
      stars: stars ?? this.stars,
      bestScore: bestScore ?? this.bestScore,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'completed': completed,
      'stars': stars,
      'bestScore': bestScore,
    };
  }

  factory LevelProgress.fromJson(Map<String, dynamic> json) {
    return LevelProgress(
      completed: json['completed'] as bool? ?? false,
      stars: json['stars'] as int? ?? 0,
      bestScore: json['bestScore'] as int? ?? 0,
    );
  }
}
