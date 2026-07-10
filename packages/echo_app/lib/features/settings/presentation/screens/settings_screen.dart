import 'package:echo_app/features/settings/application/gameplay_settings_controller.dart';
import 'package:echo_app/features/settings/presentation/widgets/sound_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameplay = ref.watch(gameplaySettingsControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const SoundToggle(),
          gameplay.when(
            loading: () => const ListTile(title: Text('Loading…')),
            error: (e, _) => ListTile(title: Text('$e')),
            data: (settings) => Column(
              children: [
                SwitchListTile(
                  title: const Text('Color blind patterns'),
                  subtitle: const Text('Shape overlays on tiles'),
                  value: settings.colorBlindMode,
                  onChanged: (value) => ref
                      .read(gameplaySettingsControllerProvider.notifier)
                      .setColorBlindMode(value),
                ),
                SwitchListTile(
                  title: const Text('Move confirmation'),
                  subtitle: const Text('Off by default'),
                  value: settings.moveConfirmation,
                  onChanged: (value) => ref
                      .read(gameplaySettingsControllerProvider.notifier)
                      .setMoveConfirmation(value),
                ),
              ],
            ),
          ),
          ListTile(
            title: const Text('Back to Home'),
            leading: const Icon(Icons.home),
            onTap: () => context.go('/'),
          ),
        ],
      ),
    );
  }
}
