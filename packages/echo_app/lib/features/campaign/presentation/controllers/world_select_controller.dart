import 'dart:convert';

import 'package:echo_app/di/providers.dart';
import 'package:echo_app/features/progress/domain/game_progress.dart';
import 'package:echo_engine/echo_engine.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WorldSelectItem {
  const WorldSelectItem({
    required this.world,
    required this.unlocked,
    required this.starsEarned,
    required this.totalStars,
  });

  final WorldDefinition world;
  final bool unlocked;
  final int starsEarned;
  final int totalStars;
}

class WorldSelectController
    extends AutoDisposeAsyncNotifier<List<WorldSelectItem>> {
  @override
  Future<List<WorldSelectItem>> build() async {
    final raw = await rootBundle.loadString('assets/levels/worlds.json');
    final catalog = WorldCatalog.fromJson(
      Map<String, dynamic>.from(jsonDecode(raw) as Map),
    );
    final progress = await ref.read(loadProgressUseCaseProvider).call();

    var totalStars = 0;
    for (final entry in progress.levels.values) {
      totalStars += entry.stars;
    }

    return [
      for (final world in catalog.worlds)
        WorldSelectItem(
          world: world,
          unlocked: totalStars >= world.requiredStarsToUnlock,
          starsEarned: _starsInWorld(progress, world),
          totalStars: world.levelIds.length * 3,
        ),
    ];
  }

  int _starsInWorld(GameProgress progress, WorldDefinition world) {
    var stars = 0;
    for (final id in world.levelIds) {
      final level = progress.levels[id];
      if (level != null) {
        stars += level.stars;
      }
    }
    return stars;
  }
}

final worldSelectControllerProvider = AutoDisposeAsyncNotifierProvider<
    WorldSelectController, List<WorldSelectItem>>(
  WorldSelectController.new,
);
