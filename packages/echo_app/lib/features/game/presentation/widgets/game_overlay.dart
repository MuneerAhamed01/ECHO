import 'package:echo_app/features/game/presentation/models/game_view_state.dart';
import 'package:echo_app/theme/app_theme_extension.dart';
import 'package:echo_engine/echo_engine.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Win/lose overlay shown when the level ends.
class GameOverlay extends StatelessWidget {
  const GameOverlay({super.key, required this.state, required this.onRetry});

  final GameViewState state;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (state.phase == GamePhase.playing) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final echoTheme = theme.extension<EchoTheme>()!;
    final won = state.phase == GamePhase.won;

    return Container(
      color: theme.colorScheme.surface.withValues(alpha: 0.88),
      child: Center(
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(echoTheme.spacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  won ? 'Level Complete!' : 'Out of Moves',
                  style: theme.textTheme.headlineSmall,
                ),
                SizedBox(height: echoTheme.spacing.sm),
                Text('Score: ${state.score}'),
                SizedBox(height: echoTheme.spacing.md),
                if (won)
                  FilledButton(
                    onPressed: () => context.go('/levels'),
                    child: const Text('Continue'),
                  )
                else
                  FilledButton(
                    onPressed: onRetry,
                    child: const Text('Retry'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
