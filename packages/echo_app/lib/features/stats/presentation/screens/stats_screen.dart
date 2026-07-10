import 'package:echo_app/features/stats/application/lifetime_stats_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class StatsScreen extends ConsumerWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(lifetimeStatsControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistics'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: stats.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (s) => ListView(
          children: [
            ListTile(
              title: const Text('Levels completed'),
              trailing: Text('${s.levelsCompleted}'),
            ),
            ListTile(
              title: const Text('Total score'),
              trailing: Text('${s.totalScore}'),
            ),
            ListTile(
              title: const Text('Highest combo'),
              trailing: Text('${s.highestCombo}'),
            ),
            ListTile(
              title: const Text('Echoes triggered'),
              trailing: Text('${s.echoesTriggered}'),
            ),
          ],
        ),
      ),
    );
  }
}
