import 'package:echo_app/di/providers.dart';
import 'package:echo_app/features/settings/application/settings_controller.dart';
import 'package:echo_app/infrastructure/audio/no_op_audio.dart';
import 'package:echo_app/infrastructure/storage/in_memory_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('settings controller persists sound preference', () async {
    final storage = InMemoryStorage();
    await storage.initialize();
    final audio = NoOpAudio();

    final container = ProviderContainer(
      overrides: [
        storageProvider.overrideWithValue(storage),
        audioPortProvider.overrideWithValue(audio),
      ],
    );
    addTearDown(container.dispose);

    expect(await container.read(settingsControllerProvider.future), isTrue);

    await container
        .read(settingsControllerProvider.notifier)
        .setSoundEnabled(false);

    expect(container.read(settingsControllerProvider).value, isFalse);
    expect(storage.readBool(soundEnabledStorageKey), isFalse);
    expect(audio.isEnabled, isFalse);
  });
}
