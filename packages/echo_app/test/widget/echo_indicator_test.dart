import 'package:echo_app/features/game/presentation/models/game_view_state.dart';
import 'package:echo_app/features/game/presentation/widgets/echo_indicator.dart';
import 'package:echo_app/theme/app_theme.dart';
import 'package:echo_engine/echo_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('indicator shows correct pending count', (tester) async {
    const state = GameViewState(
      turn: 2,
      pendingEchoCount: 3,
      lastEvents: [],
      score: 100,
      movesRemaining: 10,
      phase: GamePhase.playing,
      levelName: 'Test',
      levelId: 'level_001',
      rows: 7,
      cols: 7,
      cells: [],
      starThresholds: [500, 1000, 1500],
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(body: EchoIndicator(state: state)),
      ),
    );

    expect(find.text('Echo: 3 pending'), findsOneWidget);
  });
}
