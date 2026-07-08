import 'package:echo_app/infrastructure/crashlytics/crashlytics_port.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';

/// Firebase Crashlytics adapter behind [CrashlyticsPort].
final class FirebaseCrashlyticsAdapter implements CrashlyticsPort {
  FirebaseCrashlyticsAdapter(this._crashlytics);

  final FirebaseCrashlytics _crashlytics;

  @override
  Future<void> log(String message) {
    return _crashlytics.log(message);
  }

  @override
  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
    bool fatal = false,
  }) {
    return _crashlytics.recordError(
      error,
      stackTrace,
      reason: reason,
      fatal: fatal,
    );
  }
}
