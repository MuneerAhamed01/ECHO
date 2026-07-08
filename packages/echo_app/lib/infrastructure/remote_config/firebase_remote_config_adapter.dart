import 'package:echo_app/infrastructure/logging/logger_port.dart';
import 'package:echo_app/infrastructure/remote_config/remote_config_port.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';

/// Firebase Remote Config adapter behind [RemoteConfigPort].
final class FirebaseRemoteConfigAdapter implements RemoteConfigPort {
  FirebaseRemoteConfigAdapter(this._remoteConfig, this._logger);

  final FirebaseRemoteConfig _remoteConfig;
  final LoggerPort _logger;

  @override
  Future<void> initialize() async {
    await _remoteConfig.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10),
        minimumFetchInterval: const Duration(hours: 1),
      ),
    );
    await _remoteConfig.setDefaults(const {
      'echo_delay_turns': 3,
      'feature_daily_challenges': false,
    });
    try {
      await _remoteConfig.fetchAndActivate();
    } on Exception catch (error, stackTrace) {
      _logger.warning(
        'remote_config.fetch_failed: using defaults',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  @override
  bool getBool(String key, {bool defaultValue = false}) {
    return _remoteConfig.getBool(key);
  }

  @override
  int getInt(String key, {int defaultValue = 0}) {
    return _remoteConfig.getInt(key);
  }

  @override
  String getString(String key, {String defaultValue = ''}) {
    return _remoteConfig.getString(key);
  }
}
