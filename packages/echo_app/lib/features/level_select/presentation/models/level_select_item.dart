/// View model for a tile on the level select grid.
class LevelSelectItem {
  const LevelSelectItem({
    required this.id,
    required this.name,
    required this.levelNumber,
    required this.isLocked,
    required this.stars,
  });

  final String id;
  final String name;
  final int levelNumber;
  final bool isLocked;
  final int stars;
}
