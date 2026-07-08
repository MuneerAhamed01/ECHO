/// Crash reporting boundary.
abstract interface class CrashlyticsPort {
  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
    bool fatal = false,
  });

  Future<void> log(String message);
}
