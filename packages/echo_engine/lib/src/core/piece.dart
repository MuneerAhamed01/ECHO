import 'piece_color.dart';

/// A single candy piece on the board.
class Piece {
  const Piece({required this.color});

  final PieceColor color;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Piece && color == other.color;

  @override
  int get hashCode => color.hashCode;

  @override
  String toString() => 'Piece($color)';
}
