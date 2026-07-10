import 'package:echo_app/features/game/presentation/models/game_view_state.dart';
import 'package:echo_app/theme/app_theme_extension.dart';
import 'package:flutter/material.dart';

/// Displays score, moves, stars, combo, and objectives.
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
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _HudStat(label: 'Score', value: '${state.score}'),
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
              if (state.comboStep > 1)
                Expanded(
                  child: _HudStat(
                    label: 'Combo',
                    value: '×${(1.0 + 0.25 * (state.comboStep - 1)).clamp(1.0, 3.0).toStringAsFixed(2)}',
                  ),
                ),
            ],
          ),
          if (state.objectives.isNotEmpty) ...[
            SizedBox(height: echoTheme.spacing.sm),
            Wrap(
              spacing: echoTheme.spacing.sm,
              runSpacing: echoTheme.spacing.xs,
              children: [
                for (final objective in state.objectives)
                  Chip(
                    label: Text(
                      '${objective.label}: ${objective.current}/${objective.target}',
                      style: theme.textTheme.labelSmall,
                    ),
                    backgroundColor: objective.isComplete
                        ? theme.colorScheme.primaryContainer
                        : theme.colorScheme.surfaceContainerHighest,
                  ),
              ],
            ),
          ],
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
