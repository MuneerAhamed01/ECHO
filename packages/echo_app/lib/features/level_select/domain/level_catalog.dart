/// Bundled MVP level ids in play order.
const kLevelCatalogIds = <String>[
  'level_001',
  'level_002',
  'level_003',
  'level_004',
  'level_005',
  'level_006',
  'level_007',
  'level_008',
  'level_009',
  'level_010',
];

int levelNumberFromId(String levelId) {
  final index = kLevelCatalogIds.indexOf(levelId);
  if (index == -1) {
    throw FormatException('Unknown level id: $levelId');
  }
  return index + 1;
}
