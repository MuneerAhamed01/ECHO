/// Local key-value persistence boundary.
abstract interface class StoragePort {
  Future<void> initialize();

  Future<void> writeString(String key, String value);

  String? readString(String key);

  Future<void> writeBool(String key, bool value);

  bool? readBool(String key);

  Future<void> delete(String key);

  Future<void> clear();
}
