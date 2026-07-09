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
