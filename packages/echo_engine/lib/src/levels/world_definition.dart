/// Campaign world metadata (RFC-007).
class WorldDefinition {
  const WorldDefinition({
    required this.id,
    required this.name,
    required this.requiredStarsToUnlock,
    required this.levelIds,
  });

  final String id;
  final String name;
  final int requiredStarsToUnlock;
  final List<String> levelIds;

  factory WorldDefinition.fromJson(Map<String, dynamic> json) {
    final levels = json['levelIds'];
    if (levels is! List) {
      throw const FormatException('levelIds must be an array');
    }
    return WorldDefinition(
      id: json['id'] as String,
      name: json['name'] as String,
      requiredStarsToUnlock: json['requiredStarsToUnlock'] as int? ?? 0,
      levelIds: levels.cast<String>(),
    );
  }
}

/// Parses worlds.json catalog.
class WorldCatalog {
  const WorldCatalog(this.worlds);

  final List<WorldDefinition> worlds;

  factory WorldCatalog.fromJson(Map<String, dynamic> json) {
    final list = json['worlds'];
    if (list is! List) {
      throw const FormatException('worlds must be an array');
    }
    return WorldCatalog([
      for (final item in list)
        WorldDefinition.fromJson(Map<String, dynamic>.from(item as Map)),
    ]);
  }

  WorldDefinition? worldForLevel(String levelId) {
    for (final world in worlds) {
      if (world.levelIds.contains(levelId)) {
        return world;
      }
    }
    return null;
  }
}
