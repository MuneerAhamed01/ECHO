import 'package:echo_app/infrastructure/analytics/analytics_port.dart';
import 'package:echo_app/infrastructure/logging/logger_port.dart';

/// Development-safe analytics sink that logs instead of sending events.
final class NoOpAnalytics implements AnalyticsPort {
  NoOpAnalytics(this._logger);

  final LoggerPort _logger;

  @override
  Future<void> logEvent(String name, {Map<String, Object?>? parameters}) async {
    _logger.debug('analytics.event: $name', error: parameters);
  }

  @override
  Future<void> logScreenView({required String screenName}) async {
    _logger.debug('analytics.screen: $screenName');
  }
}
