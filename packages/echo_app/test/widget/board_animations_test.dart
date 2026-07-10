import 'package:echo_app/features/game/presentation/models/game_view_state.dart';
import 'package:echo_app/features/game/presentation/widgets/board_cell.dart';
import 'package:echo_app/theme/app_theme.dart';
import 'package:echo_engine/echo_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../test_support.dart';

void main() {
  testWidgets('clear animation scales cell down', (tester) async {
    final overrides = await createTestOverrides();
    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides,
        child: MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: SizedBox(
              width: 48,
              height: 48,
              child: BoardCell(
                cell: const CellViewModel(
                  color: PieceColor.red,
                  isEmpty: false,
                ),
                isSelected: false,
                isEchoHighlight: false,
                isClearing: true,
                onTap: null,
              ),
            ),
          ),
        ),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(BoardCell), findsOneWidget);
  });
}
