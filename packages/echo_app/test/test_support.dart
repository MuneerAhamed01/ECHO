import 'package:echo_app/bootstrap/app_bootstrap.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Shared Riverpod overrides for tests (no Hive / Firebase).
Future<List<Override>> createTestOverrides() {
  return AppBootstrap.createOverrides(useInMemoryStorage: true);
}
