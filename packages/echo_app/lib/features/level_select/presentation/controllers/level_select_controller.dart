import 'package:echo_app/di/providers.dart';
import 'package:echo_app/features/level_select/domain/level_catalog.dart';
import 'package:echo_app/features/level_select/presentation/models/level_select_item.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Loads level catalog and unlock state for the level select screen.
class LevelSelectController extends AutoDisposeAsyncNotifier<List<LevelSelectItem>> {
  @override
  Future<List<LevelSelectItem>> build() async {
    final progress = await ref.read(loadProgressUseCaseProvider)();
    final levelRepository = ref.read(levelAssetRepositoryProvider);
    final items = <LevelSelectItem>[];

    for (final levelId in kLevelCatalogIds) {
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

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = AsyncData(await build());
  }
}

final levelSelectControllerProvider =
    AutoDisposeAsyncNotifierProvider<LevelSelectController, List<LevelSelectItem>>(
  LevelSelectController.new,
);
