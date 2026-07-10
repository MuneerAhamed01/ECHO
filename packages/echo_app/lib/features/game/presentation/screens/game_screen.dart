import 'package:echo_app/features/game/presentation/controllers/game_controller.dart';
import 'package:echo_app/features/game/presentation/widgets/board_grid.dart';
import 'package:echo_app/features/game/presentation/widgets/echo_indicator.dart';
import 'package:echo_app/features/game/presentation/widgets/echo_queue_panel.dart';
import 'package:echo_app/features/game/presentation/widgets/game_hud.dart';
import 'package:echo_app/features/game/presentation/widgets/game_overlay.dart';
import 'package:echo_app/features/game/presentation/widgets/powerup_bar.dart';
import 'package:echo_app/theme/app_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Game screen — renders engine state. No game rules here.
class GameScreen extends ConsumerWidget {
  const GameScreen({super.key, required this.levelId});

  final String levelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameControllerProvider(levelId));
    final echoTheme = Theme.of(context).extension<EchoTheme>()!;

    return Scaffold(
      appBar: AppBar(
        title: gameState.maybeWhen(
          data: (state) => Text(state.levelName),
          orElse: () => Text('Level: $levelId'),
        ),
      ),
      body: gameState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) =>
            Center(child: Text('Failed to load level: $error')),
        data: (state) => Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(echoTheme.spacing.sm),
              child: Column(
                children: [
                  GameHud(state: state),
                  EchoQueuePanel(items: state.echoQueueItems),
                  Expanded(
                    child: BoardGrid(
                      state: state,
                      onCellTap: (row, col) => ref
                          .read(gameControllerProvider(levelId).notifier)
                          .onCellTap(row, col),
                    ),
                  ),
                  EchoIndicator(state: state),
                  PowerupBar(levelId: levelId),
                ],
              ),
            ),
            GameOverlay(
              state: state,
              onRetry: () => ref
                  .read(gameControllerProvider(levelId).notifier)
                  .retryLevel(),
            ),
          ],
        ),
      ),
    );
  }
}
