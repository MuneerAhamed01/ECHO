import 'package:echo_engine/echo_engine.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Daily challenge entry (RFC-008) — plays a seeded procedural level.
class DailyChallengeScreen extends StatelessWidget {
  const DailyChallengeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final seed = DailyChallengeSeed.fromUtcDate(DateTime.now().toUtc());
    final levelId = 'daily_$seed';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Challenge'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('UTC seed: $seed'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => context.go('/play/$levelId'),
              child: const Text('Play Today'),
            ),
          ],
        ),
      ),
    );
  }
}
