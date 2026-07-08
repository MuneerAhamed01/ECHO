import 'package:echo_app/config/app_config.dart';
import 'package:echo_app/di/providers.dart';
import 'package:echo_app/firebase/firebase_bootstrap.dart';
import 'package:echo_app/infrastructure/analytics/analytics_port.dart';
import 'package:echo_app/infrastructure/analytics/firebase_analytics_adapter.dart';
import 'package:echo_app/infrastructure/analytics/noop_analytics.dart';
import 'package:echo_app/infrastructure/crashlytics/crashlytics_port.dart';
import 'package:echo_app/infrastructure/crashlytics/firebase_crashlytics_adapter.dart';
import 'package:echo_app/infrastructure/crashlytics/noop_crashlytics.dart';
import 'package:echo_app/infrastructure/logging/console_logger.dart';
import 'package:echo_app/infrastructure/logging/logger_port.dart';
import 'package:echo_app/infrastructure/remote_config/firebase_remote_config_adapter.dart';
import 'package:echo_app/infrastructure/remote_config/noop_remote_config.dart';
import 'package:echo_app/infrastructure/remote_config/remote_config_port.dart';
import 'package:echo_app/infrastructure/storage/hive_storage.dart';
import 'package:echo_app/infrastructure/storage/in_memory_storage.dart';
import 'package:echo_app/infrastructure/storage/storage_port.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Bootstraps infrastructure services and returns Riverpod overrides.
abstract final class AppBootstrap {
  static Future<List<Override>> createOverrides({
    AppConfig? config,
    bool useInMemoryStorage = false,
  }) async {
    final resolvedConfig = config ?? AppConfig.fromEnvironment();
    final logger = ConsoleLogger(environment: resolvedConfig.environment);

    await FirebaseBootstrap.initialize(
      config: resolvedConfig,
      logger: logger,
    );

    final storage = await _createStorage(
      logger: logger,
      useInMemoryStorage: useInMemoryStorage,
    );

    final analytics = _createAnalytics(
      config: resolvedConfig,
      logger: logger,
    );
    final crashlytics = _createCrashlytics(
      config: resolvedConfig,
      logger: logger,
    );
    final remoteConfig = await _createRemoteConfig(
      config: resolvedConfig,
      logger: logger,
    );

    logger.info(
      'bootstrap: complete (env=${resolvedConfig.environment.name}, '
      'firebase=${resolvedConfig.useFirebase})',
    );

    return [
      appConfigProvider.overrideWithValue(resolvedConfig),
      loggerProvider.overrideWithValue(logger),
      analyticsProvider.overrideWithValue(analytics),
      crashlyticsProvider.overrideWithValue(crashlytics),
      remoteConfigProvider.overrideWithValue(remoteConfig),
      storageProvider.overrideWithValue(storage),
    ];
  }

  static Future<StoragePort> _createStorage({
    required LoggerPort logger,
    required bool useInMemoryStorage,
  }) async {
    final storage = useInMemoryStorage
        ? InMemoryStorage()
        : HiveStorage(logger);
    await storage.initialize();
    return storage;
  }

  static AnalyticsPort _createAnalytics({
    required AppConfig config,
    required LoggerPort logger,
  }) {
    if (config.useFirebase) {
      return FirebaseAnalyticsAdapter(FirebaseAnalytics.instance);
    }
    return NoOpAnalytics(logger);
  }

  static CrashlyticsPort _createCrashlytics({
    required AppConfig config,
    required LoggerPort logger,
  }) {
    if (config.useFirebase) {
      return FirebaseCrashlyticsAdapter(FirebaseCrashlytics.instance);
    }
    return NoOpCrashlytics(logger);
  }

  static Future<RemoteConfigPort> _createRemoteConfig({
    required AppConfig config,
    required LoggerPort logger,
  }) async {
    final RemoteConfigPort remoteConfig;
    if (config.useFirebase) {
      remoteConfig = FirebaseRemoteConfigAdapter(
        FirebaseRemoteConfig.instance,
        logger,
      );
    } else {
      remoteConfig = NoOpRemoteConfig(
        logger,
        defaults: const {
          'echo_delay_turns': 3,
          'feature_daily_challenges': false,
        },
      );
    }
    await remoteConfig.initialize();
    return remoteConfig;
  }
}
