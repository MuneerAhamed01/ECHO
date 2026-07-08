/// Remote configuration and feature-flag boundary.
abstract interface class RemoteConfigPort {
  Future<void> initialize();

  bool getBool(String key, {bool defaultValue = false});

  String getString(String key, {String defaultValue = ''});

  int getInt(String key, {int defaultValue = 0});
}
