import 'package:echo_app/features/settings/application/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Sound effects on/off toggle.
class SoundToggle extends ConsumerWidget {
  const SoundToggle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final soundEnabled = ref.watch(settingsControllerProvider);

    return soundEnabled.when(
      loading: () => const ListTile(
        title: Text('Sound Effects'),
        trailing: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
      error: (error, _) => ListTile(
        title: const Text('Sound Effects'),
        subtitle: Text('Error: $error'),
      ),
      data: (enabled) => SwitchListTile(
        title: const Text('Sound Effects'),
        value: enabled,
        onChanged: (value) => ref
            .read(settingsControllerProvider.notifier)
            .setSoundEnabled(value),
      ),
    );
  }
}
