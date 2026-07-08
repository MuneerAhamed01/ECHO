import 'package:echo_app/config/app_config.dart';
import 'package:echo_app/firebase/firebase_options.dart';
import 'package:echo_app/infrastructure/logging/logger_port.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

/// Initializes Firebase when enabled by [AppConfig].
final class FirebaseBootstrap {
  const FirebaseBootstrap._();

  static Future<void> initialize({
    required AppConfig config,
    required LoggerPort logger,
  }) async {
    if (!config.useFirebase) {
      logger.info('firebase: skipped (disabled for ${config.environment.name})');
      return;
    }

    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    logger.info('firebase: initialized');

    FlutterError.onError = (details) {
      FirebaseCrashlytics.instance.recordFlutterFatalError(details);
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  }
}
