import 'package:echo_app/features/game/presentation/models/game_view_state.dart';
import 'package:echo_app/theme/app_theme_extension.dart';
import 'package:flutter/material.dart';

/// Displays score, moves, and star progress for the active level.
class GameHud extends StatelessWidget {
  const GameHud({super.key, required this.state});

  final GameViewState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final echoTheme = theme.extension<EchoTheme>()!;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: echoTheme.spacing.md,
        vertical: echoTheme.spacing.sm,
      ),
      child: Row(
        children: [
          Expanded(
            child: _HudStat(
              label: 'Score',
              value: '${state.score}',
            ),
          ),
          Expanded(
            child: _HudStat(
              label: 'Moves',
              value: '${state.movesRemaining}',
            ),
          ),
          Expanded(
            child: _HudStat(
              label: 'Stars',
              value: _starLabel(state.score, state.starThresholds),
            ),
          ),
        ],
      ),
    );
  }

  String _starLabel(int score, List<int> thresholds) {
    if (thresholds.isEmpty) {
      return '0/3';
    }
    var earned = 0;
    for (final threshold in thresholds) {
      if (score >= threshold) {
        earned++;
      }
    }
    return '$earned/3';
  }
}

class _HudStat extends StatelessWidget {
  const _HudStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Text(label, style: theme.textTheme.labelMedium),
        Text(value, style: theme.textTheme.titleMedium),
      ],
    );
  }
}
