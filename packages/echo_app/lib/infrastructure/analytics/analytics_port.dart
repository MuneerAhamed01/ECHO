/// Analytics boundary — engine and widgets never call Firebase directly.
abstract interface class AnalyticsPort {
  Future<void> logEvent(String name, {Map<String, Object?>? parameters});

  Future<void> logScreenView({required String screenName});
}
