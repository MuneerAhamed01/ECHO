import 'package:echo_app/config/app_config.dart';
import 'package:echo_app/infrastructure/analytics/analytics_port.dart';
import 'package:echo_app/infrastructure/crashlytics/crashlytics_port.dart';
import 'package:echo_app/infrastructure/logging/logger_port.dart';
import 'package:echo_app/infrastructure/remote_config/remote_config_port.dart';
import 'package:echo_app/infrastructure/storage/storage_port.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Resolved application configuration.
final appConfigProvider = Provider<AppConfig>(
  (ref) => throw UnimplementedError('appConfigProvider must be overridden'),
);

/// Structured application logger.
final loggerProvider = Provider<LoggerPort>(
  (ref) => throw UnimplementedError('loggerProvider must be overridden'),
);

/// Analytics port (Firebase or NoOp).
final analyticsProvider = Provider<AnalyticsPort>(
  (ref) => throw UnimplementedError('analyticsProvider must be overridden'),
);

/// Crash reporting port (Firebase or NoOp).
final crashlyticsProvider = Provider<CrashlyticsPort>(
  (ref) => throw UnimplementedError('crashlyticsProvider must be overridden'),
);

/// Remote configuration port (Firebase or NoOp).
final remoteConfigProvider = Provider<RemoteConfigPort>(
  (ref) => throw UnimplementedError('remoteConfigProvider must be overridden'),
);

/// Local persistence port (Hive or in-memory for tests).
final storageProvider = Provider<StoragePort>(
  (ref) => throw UnimplementedError('storageProvider must be overridden'),
);
