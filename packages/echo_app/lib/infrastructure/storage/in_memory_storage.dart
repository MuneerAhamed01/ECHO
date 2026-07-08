import 'package:echo_app/infrastructure/storage/storage_port.dart';

/// Lightweight in-memory storage for unit and widget tests.
final class InMemoryStorage implements StoragePort {
  final Map<String, Object> _data = {};

  @override
  Future<void> clear() async => _data.clear();

  @override
  Future<void> delete(String key) async => _data.remove(key);

  @override
  Future<void> initialize() async {}

  @override
  bool? readBool(String key) {
    final value = _data[key];
    return value is bool ? value : null;
  }

  @override
  String? readString(String key) {
    final value = _data[key];
    return value is String ? value : null;
  }

  @override
  Future<void> writeBool(String key, bool value) async => _data[key] = value;

  @override
  Future<void> writeString(String key, String value) async => _data[key] = value;
}
