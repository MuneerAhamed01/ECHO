import 'package:echo_app/features/game/presentation/models/game_view_state.dart';
import 'package:echo_app/features/game/presentation/widgets/board_cell.dart';
import 'package:echo_app/features/game/presentation/widgets/board_grid.dart';
import 'package:echo_app/theme/app_theme.dart';
import 'package:echo_engine/echo_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../test_support.dart';

GameViewState _mockState() {
  return GameViewState(
    turn: 0,
    pendingEchoCount: 0,
    lastEvents: const [],
    score: 0,
    movesRemaining: 25,
    phase: GamePhase.playing,
    levelName: 'Test',
    levelId: 'level_001',
    rows: 8,
    cols: 8,
    cells: List.generate(
      8,
      (_) => List.generate(
        8,
        (index) => CellViewModel(
          color: PieceColor.values[index % PieceColor.values.length],
          isEmpty: false,
        ),
      ),
    ),
    starThresholds: const [500, 1000, 1500],
  );
}

void main() {
  testWidgets('board renders 8x8 grid from mock state', (tester) async {
    final overrides = await createTestOverrides();
    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides,
        child: MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: BoardGrid(
              state: _mockState(),
              onCellTap: (_, _) {},
            ),
          ),
        ),
      ),
    );

    expect(find.byType(BoardGrid), findsOneWidget);
    expect(find.byType(BoardCell), findsNWidgets(64));
  });
}
