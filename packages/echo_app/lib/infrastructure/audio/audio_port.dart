/// Local audio playback boundary.
abstract interface class AudioPort {
  Future<void> setEnabled(bool enabled);

  bool get isEnabled;

  Future<void> playSfx(String assetPath);
}
