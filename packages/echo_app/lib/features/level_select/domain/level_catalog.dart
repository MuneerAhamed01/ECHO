/// Bundled + campaign level ids (RFC-007: 10 worlds × 10 levels).
final kLevelCatalogIds = <String>[
  for (var i = 1; i <= 100; i++) 'level_${i.toString().padLeft(3, '0')}',
];

int levelNumberFromId(String levelId) {
  final index = kLevelCatalogIds.indexOf(levelId);
  if (index == -1) {
    throw FormatException('Unknown level id: $levelId');
  }
  return index + 1;
}

/// World id for a level number 1–100.
String worldIdForLevelNumber(int levelNumber) {
  final world = ((levelNumber - 1) ~/ 10) + 1;
  return 'world_${world.toString().padLeft(2, '0')}';
}
