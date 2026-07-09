import 'package:echo_engine/echo_engine.dart';

/// UI-safe projection of a single board cell.
class CellViewModel {
  const CellViewModel({
    this.color,
    this.isEmpty = true,
  });

  final PieceColor? color;
  final bool isEmpty;

  factory CellViewModel.fromEngine(Cell cell) {
    return CellViewModel(
      color: cell.piece?.color,
      isEmpty: cell.isEmpty,
    );
  }
}

/// UI projection of engine state for the game screen.
class GameViewState {
  const GameViewState({
    required this.turn,
    required this.pendingEchoCount,
    required this.lastEvents,
    required this.score,
    required this.movesRemaining,
    required this.phase,
    required this.levelName,
    required this.levelId,
    required this.rows,
    required this.cols,
    required this.cells,
    required this.starThresholds,
    this.selectedCell,
    this.echoHighlightCells = const {},
    this.clearingCells = const {},
    this.isEchoPulse = false,
  });

  final int turn;
  final int pendingEchoCount;
  final List<EngineEvent> lastEvents;
  final int score;
  final int movesRemaining;
  final GamePhase phase;
  final String levelName;
  final String levelId;
  final int rows;
  final int cols;
  final List<List<CellViewModel>> cells;
  final List<int> starThresholds;
  final Coordinate? selectedCell;
  final Set<Coordinate> echoHighlightCells;
  final Set<Coordinate> clearingCells;
  final bool isEchoPulse;

  bool get isPlaying => phase == GamePhase.playing;

  GameViewState copyWith({
    int? turn,
    int? pendingEchoCount,
    List<EngineEvent>? lastEvents,
    int? score,
    int? movesRemaining,
    GamePhase? phase,
    String? levelName,
    String? levelId,
    int? rows,
    int? cols,
    List<List<CellViewModel>>? cells,
    List<int>? starThresholds,
    Coordinate? selectedCell,
    bool clearSelection = false,
    Set<Coordinate>? echoHighlightCells,
    Set<Coordinate>? clearingCells,
    bool? isEchoPulse,
  }) {
    return GameViewState(
      turn: turn ?? this.turn,
      pendingEchoCount: pendingEchoCount ?? this.pendingEchoCount,
      lastEvents: lastEvents ?? this.lastEvents,
      score: score ?? this.score,
      movesRemaining: movesRemaining ?? this.movesRemaining,
      phase: phase ?? this.phase,
      levelName: levelName ?? this.levelName,
      levelId: levelId ?? this.levelId,
      rows: rows ?? this.rows,
      cols: cols ?? this.cols,
      cells: cells ?? this.cells,
      starThresholds: starThresholds ?? this.starThresholds,
      selectedCell: clearSelection ? null : (selectedCell ?? this.selectedCell),
      echoHighlightCells: echoHighlightCells ?? this.echoHighlightCells,
      clearingCells: clearingCells ?? this.clearingCells,
      isEchoPulse: isEchoPulse ?? this.isEchoPulse,
    );
  }

  factory GameViewState.fromSession(
    GameSession session, {
    Coordinate? selectedCell,
    Set<Coordinate> echoHighlightCells = const {},
    Set<Coordinate> clearingCells = const {},
    bool isEchoPulse = false,
  }) {
    final board = session.state.board;
    return GameViewState(
      turn: session.state.turn,
      pendingEchoCount: session.state.echoQueue.pending.length,
      lastEvents: List.of(session.events),
      score: session.state.score,
      movesRemaining: session.state.movesRemaining,
      phase: session.state.phase,
      levelName: session.level.name,
      levelId: session.level.id,
      rows: board.rows,
      cols: board.cols,
      cells: [
        for (var row = 0; row < board.rows; row++)
          [
            for (var col = 0; col < board.cols; col++)
              CellViewModel.fromEngine(
                board.cellAt(Coordinate(row: row, col: col)),
              ),
          ],
      ],
      starThresholds: List.of(session.level.starThresholds),
      selectedCell: selectedCell,
      echoHighlightCells: echoHighlightCells,
      clearingCells: clearingCells,
      isEchoPulse: isEchoPulse,
    );
  }
}

Set<Coordinate> coordinatesFromEvents(List<EngineEvent> events) {
  final coordinates = <Coordinate>{};
  for (final event in events) {
    if (event is EchoTriggered && event.action is SwapAction) {
      final swap = event.action as SwapAction;
      coordinates
        ..add(swap.from)
        ..add(swap.to);
    }
  }
  return coordinates;
}

Set<Coordinate> findClearedCells(Board before, Board after) {
  final cleared = <Coordinate>{};
  for (final coordinate in before.allCoordinates()) {
    if (before.cellAt(coordinate).isOccupied &&
        after.cellAt(coordinate).isEmpty) {
      cleared.add(coordinate);
    }
  }
  return cleared;
}
