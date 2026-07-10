import 'package:echo_app/features/economy/application/economy_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ShopScreen extends ConsumerWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final economy = ref.watch(economyControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: economy.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (state) => ListView(
          children: [
            ListTile(
              title: Text('Coins: ${state.coins}'),
              subtitle: Text('Equipped: ${state.equippedTheme}'),
            ),
            const Divider(),
            for (final item in kCosmeticCatalog)
              ListTile(
                title: Text(item.name),
                subtitle: Text(
                  state.ownedCosmetics.contains(item.id)
                      ? 'Owned'
                      : '${item.cost} coins',
                ),
                trailing: state.ownedCosmetics.contains(item.id)
                    ? TextButton(
                        onPressed: () => ref
                            .read(economyControllerProvider.notifier)
                            .equipTheme(item.id),
                        child: Text(
                          state.equippedTheme == item.id ? 'Equipped' : 'Equip',
                        ),
                      )
                    : TextButton(
                        onPressed: item.cost == 0
                            ? null
                            : () => ref
                                .read(economyControllerProvider.notifier)
                                .buyCosmetic(item.id, item.cost),
                        child: const Text('Buy'),
                      ),
              ),
          ],
        ),
      ),
    );
  }
}
