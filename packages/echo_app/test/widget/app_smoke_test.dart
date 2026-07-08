import 'package:echo_app/app/echo_app.dart';
import '../test_support.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app smoke test', (tester) async {
    final overrides = await createTestOverrides();

    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides,
        child: const EchoApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Echo Puzzle'), findsOneWidget);
    expect(find.text('Foundation Ready'), findsOneWidget);
  });
}
