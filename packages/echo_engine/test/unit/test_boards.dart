import 'package:echo_engine/echo_engine.dart';

Board boardFromColors(List<List<PieceColor?>> colors) {
  return Board.fromCells(
    rows: colors.length,
    cols: colors.first.length,
    cells: [
      for (final row in colors)
        [
          for (final color in row)
            color == null
                ? const Cell()
                : Cell(piece: Piece(color: color)),
        ],
    ],
  );
}

LevelDefinition levelWithBoard({
  required Board board,
  int delayTurns = 2,
  int moveLimit = 20,
  List<int> starThresholds = const [10000, 20000, 30000],
}) {
  return LevelDefinition(
    id: 'test-level',
    name: 'Test Level',
    rows: board.rows,
    cols: board.cols,
    moveLimit: moveLimit,
    echoConfig: EchoConfig(delayTurns: delayTurns),
    starThresholds: starThresholds,
    initialBoard: board,
    seed: 1,
  );
}

SwapAction swap(int fromRow, int fromCol, int toRow, int toCol) {
  return SwapAction(
    from: Coordinate(row: fromRow, col: fromCol),
    to: Coordinate(row: toRow, col: toCol),
  );
}
