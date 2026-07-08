import 'package:echo_app/infrastructure/logging/logger_port.dart';
import 'package:echo_app/infrastructure/storage/storage_port.dart';
import 'package:hive_flutter/hive_flutter.dart';

/// Hive-backed [StoragePort] for app settings and lightweight persistence.
final class HiveStorage implements StoragePort {
  HiveStorage(this._logger, {this._boxName = 'echo_app_settings'});

  final LoggerPort _logger;
  final String _boxName;
  Box<dynamic>? _box;

  @override
  Future<void> initialize() async {
    await Hive.initFlutter();
    _box = await Hive.openBox<dynamic>(_boxName);
    _logger.info('storage.hive: opened box "$_boxName"');
  }

  Box<dynamic> get _requireBox {
    final box = _box;
    if (box == null || !box.isOpen) {
      throw StateError('HiveStorage.initialize() must be called first.');
    }
    return box;
  }

  @override
  Future<void> clear() => _requireBox.clear();

  @override
  Future<void> delete(String key) => _requireBox.delete(key);

  @override
  bool? readBool(String key) {
    final value = _requireBox.get(key);
    return value is bool ? value : null;
  }

  @override
  String? readString(String key) {
    final value = _requireBox.get(key);
    return value is String ? value : null;
  }

  @override
  Future<void> writeBool(String key, bool value) => _requireBox.put(key, value);

  @override
  Future<void> writeString(String key, String value) =>
      _requireBox.put(key, value);
}
