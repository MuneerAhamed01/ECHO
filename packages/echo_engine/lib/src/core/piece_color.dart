/// Candy colors on the match-3 board.
enum PieceColor {
  red,
  blue,
  green,
  yellow,
  purple,
  orange,
}

/// MVP uses five colors; [orange] is available for harder levels.
const kDefaultPieceColors = <PieceColor>{
  PieceColor.red,
  PieceColor.blue,
  PieceColor.green,
  PieceColor.yellow,
  PieceColor.purple,
};

const kOrderedPieceColors = <PieceColor>[
  PieceColor.red,
  PieceColor.blue,
  PieceColor.green,
  PieceColor.yellow,
  PieceColor.purple,
  PieceColor.orange,
];

/// Returns the first [count] piece colors for level configuration.
Set<PieceColor> pieceColorsForCount(int count) {
  if (count <= 0 || count > kOrderedPieceColors.length) {
    throw ArgumentError.value(count, 'count', 'Must be between 1 and 6');
  }

  return kOrderedPieceColors.take(count).toSet();
}
