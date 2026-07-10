import 'piece_color.dart';

/// Kind of special tile (RFC-006). Normal is default candy.
enum PieceKind {
  normal,
  lineRow,
  lineCol,
  bomb,
  rainbow,
  cross,
}

/// A single candy piece on the board.
class Piece {
  const Piece({
    required this.color,
    this.kind = PieceKind.normal,
  });

  final PieceColor color;
  final PieceKind kind;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Piece && color == other.color && kind == other.kind;

  @override
  int get hashCode => Object.hash(color, kind);

  @override
  String toString() => 'Piece($color, $kind)';
}
