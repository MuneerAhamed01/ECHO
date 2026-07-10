import 'package:echo_app/features/game/presentation/models/game_view_state.dart';
import 'package:echo_app/theme/app_theme_extension.dart';
import 'package:flutter/material.dart';

/// Shows pending echoes with trigger turns (RFC-002).
class EchoQueuePanel extends StatelessWidget {
  const EchoQueuePanel({super.key, required this.items});

  final List<EchoQueueItemView> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final echoTheme = theme.extension<EchoTheme>()!;

    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: echoTheme.spacing.md),
        itemCount: items.length,
        separatorBuilder: (_, _) => SizedBox(width: echoTheme.spacing.xs),
        itemBuilder: (context, index) {
          final item = items[index];
          return Chip(
            avatar: Icon(Icons.replay, size: 16, color: echoTheme.echo),
            label: Text(
              'T${item.triggerAtTurn}: ${item.label}',
              style: theme.textTheme.labelSmall,
            ),
          );
        },
      ),
    );
  }
}
