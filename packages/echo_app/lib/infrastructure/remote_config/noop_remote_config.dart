import 'package:echo_app/infrastructure/logging/logger_port.dart';
import 'package:echo_app/infrastructure/remote_config/remote_config_port.dart';

/// In-memory remote config defaults for local development and tests.
final class NoOpRemoteConfig implements RemoteConfigPort {
  NoOpRemoteConfig(this._logger, {Map<String, Object>? defaults})
      : _defaults = Map<String, Object>.from(defaults ?? const {});

  final LoggerPort _logger;
  final Map<String, Object> _defaults;

  @override
  Future<void> initialize() async {
    _logger.debug('remote_config.initialize: using in-memory defaults');
  }

  @override
  bool getBool(String key, {bool defaultValue = false}) {
    final value = _defaults[key];
    return value is bool ? value : defaultValue;
  }

  @override
  int getInt(String key, {int defaultValue = 0}) {
    final value = _defaults[key];
    return value is int ? value : defaultValue;
  }

  @override
  String getString(String key, {String defaultValue = ''}) {
    final value = _defaults[key];
    return value is String ? value : defaultValue;
  }
}
