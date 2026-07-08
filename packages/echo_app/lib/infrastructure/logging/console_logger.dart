import 'package:echo_app/config/app_environment.dart';
import 'package:echo_app/infrastructure/logging/logger_port.dart';
import 'package:logger/logger.dart';

/// Console-backed [LoggerPort] using the `logger` package.
final class ConsoleLogger implements LoggerPort {
  ConsoleLogger({required AppEnvironment environment})
      : _logger = Logger(
          level: environment.isProd ? Level.info : Level.debug,
          printer: PrettyPrinter(
            methodCount: 0,
            errorMethodCount: 5,
            lineLength: 100,
            colors: false,
          ),
        );

  final Logger _logger;

  @override
  void debug(String message, {Object? error, StackTrace? stackTrace}) {
    _logger.d(message, error: error, stackTrace: stackTrace);
  }

  @override
  void error(String message, {Object? error, StackTrace? stackTrace}) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  @override
  void info(String message, {Object? error, StackTrace? stackTrace}) {
    _logger.i(message, error: error, stackTrace: stackTrace);
  }

  @override
  void warning(String message, {Object? error, StackTrace? stackTrace}) {
    _logger.w(message, error: error, stackTrace: stackTrace);
  }
}
