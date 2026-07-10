import 'package:echo_app/di/providers.dart';
import 'package:echo_app/features/economy/application/economy_controller.dart';
import 'package:echo_app/features/game/presentation/models/game_view_state.dart';
import 'package:echo_app/features/missions/application/missions_controller.dart';
import 'package:echo_app/features/settings/application/gameplay_settings_controller.dart';
import 'package:echo_app/features/stats/application/lifetime_stats_controller.dart';
import 'package:echo_engine/echo_engine.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Bridges [GameSession] (engine) to Flutter UI state.
class GameController extends AutoDisposeFamilyAsyncNotifier<GameViewState, String> {
  late GameSession _session;
  Coordinate? _selectedCell;
  Set<Coordinate> _echoHighlight = {};
  bool _echoPulse = false;
  bool _hammerMode = false;
  final List<PlayerAction> _replayActions = [];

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

    if (_hammerMode) {
      _hammerMode = false;
      await _submitAction(TapAction(position: tapped));
      return;
    }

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
      final settings = ref.read(gameplaySettingsControllerProvider).valueOrNull;
      if (settings?.moveConfirmation == true) {
        // Second tap already acts as confirmation when adjacent.
      }
      await _submitSwap(from: selected, to: tapped);
      _selectedCell = null;
      return;
    }

    if (!_session.state.board.cellAt(tapped).isEmpty) {
      _selectedCell = tapped;
      _updateState();
    }
  }

  void activateHammerMode() {
    _hammerMode = true;
    _selectedCell = null;
    _updateState();
  }

  Future<void> useShuffle() async {
    await _submitAction(const ShuffleAction());
  }

  Future<void> useExtraMove() async {
    await _submitAction(const ExtraMoveAction());
  }

  Future<void> _submitSwap({
    required Coordinate from,
    required Coordinate to,
  }) async {
    await _submitAction(SwapAction(from: from, to: to));
  }

  Future<void> _submitAction(PlayerAction action) async {
    final boardBefore = _session.state.board;
    _session.apply(action);

    if (_session.events.isEmpty) {
      return;
    }

    _replayActions.add(action);

    final boardAfter = _session.state.board;
    _echoHighlight = coordinatesFromEvents(_session.events);
    _echoPulse = _session.events.any((event) => event is EchoSkipped);

    _updateState(
      clearingCells: findClearedCells(boardBefore, boardAfter),
    );

    await Future<void>.delayed(const Duration(milliseconds: 300));

    if (_session.state.phase == GamePhase.won) {
      final stars = ObjectiveEvaluator.starsForScore(
        _session.state.score,
        _session.level,
      );
      await ref.read(saveProgressUseCaseProvider).call(
            levelId: _session.level.id,
            stars: stars,
            score: _session.state.score,
          );
      await ref.read(economyControllerProvider.notifier).awardLevelClear(
            stars: stars,
            firstClear: true,
          );
      await ref.read(missionsControllerProvider.notifier).onLevelWon(
            echoes: _session.state.echoesTriggered,
            score: _session.state.score,
          );
      await ref.read(lifetimeStatsControllerProvider.notifier).recordWin(
            score: _session.state.score,
            echoes: _session.state.echoesTriggered,
            combo: _session.state.highestComboThisMove,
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
    _hammerMode = false;
    _replayActions.clear();
    _session = GameSession.start(_session.level);
    _updateState();
  }

  ReplayLog? exportReplay() {
    if (_replayActions.isEmpty) {
      return null;
    }
    return ReplayLog.fromSessionEvents(
      levelId: _session.level.id,
      seed: _session.level.seed,
      finalScore: _session.state.score,
      events: _session.events,
      actions: _replayActions,
    );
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
