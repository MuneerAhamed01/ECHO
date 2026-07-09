import 'package:echo_engine/echo_engine.dart';
import 'package:test/test.dart';

void main() {
  group('Board', () {
    late Board board;

    setUp(() {
      board = Board.fromCells(
        rows: 3,
        cols: 3,
        cells: [
          [
            Cell(piece: Piece(color: PieceColor.red)),
            const Cell(),
            Cell(piece: Piece(color: PieceColor.blue)),
          ],
          List.filled(3, const Cell()),
          [
            Cell(piece: Piece(color: PieceColor.green)),
            const Cell(),
            Cell(piece: Piece(color: PieceColor.yellow)),
          ],
        ],
      );
    });

    test('empty creates board with all empty cells', () {
      final empty = Board.empty(rows: 2, cols: 3);

      expect(empty.rows, 2);
      expect(empty.cols, 3);
      expect(
        empty.allCoordinates().every((coordinate) => empty.cellAt(coordinate).isEmpty),
        isTrue,
      );
    });

    test('isInBounds handles edge cases', () {
      expect(board.isInBounds(const Coordinate(row: 0, col: 0)), isTrue);
      expect(board.isInBounds(const Coordinate(row: 2, col: 2)), isTrue);
      expect(board.isInBounds(const Coordinate(row: -1, col: 0)), isFalse);
      expect(board.isInBounds(const Coordinate(row: 0, col: 3)), isFalse);
      expect(board.isInBounds(const Coordinate(row: 3, col: 0)), isFalse);
    });

    test('areAdjacent allows orthogonal neighbors only', () {
      const center = Coordinate(row: 1, col: 1);

      expect(board.areAdjacent(center, const Coordinate(row: 0, col: 1)), isTrue);
      expect(board.areAdjacent(center, const Coordinate(row: 1, col: 2)), isTrue);
      expect(board.areAdjacent(center, const Coordinate(row: 0, col: 0)), isFalse);
      expect(
        board.areAdjacent(
          const Coordinate(row: 0, col: 0),
          const Coordinate(row: 2, col: 2),
        ),
        isFalse,
      );
    });

    test('areAdjacent returns false for out of bounds coordinates', () {
      expect(
        board.areAdjacent(
          const Coordinate(row: 0, col: 0),
          const Coordinate(row: -1, col: 0),
        ),
        isFalse,
      );
    });

    test('withCell returns new board and leaves original unchanged', () {
      const position = Coordinate(row: 0, col: 1);
      final updated = board.withCell(
        position,
        Cell(piece: Piece(color: PieceColor.purple)),
      );

      expect(board.cellAt(position).isEmpty, isTrue);
      expect(updated.cellAt(position).piece?.color, PieceColor.purple);
      expect(identical(board, updated), isFalse);
    });

    test('withSwapped exchanges cells', () {
      const a = Coordinate(row: 0, col: 0);
      const b = Coordinate(row: 2, col: 2);

      final swapped = board.withSwapped(a, b);

      expect(swapped.cellAt(a).piece?.color, PieceColor.yellow);
      expect(swapped.cellAt(b).piece?.color, PieceColor.red);
      expect(board.cellAt(a).piece?.color, PieceColor.red);
      expect(board.cellAt(b).piece?.color, PieceColor.yellow);
    });

    test('allCoordinates returns every board position', () {
      expect(board.allCoordinates(), hasLength(9));
    });

    test('cellAt throws for out of bounds coordinate', () {
      expect(
        () => board.cellAt(const Coordinate(row: 5, col: 5)),
        throwsRangeError,
      );
    });
  });

  group('GameSession board initialization', () {
    test('start creates seeded board from level dimensions', () {
      final session = GameSession.start(
        const LevelDefinition(
          id: 'level-1',
          name: 'Tutorial',
          rows: 7,
          cols: 6,
          moveLimit: 30,
          seed: 42,
        ),
      );

      expect(session.state.board.rows, 7);
      expect(session.state.board.cols, 6);
      expect(session.state.score, 0);
      expect(session.state.movesRemaining, 30);
      expect(session.state.phase, GamePhase.playing);
      expect(
        session.state.board
            .allCoordinates()
            .every((coordinate) => session.state.board.cellAt(coordinate).isOccupied),
        isTrue,
      );
    });
  });
}
