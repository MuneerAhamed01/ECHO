import 'package:echo_app/features/level_select/presentation/models/level_select_item.dart';
import 'package:echo_app/theme/app_theme_extension.dart';
import 'package:flutter/material.dart';

/// Single level tile on the select grid.
class LevelTile extends StatelessWidget {
  const LevelTile({
    super.key,
    required this.item,
    required this.onTap,
  });

  final LevelSelectItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final echoTheme = theme.extension<EchoTheme>()!;

    return Opacity(
      opacity: item.isLocked ? 0.45 : 1,
      child: Material(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(echoTheme.radius.md),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(echoTheme.radius.md),
          child: Padding(
            padding: EdgeInsets.all(echoTheme.spacing.sm),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (item.isLocked)
                  Icon(Icons.lock, color: theme.colorScheme.onSurfaceVariant)
                else
                  Text(
                    '${item.levelNumber}',
                    style: theme.textTheme.titleLarge,
                  ),
                SizedBox(height: echoTheme.spacing.xs),
                Text(
                  item.name,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall,
                ),
                SizedBox(height: echoTheme.spacing.xs),
                _StarRow(stars: item.stars, locked: item.isLocked),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StarRow extends StatelessWidget {
  const _StarRow({required this.stars, required this.locked});

  final int stars;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.tertiary;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        final filled = !locked && index < stars;
        return Icon(
          filled ? Icons.star : Icons.star_border,
          size: 16,
          color: filled ? color : Theme.of(context).colorScheme.outline,
        );
      }),
    );
  }
}
