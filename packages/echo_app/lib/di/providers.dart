import 'package:echo_app/config/app_config.dart';
import 'package:echo_app/features/game/infrastructure/level_asset_repository.dart';
import 'package:echo_app/features/progress/application/load_progress_use_case.dart';
import 'package:echo_app/features/progress/application/save_progress_use_case.dart';
import 'package:echo_app/features/progress/infrastructure/progress_repository.dart';
import 'package:echo_app/infrastructure/analytics/analytics_port.dart';
import 'package:echo_app/infrastructure/audio/audio_port.dart';
import 'package:echo_app/infrastructure/audio/no_op_audio.dart';
import 'package:echo_app/infrastructure/crashlytics/crashlytics_port.dart';
import 'package:echo_app/infrastructure/logging/logger_port.dart';
import 'package:echo_app/infrastructure/remote_config/remote_config_port.dart';
import 'package:echo_app/infrastructure/storage/storage_port.dart';
import 'package:echo_engine/echo_engine.dart';
import 'package:flutter/services.dart';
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

final levelAssetRepositoryProvider = Provider<LevelAssetRepository>((ref) {
  return LevelAssetRepository(
    (path) => rootBundle.loadString(path),
  );
});

final progressRepositoryProvider = Provider<ProgressRepository>((ref) {
  return ProgressRepository(ref.watch(storageProvider));
});

final loadProgressUseCaseProvider = Provider<LoadProgressUseCase>((ref) {
  return LoadProgressUseCase(ref.watch(progressRepositoryProvider));
});

final saveProgressUseCaseProvider = Provider<SaveProgressUseCase>((ref) {
  return SaveProgressUseCase(ref.watch(progressRepositoryProvider));
});

final audioPortProvider = Provider<AudioPort>((ref) {
  return NoOpAudio();
});

/// Test override helper for level loading without Flutter assets.
LevelAssetRepository createTestLevelRepository(
  Map<String, LevelDefinition> levels,
) {
  return LevelAssetRepository((path) async {
    final levelId = path.split('/').last.replaceAll('.json', '');
    final level = levels[levelId];
    if (level == null) {
      throw StateError('Missing test level: $levelId');
    }
    return '''
{
  "schemaVersion": 1,
  "id": "${level.id}",
  "name": "${level.name}",
  "grid": { "rows": ${level.rows}, "cols": ${level.cols} },
  "pieceColors": ${level.pieceColorCount},
  "echoDelayTurns": ${level.echoConfig.delayTurns},
  "moveLimit": ${level.moveLimit},
  "starThresholds": ${level.starThresholds},
  "seed": ${level.seed},
  "initialBoard": null
}
''';
  });
}
