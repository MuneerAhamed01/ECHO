import 'package:echo_app/features/game/presentation/controllers/game_controller.dart';
import 'package:echo_app/theme/app_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// In-level powerup bar (RFC-006) — unlimited free in Phase 4.
class PowerupBar extends ConsumerWidget {
  const PowerupBar({super.key, required this.levelId});

  final String levelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final echoTheme = Theme.of(context).extension<EchoTheme>()!;
    final controller = ref.read(gameControllerProvider(levelId).notifier);

    return Padding(
      padding: EdgeInsets.all(echoTheme.spacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _PowerupButton(
            icon: Icons.construction,
            label: 'Hammer',
            onPressed: () => controller.activateHammerMode(),
          ),
          _PowerupButton(
            icon: Icons.shuffle,
            label: 'Shuffle',
            onPressed: () => controller.useShuffle(),
          ),
          _PowerupButton(
            icon: Icons.add_circle_outline,
            label: '+Move',
            onPressed: () => controller.useExtraMove(),
          ),
        ],
      ),
    );
  }
}

class _PowerupButton extends StatelessWidget {
  const _PowerupButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton.filledTonal(
          onPressed: onPressed,
          icon: Icon(icon),
        ),
        Text(label, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}
