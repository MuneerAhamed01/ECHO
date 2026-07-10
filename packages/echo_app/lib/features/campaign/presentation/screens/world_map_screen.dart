import 'package:echo_app/features/campaign/presentation/controllers/world_select_controller.dart';
import 'package:echo_app/theme/app_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// World map for 10×10 campaign (RFC-007).
class WorldMapScreen extends ConsumerWidget {
  const WorldMapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final worlds = ref.watch(worldSelectControllerProvider);
    final echoTheme = Theme.of(context).extension<EchoTheme>()!;

    return Scaffold(
      appBar: AppBar(title: const Text('Worlds')),
      body: worlds.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (items) => ListView.separated(
          padding: EdgeInsets.all(echoTheme.spacing.md),
          itemCount: items.length,
          separatorBuilder: (_, _) => SizedBox(height: echoTheme.spacing.sm),
          itemBuilder: (context, index) {
            final item = items[index];
            return ListTile(
              enabled: item.unlocked,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(echoTheme.radius.md),
              ),
              tileColor: Theme.of(context).colorScheme.surfaceContainerHighest,
              title: Text(item.world.name),
              subtitle: Text(
                item.unlocked
                    ? '${item.starsEarned}/${item.totalStars} ★'
                    : 'Need ${item.world.requiredStarsToUnlock} ★ to unlock',
              ),
              trailing: item.unlocked
                  ? const Icon(Icons.chevron_right)
                  : const Icon(Icons.lock),
              onTap: item.unlocked
                  ? () => context.go('/levels?world=${item.world.id}')
                  : null,
            );
          },
        ),
      ),
    );
  }
}
