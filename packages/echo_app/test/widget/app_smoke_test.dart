import 'package:echo_app/app/echo_app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app smoke test', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: EchoApp()));
    await tester.pumpAndSettle();

    expect(find.text('Echo Puzzle'), findsOneWidget);
    expect(find.text('Foundation Ready'), findsOneWidget);
  });
}
