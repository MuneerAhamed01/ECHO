import 'dart:convert';

import 'package:echo_app/di/providers.dart';
import 'package:echo_app/features/level_select/domain/level_catalog.dart';
import 'package:echo_app/features/level_select/presentation/models/level_select_item.dart';
import 'package:echo_engine/echo_engine.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Loads level catalog for an optional world filter.
class LevelSelectController
    extends AutoDisposeFamilyAsyncNotifier<List<LevelSelectItem>, String?> {
  @override
  Future<List<LevelSelectItem>> build(String? worldId) async {
    final progress = await ref.read(loadProgressUseCaseProvider)();
    final levelRepository = ref.read(levelAssetRepositoryProvider);

    var levelIds = kLevelCatalogIds;
    if (worldId != null && worldId.isNotEmpty) {
      final raw = await rootBundle.loadString('assets/levels/worlds.json');
      final catalog = WorldCatalog.fromJson(
        Map<String, dynamic>.from(jsonDecode(raw) as Map),
      );
      WorldDefinition? world;
      for (final w in catalog.worlds) {
        if (w.id == worldId) {
          world = w;
          break;
        }
      }
      if (world != null) {
        levelIds = world.levelIds;
      }
    } else {
      // Default: first world only for performance.
      levelIds = kLevelCatalogIds.take(10).toList();
    }

    final items = <LevelSelectItem>[];
    for (final levelId in levelIds) {
      final levelNumber = levelNumberFromId(levelId);
      final definition = await levelRepository.load(levelId);
      final levelProgress = progress.levels[levelId];

      items.add(
        LevelSelectItem(
          id: levelId,
          name: definition.name,
          levelNumber: levelNumber,
          isLocked: levelNumber > progress.highestUnlockedLevel,
          stars: levelProgress?.stars ?? 0,
        ),
      );
    }

    return items;
  }
}

final levelSelectControllerProvider = AutoDisposeAsyncNotifierProviderFamily<
    LevelSelectController, List<LevelSelectItem>, String?>(
  LevelSelectController.new,
);
