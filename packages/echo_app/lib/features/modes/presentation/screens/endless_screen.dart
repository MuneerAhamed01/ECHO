import 'package:echo_engine/echo_engine.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class EndlessScreen extends StatelessWidget {
  const EndlessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final seed = EndlessMode.dailySeed(DateTime.now().toUtc());
    final levelId = 'endless_1_$seed';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Endless'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Endless wave 1 (daily seed)'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => context.go('/play/$levelId'),
              child: const Text('Start'),
            ),
          ],
        ),
      ),
    );
  }
}
