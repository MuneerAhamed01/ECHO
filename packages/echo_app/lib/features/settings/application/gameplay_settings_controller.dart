import 'package:echo_app/di/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const colorBlindStorageKey = 'color_blind_mode';
const moveConfirmationStorageKey = 'move_confirmation';

class GameplaySettings {
  const GameplaySettings({
    this.colorBlindMode = false,
    this.moveConfirmation = false,
  });

  final bool colorBlindMode;
  final bool moveConfirmation;

  GameplaySettings copyWith({
    bool? colorBlindMode,
    bool? moveConfirmation,
  }) {
    return GameplaySettings(
      colorBlindMode: colorBlindMode ?? this.colorBlindMode,
      moveConfirmation: moveConfirmation ?? this.moveConfirmation,
    );
  }
}

/// Color-blind patterns + move confirmation (MR-017, MR-018).
class GameplaySettingsController
    extends AutoDisposeAsyncNotifier<GameplaySettings> {
  @override
  Future<GameplaySettings> build() async {
    final storage = ref.read(storageProvider);
    return GameplaySettings(
      colorBlindMode: storage.readBool(colorBlindStorageKey) ?? false,
      moveConfirmation: storage.readBool(moveConfirmationStorageKey) ?? false,
    );
  }

  Future<void> setColorBlindMode(bool enabled) async {
    final storage = ref.read(storageProvider);
    await storage.writeBool(colorBlindStorageKey, enabled);
    final current = state.valueOrNull ?? const GameplaySettings();
    state = AsyncData(current.copyWith(colorBlindMode: enabled));
  }

  Future<void> setMoveConfirmation(bool enabled) async {
    final storage = ref.read(storageProvider);
    await storage.writeBool(moveConfirmationStorageKey, enabled);
    final current = state.valueOrNull ?? const GameplaySettings();
    state = AsyncData(current.copyWith(moveConfirmation: enabled));
  }
}

final gameplaySettingsControllerProvider =
    AutoDisposeAsyncNotifierProvider<GameplaySettingsController, GameplaySettings>(
  GameplaySettingsController.new,
);
