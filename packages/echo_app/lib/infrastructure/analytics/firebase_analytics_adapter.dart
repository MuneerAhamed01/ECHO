import 'package:echo_app/infrastructure/analytics/analytics_port.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

/// Firebase Analytics adapter behind [AnalyticsPort].
final class FirebaseAnalyticsAdapter implements AnalyticsPort {
  FirebaseAnalyticsAdapter(this._analytics);

  final FirebaseAnalytics _analytics;

  @override
  Future<void> logEvent(String name, {Map<String, Object?>? parameters}) {
    final sanitized = parameters == null
        ? null
        : <String, Object>{
            for (final entry in parameters.entries)
              if (entry.value != null) entry.key: entry.value as Object,
          };

    return _analytics.logEvent(name: name, parameters: sanitized);
  }

  @override
  Future<void> logScreenView({required String screenName}) {
    return _analytics.logScreenView(screenName: screenName);
  }
}
