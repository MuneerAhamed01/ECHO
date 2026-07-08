import 'package:echo_app/features/game/presentation/controllers/game_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Game screen — renders engine state. No game rules here.
class GameScreen extends ConsumerWidget {
  const GameScreen({super.key, required this.levelId});

  final String levelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameControllerProvider(levelId));

    return Scaffold(
      appBar: AppBar(
        title: Text('Level: $levelId'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Turn: ${gameState.turn}'),
            Text('Pending echoes: ${gameState.pendingEchoCount}'),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () =>
                  ref.read(gameControllerProvider(levelId).notifier).submitTap(0, 0),
              child: const Text('Submit Tap (0,0)'),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () =>
                  ref.read(gameControllerProvider(levelId).notifier).advanceEcho(),
              child: const Text('Submit Another Move'),
            ),
          ],
        ),
      ),
    );
  }
}
