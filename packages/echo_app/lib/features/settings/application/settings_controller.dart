import 'package:echo_app/di/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const soundEnabledStorageKey = 'sound_enabled';

/// Manages persisted sound preference.
class SettingsController extends AutoDisposeAsyncNotifier<bool> {
  @override
  Future<bool> build() async {
    final storage = ref.read(storageProvider);
    final audio = ref.read(audioPortProvider);
    final enabled = storage.readBool(soundEnabledStorageKey) ?? true;
    await audio.setEnabled(enabled);
    return enabled;
  }

  Future<void> setSoundEnabled(bool enabled) async {
    final storage = ref.read(storageProvider);
    final audio = ref.read(audioPortProvider);
    await storage.writeBool(soundEnabledStorageKey, enabled);
    await audio.setEnabled(enabled);
    state = AsyncData(enabled);
  }
}

final settingsControllerProvider =
    AutoDisposeAsyncNotifierProvider<SettingsController, bool>(
  SettingsController.new,
);
