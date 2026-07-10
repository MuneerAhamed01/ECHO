import 'package:echo_app/di/providers.dart';
import 'package:echo_app/features/settings/presentation/screens/settings_screen.dart';
import 'package:echo_app/infrastructure/audio/no_op_audio.dart';
import 'package:echo_app/theme/app_theme.dart';
import '../test_support.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('settings screen renders sound toggle', (tester) async {
    final overrides = await createTestOverrides();
    overrides.add(audioPortProvider.overrideWithValue(NoOpAudio()));

    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides,
        child: MaterialApp(
          theme: AppTheme.light,
          home: const SettingsScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Sound Effects'), findsOneWidget);
    expect(find.byType(SwitchListTile), findsNWidgets(3));

    await tester.tap(find.byType(Switch).first);
    await tester.pumpAndSettle();

    final switchTile = tester.widget<SwitchListTile>(
      find.byType(SwitchListTile).first,
    );
    expect(switchTile.value, isFalse);
  });
}
