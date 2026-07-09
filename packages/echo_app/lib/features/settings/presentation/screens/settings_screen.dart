import 'package:echo_app/features/settings/presentation/widgets/sound_toggle.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const SoundToggle(),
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
