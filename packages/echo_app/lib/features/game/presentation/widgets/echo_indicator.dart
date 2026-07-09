import 'package:echo_app/features/game/presentation/models/game_view_state.dart';
import 'package:echo_app/theme/app_theme_extension.dart';
import 'package:flutter/material.dart';

/// Shows pending echo count during gameplay.
class EchoIndicator extends StatelessWidget {
  const EchoIndicator({super.key, required this.state});

  final GameViewState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final echoTheme = theme.extension<EchoTheme>()!;

    return AnimatedOpacity(
      duration: echoTheme.durationFast,
      opacity: state.isEchoPulse ? 0.5 : 1,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: echoTheme.spacing.md,
          vertical: echoTheme.spacing.sm,
        ),
        decoration: BoxDecoration(
          color: echoTheme.echo.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(echoTheme.radius.md),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.replay, color: echoTheme.echo, size: 18),
            SizedBox(width: echoTheme.spacing.sm),
            Text(
              'Echo: ${state.pendingEchoCount} pending',
              style: theme.textTheme.labelLarge?.copyWith(color: echoTheme.echo),
            ),
          ],
        ),
      ),
    );
  }
}
