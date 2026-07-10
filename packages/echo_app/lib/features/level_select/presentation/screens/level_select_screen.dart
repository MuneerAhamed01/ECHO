import 'package:echo_app/features/level_select/presentation/controllers/level_select_controller.dart';
import 'package:echo_app/features/level_select/presentation/widgets/level_tile.dart';
import 'package:echo_app/theme/app_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Grid of playable levels with unlock and star state.
class LevelSelectScreen extends ConsumerWidget {
  const LevelSelectScreen({super.key, this.worldId});

  final String? worldId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final levels = ref.watch(levelSelectControllerProvider(worldId));
    final echoTheme = Theme.of(context).extension<EchoTheme>()!;

    return Scaffold(
      appBar: AppBar(
        title: Text(worldId == null ? 'Select Level' : 'World Levels'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/worlds'),
        ),
      ),
      body: levels.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) =>
            Center(child: Text('Failed to load levels: $error')),
        data: (items) => Padding(
          padding: EdgeInsets.all(echoTheme.spacing.md),
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: echoTheme.spacing.md,
              mainAxisSpacing: echoTheme.spacing.md,
              childAspectRatio: 1.1,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return LevelTile(
                item: item,
                onTap: item.isLocked
                    ? null
                    : () => context.go('/play/${item.id}'),
              );
            },
          ),
        ),
      ),
    );
  }
}
