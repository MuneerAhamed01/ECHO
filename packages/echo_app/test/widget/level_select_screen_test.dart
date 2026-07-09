import 'package:echo_app/di/providers.dart';
import 'package:echo_app/features/level_select/presentation/screens/level_select_screen.dart';
import 'package:echo_app/theme/app_theme.dart';
import 'package:echo_engine/echo_engine.dart';
import 'package:flutter/material.dart';
import '../../test_support.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, LevelDefinition> _testLevels() {
  return {
    for (var i = 1; i <= 10; i++)
      'level_${i.toString().padLeft(3, '0')}': LevelDefinition(
        id: 'level_${i.toString().padLeft(3, '0')}',
        name: 'Level $i',
        rows: 7,
        cols: 7,
        moveLimit: 25,
        seed: 100 + i,
      ),
  };
}

void main() {
  testWidgets('level select renders 10 tiles', (tester) async {
    final overrides = await createTestOverrides();
    overrides.add(
      levelAssetRepositoryProvider.overrideWithValue(
        createTestLevelRepository(_testLevels()),
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides,
        child: MaterialApp(
          theme: AppTheme.light,
          home: const LevelSelectScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('1'), findsOneWidget);
    expect(find.text('Level 1'), findsOneWidget);
    expect(find.text('10'), findsNothing);
    expect(find.byIcon(Icons.lock), findsNWidgets(9));
  });
}
