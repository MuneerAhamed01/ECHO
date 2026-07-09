import 'package:echo_engine/echo_engine.dart';
import 'package:test/test.dart';

bool boardHasMatches(Board board) {
  for (var row = 0; row < board.rows; row++) {
    var runColor = board.cellAt(Coordinate(row: row, col: 0)).piece?.color;
    var runLength = runColor == null ? 0 : 1;

    for (var col = 1; col < board.cols; col++) {
      final color = board.cellAt(Coordinate(row: row, col: col)).piece?.color;
      if (color != null && color == runColor) {
        runLength++;
      } else {
        if (runLength >= 3) {
          return true;
        }
        runColor = color;
        runLength = color == null ? 0 : 1;
      }
    }

    if (runLength >= 3) {
      return true;
    }
  }

  for (var col = 0; col < board.cols; col++) {
    var runColor = board.cellAt(Coordinate(row: 0, col: col)).piece?.color;
    var runLength = runColor == null ? 0 : 1;

    for (var row = 1; row < board.rows; row++) {
      final color = board.cellAt(Coordinate(row: row, col: col)).piece?.color;
      if (color != null && color == runColor) {
        runLength++;
      } else {
        if (runLength >= 3) {
          return true;
        }
        runColor = color;
        runLength = color == null ? 0 : 1;
      }
    }

    if (runLength >= 3) {
      return true;
    }
  }

  return false;
}

void main() {
  group('SeededRandom', () {
    test('same seed produces identical nextInt sequence', () {
      final a = SeededRandom(42);
      final b = SeededRandom(42);

      expect(
        List.generate(10, (_) => a.nextInt(100)),
        List.generate(10, (_) => b.nextInt(100)),
      );
    });
  });

  group('BoardGenerator', () {
    test('generateInitial has no matches of 3+', () {
      final generator = BoardGenerator(SeededRandom(7));

      for (final size in [7, 8, 9]) {
        final board = generator.generateInitial(
          rows: size,
          cols: size,
          colors: kDefaultPieceColors,
        );

        expect(boardHasMatches(board), isFalse);
        expect(
          board.allCoordinates().every(
            (coordinate) => board.cellAt(coordinate).isOccupied,
          ),
          isTrue,
        );
      }
    });

    test('two generators with same seed produce identical boards', () {
      final first = BoardGenerator(SeededRandom(42));
      final second = BoardGenerator(SeededRandom(42));

      final boardA = first.generateInitial(
        rows: 8,
        cols: 8,
        colors: kDefaultPieceColors,
      );
      final boardB = second.generateInitial(
        rows: 8,
        cols: 8,
        colors: kDefaultPieceColors,
      );

      for (final coordinate in boardA.allCoordinates()) {
        expect(
          boardA.cellAt(coordinate).piece?.color,
          boardB.cellAt(coordinate).piece?.color,
        );
      }
    });

    test('refill fills empty cells top-to-bottom left-to-right', () {
      final generator = BoardGenerator(SeededRandom(1));
      final board = Board.fromCells(
        rows: 2,
        cols: 2,
        cells: [
          [const Cell(), const Cell()],
          [const Cell(), Cell(piece: Piece(color: PieceColor.red))],
        ],
      );

      final refilled = generator.refill(board, kDefaultPieceColors);

      expect(refilled.cellAt(const Coordinate(row: 0, col: 0)).isOccupied, isTrue);
      expect(refilled.cellAt(const Coordinate(row: 0, col: 1)).isOccupied, isTrue);
      expect(refilled.cellAt(const Coordinate(row: 1, col: 0)).isOccupied, isTrue);
      expect(
        refilled.cellAt(const Coordinate(row: 1, col: 1)).piece?.color,
        PieceColor.red,
      );
    });

    test('same seed and refill calls produce identical boards', () {
      Board runRefills(BoardGenerator generator) {
        var board = Board.empty(rows: 4, cols: 4);
        for (var i = 0; i < 100; i++) {
          board = generator.refill(board, kDefaultPieceColors);
          board = board.withCell(
            Coordinate(row: i % 4, col: (i * 2) % 4),
            const Cell(),
          );
        }
        return board;
      }

      final first = runRefills(BoardGenerator(SeededRandom(99)));
      final second = runRefills(BoardGenerator(SeededRandom(99)));

      for (final coordinate in first.allCoordinates()) {
        expect(
          first.cellAt(coordinate).piece?.color,
          second.cellAt(coordinate).piece?.color,
        );
      }
    });
  });

  group('GameSession seeded board', () {
    test('start creates deterministic filled board from level seed', () {
      const level = LevelDefinition(
        id: 'level-1',
        name: 'Tutorial',
        rows: 7,
        cols: 6,
        moveLimit: 30,
        seed: 42,
      );

      final first = GameSession.start(level);
      final second = GameSession.start(level);

      expect(boardHasMatches(first.state.board), isFalse);
      expect(
        first.state.board.allCoordinates().every(
          (coordinate) => first.state.board.cellAt(coordinate).isOccupied,
        ),
        isTrue,
      );

      for (final coordinate in first.state.board.allCoordinates()) {
        expect(
          first.state.board.cellAt(coordinate).piece?.color,
          second.state.board.cellAt(coordinate).piece?.color,
        );
      }
    });
  });
}
