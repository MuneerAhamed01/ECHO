import 'package:echo_app/infrastructure/audio/audio_port.dart';

/// No-op audio adapter for MVP before real sound assets ship.
class NoOpAudio implements AudioPort {
  NoOpAudio({bool initialEnabled = true}) : _enabled = initialEnabled;

  bool _enabled;

  @override
  bool get isEnabled => _enabled;

  @override
  Future<void> setEnabled(bool enabled) async {
    _enabled = enabled;
  }

  @override
  Future<void> playSfx(String assetPath) async {
    if (!_enabled) {
      return;
    }
  }
}
