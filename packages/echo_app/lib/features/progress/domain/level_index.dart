/// Parses `level_001` style IDs into a 1-based level index.
int levelIndexFromId(String levelId) {
  final match = RegExp(r'^level_(\d+)$').firstMatch(levelId);
  if (match == null) {
    throw FormatException('Invalid level id: $levelId');
  }
  return int.parse(match.group(1)!);
}
