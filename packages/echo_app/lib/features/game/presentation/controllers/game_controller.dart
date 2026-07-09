import 'package:echo_app/di/providers.dart';
import 'package:echo_app/features/game/presentation/models/game_view_state.dart';
import 'package:echo_engine/echo_engine.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Bridges [GameSession] (engine) to Flutter UI state.
class GameController extends AutoDisposeFamilyAsyncNotifier<GameViewState, String> {
  late GameSession _session;
  Coordinate? _selectedCell;
  Set<Coordinate> _echoHighlight = {};
  bool _echoPulse = false;

  @override
  Future<GameViewState> build(String levelId) async {
    final level = await ref.read(levelAssetRepositoryProvider).load(levelId);
    _session = GameSession.start(level);
    ref.onDispose(_session.clearEvents);
    return _projectState();
  }

  Future<void> onCellTap(int row, int col) async {
    if (!_session.state.phase.isPlaying) {
      return;
    }

    final tapped = Coordinate(row: row, col: col);
    final selected = _selectedCell;

    if (selected == null) {
      if (!_session.state.board.cellAt(tapped).isEmpty) {
        _selectedCell = tapped;
        _updateState();
      }
      return;
    }

    if (selected == tapped) {
      _selectedCell = null;
      _updateState();
      return;
    }

    if (_session.state.board.areAdjacent(selected, tapped)) {
      await _submitSwap(from: selected, to: tapped);
      _selectedCell = null;
      return;
    }

    if (!_session.state.board.cellAt(tapped).isEmpty) {
      _selectedCell = tapped;
      _updateState();
    }
  }

  Future<void> _submitSwap({
    required Coordinate from,
    required Coordinate to,
  }) async {
    final boardBefore = _session.state.board;
    _session.apply(SwapAction(from: from, to: to));

    if (_session.events.isEmpty) {
      return;
    }

    final boardAfter = _session.state.board;
    _echoHighlight = coordinatesFromEvents(_session.events);
    _echoPulse = _session.events.any((event) => event is EchoSkipped);

    _updateState(
      clearingCells: findClearedCells(boardBefore, boardAfter),
    );

    await Future<void>.delayed(const Duration(milliseconds: 300));

    if (_session.state.phase == GamePhase.won) {
      await ref.read(saveProgressUseCaseProvider).call(
            levelId: _session.level.id,
            stars: ObjectiveEvaluator.starsForScore(
              _session.state.score,
              _session.level,
            ),
            score: _session.state.score,
          );
    }

    _session.clearEvents();
    _echoHighlight = {};
    _echoPulse = false;
    _updateState();
  }

  Future<void> retryLevel() async {
    _selectedCell = null;
    _echoHighlight = {};
    _echoPulse = false;
    _session = GameSession.start(_session.level);
    _updateState();
  }

  void _updateState({
    Set<Coordinate>? clearingCells,
  }) {
    state = AsyncData(
      GameViewState.fromSession(
        _session,
        selectedCell: _selectedCell,
        echoHighlightCells: _echoHighlight,
        clearingCells: clearingCells ?? const {},
        isEchoPulse: _echoPulse,
      ),
    );
  }

  GameViewState _projectState() {
    return GameViewState.fromSession(
      _session,
      selectedCell: _selectedCell,
      echoHighlightCells: _echoHighlight,
      isEchoPulse: _echoPulse,
    );
  }
}

extension on GamePhase {
  bool get isPlaying => this == GamePhase.playing;
}

final gameControllerProvider = AutoDisposeAsyncNotifierProviderFamily<
    GameController, GameViewState, String>(GameController.new);
