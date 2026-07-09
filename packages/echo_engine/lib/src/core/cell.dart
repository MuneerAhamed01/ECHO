import 'piece.dart';

/// A board cell that may hold a piece or be empty.
class Cell {
  const Cell({this.piece});

  final Piece? piece;

  bool get isEmpty => piece == null;

  bool get isOccupied => piece != null;

  Cell withPiece(Piece? piece) => Cell(piece: piece);

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Cell && piece == other.piece;

  @override
  int get hashCode => piece.hashCode;

  @override
  String toString() => isEmpty ? 'Cell(empty)' : 'Cell($piece)';
}
