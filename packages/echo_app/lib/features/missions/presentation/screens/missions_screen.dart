import 'package:echo_app/features/missions/application/missions_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MissionsScreen extends ConsumerWidget {
  const MissionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final missions = ref.watch(missionsControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Missions'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: missions.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (state) => ListView(
          children: [
            ListTile(
              title: const Text('Trigger echoes'),
              subtitle: Text(
                '${state.missionEchoes}/${state.missionTargetEchoes}',
              ),
            ),
            const Divider(),
            const ListTile(title: Text('Achievements')),
            for (final achievement in kAchievementCatalog)
              ListTile(
                leading: Icon(
                  state.unlockedAchievements.contains(achievement.id)
                      ? Icons.emoji_events
                      : Icons.lock_outline,
                ),
                title: Text(achievement.title),
                subtitle: Text(achievement.description),
              ),
          ],
        ),
      ),
    );
  }
}
