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

/// Row 0: swap (0,2) with (0,3) creates three reds.
Board boardForMatchTests() {
  return boardFromColors([
    [
      PieceColor.red,
      PieceColor.red,
      PieceColor.green,
      PieceColor.red,
    ],
    [
      PieceColor.yellow,
      PieceColor.purple,
      PieceColor.orange,
      PieceColor.blue,
    ],
    [
      PieceColor.blue,
      PieceColor.yellow,
      PieceColor.purple,
      PieceColor.orange,
    ],
    [
      PieceColor.green,
      PieceColor.blue,
      PieceColor.yellow,
      PieceColor.purple,
    ],
  ]);
}

/// Valid swap on [boardForMatchTests] that creates a horizontal match.
SwapAction validMatchSwap() => swap(0, 2, 0, 3);

/// Finds a refill seed where echo replay of [validMatchSwap] still clears a match.
int seedWhereEchoTriggers({int maxSeed = 500}) {
  for (var seed = 1; seed <= maxSeed; seed++) {
    final session = GameSession.start(
      levelWithBoard(
        board: boardForMatchTests(),
        delayTurns: 1,
        seed: seed,
      ),
    );
    session.apply(validMatchSwap());
    if (session.events.any((e) => e is EchoTriggered)) {
      return seed;
    }
  }

  throw StateError('No seed found where echo replay creates a match');
}

LevelDefinition levelForEchoTests({
  int delayTurns = 1,
  int moveLimit = 20,
  int? seed,
}) {
  return levelWithBoard(
    board: boardForMatchTests(),
    delayTurns: delayTurns,
    moveLimit: moveLimit,
    seed: seed ?? seedWhereEchoTriggers(),
  );
}

LevelDefinition levelWithBoard({
  required Board board,
  int delayTurns = 2,
  int moveLimit = 20,
  int seed = 1,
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
    seed: seed,
  );
}

SwapAction swap(int fromRow, int fromCol, int toRow, int toCol) {
  return SwapAction(
    from: Coordinate(row: fromRow, col: fromCol),
    to: Coordinate(row: toRow, col: toCol),
  );
}
