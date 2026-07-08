import 'package:echo_app/infrastructure/crashlytics/crashlytics_port.dart';
import 'package:echo_app/infrastructure/logging/logger_port.dart';

/// Development-safe crash reporter that logs instead of uploading.
final class NoOpCrashlytics implements CrashlyticsPort {
  NoOpCrashlytics(this._logger);

  final LoggerPort _logger;

  @override
  Future<void> log(String message) async {
    _logger.debug('crashlytics.log: $message');
  }

  @override
  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
    bool fatal = false,
  }) async {
    _logger.error(
      'crashlytics.recordError: $reason',
      error: error,
      stackTrace: stackTrace,
    );
  }
}
