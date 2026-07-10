import 'package:echo_engine/echo_engine.dart';

/// UI-safe projection of a single board cell.
class CellViewModel {
  const CellViewModel({
    this.color,
    this.isEmpty = true,
    this.pieceKind = PieceKind.normal,
    this.obstacleType,
    this.obstacleHp,
    this.portalPairId,
  });

  final PieceColor? color;
  final bool isEmpty;
  final PieceKind pieceKind;
  final ObstacleType? obstacleType;
  final int? obstacleHp;
  final String? portalPairId;

  factory CellViewModel.fromEngine(Cell cell) {
    return CellViewModel(
      color: cell.piece?.color,
      isEmpty: cell.isEmpty,
      pieceKind: cell.piece?.kind ?? PieceKind.normal,
      obstacleType: cell.obstacle?.type,
      obstacleHp: cell.obstacle?.hitPoints,
      portalPairId: cell.portal?.pairId,
    );
  }
}

/// Pending echo chip for queue panel.
class EchoQueueItemView {
  const EchoQueueItemView({
    required this.triggerAtTurn,
    required this.label,
  });

  final int triggerAtTurn;
  final String label;
}

/// Objective progress for HUD.
class ObjectiveViewModel {
  const ObjectiveViewModel({
    required this.label,
    required this.current,
    required this.target,
    required this.isComplete,
  });

  final String label;
  final int current;
  final int target;
  final bool isComplete;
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
    this.comboStep = 0,
    this.echoesTriggered = 0,
    this.echoQueueItems = const [],
    this.objectives = const [],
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
  final int comboStep;
  final int echoesTriggered;
  final List<EchoQueueItemView> echoQueueItems;
  final List<ObjectiveViewModel> objectives;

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
    int? comboStep,
    int? echoesTriggered,
    List<EchoQueueItemView>? echoQueueItems,
    List<ObjectiveViewModel>? objectives,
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
      comboStep: comboStep ?? this.comboStep,
      echoesTriggered: echoesTriggered ?? this.echoesTriggered,
      echoQueueItems: echoQueueItems ?? this.echoQueueItems,
      objectives: objectives ?? this.objectives,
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
    final progress = ObjectiveEvaluator.progressList(
      session.state,
      session.level,
    );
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
      comboStep: session.state.highestComboThisMove,
      echoesTriggered: session.state.echoesTriggered,
      echoQueueItems: [
        for (final echo in session.state.echoQueue.pending)
          EchoQueueItemView(
            triggerAtTurn: echo.triggerAtTurn,
            label: _echoLabel(echo.action),
          ),
      ],
      objectives: [
        for (final p in progress)
          ObjectiveViewModel(
            label: _objectiveLabel(p.objective),
            current: p.current,
            target: p.target,
            isComplete: p.isComplete,
          ),
      ],
    );
  }
}

String _echoLabel(PlayerAction action) {
  return switch (action) {
    SwapAction(:final from, :final to) =>
      'Swap (${from.row},${from.col})↔(${to.row},${to.col})',
    TapAction(:final position) =>
      'Tap (${position.row},${position.col})',
    ShuffleAction() => 'Shuffle',
    ExtraMoveAction() => 'Extra move',
  };
}

String _objectiveLabel(LevelObjective objective) {
  return switch (objective) {
    ReachScoreObjective(:final threshold) => 'Score $threshold',
    CollectColorObjective(:final color, :final count) =>
      'Collect $count ${color.name}',
    ClearObstacleObjective(:final obstacleType, :final count) =>
      'Clear $count $obstacleType',
    TriggerEchoesObjective(:final count) => 'Trigger $count echoes',
    SurviveTurnsObjective(:final turns) => 'Survive $turns turns',
  };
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
