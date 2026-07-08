/// Grid coordinate on the game board.
class Coordinate {
  const Coordinate({required this.row, required this.col});

  final int row;
  final int col;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Coordinate && row == other.row && col == other.col;

  @override
  int get hashCode => Object.hash(row, col);

  @override
  String toString() => 'Coordinate($row, $col)';
}
