import 'package:echo_app/features/economy/application/economy_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Home hub with campaign and engagement entry points.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final economy = ref.watch(economyControllerProvider);
    final coins = economy.valueOrNull?.coins ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Echo Puzzle'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Row(
                children: [
                  const Icon(Icons.monetization_on_outlined, size: 18),
                  const SizedBox(width: 4),
                  Text('$coins'),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Echo Puzzle',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Plan ahead — your moves come back.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 32),
              FilledButton(
                onPressed: () => context.go('/worlds'),
                child: const Text('Campaign'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => context.go('/daily'),
                child: const Text('Daily Challenge'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => context.go('/endless'),
                child: const Text('Endless'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => context.go('/missions'),
                child: const Text('Missions & Achievements'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => context.go('/shop'),
                child: const Text('Shop'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => context.go('/stats'),
                child: const Text('Statistics'),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => context.go('/settings'),
                child: const Text('Settings'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
