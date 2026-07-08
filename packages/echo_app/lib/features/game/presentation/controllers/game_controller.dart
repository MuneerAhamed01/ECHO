import 'package:echo_engine/echo_engine.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// UI projection of engine state for the game screen.
class GameViewState {
  const GameViewState({
    required this.turn,
    required this.pendingEchoCount,
    required this.lastEvents,
  });

  final int turn;
  final int pendingEchoCount;
  final List<EngineEvent> lastEvents;

  factory GameViewState.fromSession(GameSession session) {
    return GameViewState(
      turn: session.state.turn,
      pendingEchoCount: session.state.echoQueue.pending.length,
      lastEvents: List.of(session.events),
    );
  }
}

/// Bridges [GameSession] (engine) to Flutter UI state.
class GameController extends AutoDisposeFamilyNotifier<GameViewState, String> {
  late GameSession _session;

  @override
  GameViewState build(String levelId) {
    _session = GameSession.start(
      LevelDefinition(id: levelId, name: 'Level $levelId'),
    );
    ref.onDispose(_session.clearEvents);
    return GameViewState.fromSession(_session);
  }

  void submitTap(int row, int col) {
    _session.apply(TapAction(position: Coordinate(row: row, col: col)));
    state = GameViewState.fromSession(_session);
    _session.clearEvents();
  }

  void advanceEcho() {
    _session.apply(
      TapAction(position: Coordinate(row: state.turn % 5, col: 0)),
    );
    state = GameViewState.fromSession(_session);
    _session.clearEvents();
  }
}

final gameControllerProvider = AutoDisposeNotifierProviderFamily<
    GameController, GameViewState, String>(GameController.new);
