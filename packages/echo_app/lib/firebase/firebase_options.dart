// GENERATED PLACEHOLDER — replace with `flutterfire configure`.
//
// This stub allows the app to compile before a Firebase project is linked.
// Production builds must run:
//   dart pub global activate flutterfire_cli
//   flutterfire configure
//
// Then set `--dart-define=ENABLE_FIREBASE=true` and `APP_ENV=staging|prod`.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for each supported platform.
abstract final class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    return switch (defaultTargetPlatform) {
      TargetPlatform.android => android,
      TargetPlatform.iOS => ios,
      TargetPlatform.macOS => macos,
      TargetPlatform.windows => windows,
      TargetPlatform.linux => throw UnsupportedError(
        'DefaultFirebaseOptions are not configured for Linux.',
      ),
      TargetPlatform.fuchsia => throw UnsupportedError(
        'DefaultFirebaseOptions are not configured for Fuchsia.',
      ),
    };
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'placeholder-web-api-key',
    appId: '1:000000000000:web:placeholder',
    messagingSenderId: '000000000000',
    projectId: 'echo-puzzle-placeholder',
    authDomain: 'echo-puzzle-placeholder.firebaseapp.com',
    storageBucket: 'echo-puzzle-placeholder.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'placeholder-android-api-key',
    appId: '1:000000000000:android:placeholder',
    messagingSenderId: '000000000000',
    projectId: 'echo-puzzle-placeholder',
    storageBucket: 'echo-puzzle-placeholder.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'placeholder-ios-api-key',
    appId: '1:000000000000:ios:placeholder',
    messagingSenderId: '000000000000',
    projectId: 'echo-puzzle-placeholder',
    storageBucket: 'echo-puzzle-placeholder.appspot.com',
    iosBundleId: 'com.example.candyCrushNew',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'placeholder-macos-api-key',
    appId: '1:000000000000:ios:placeholder',
    messagingSenderId: '000000000000',
    projectId: 'echo-puzzle-placeholder',
    storageBucket: 'echo-puzzle-placeholder.appspot.com',
    iosBundleId: 'com.example.candyCrushNew',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'placeholder-windows-api-key',
    appId: '1:000000000000:web:placeholder',
    messagingSenderId: '000000000000',
    projectId: 'echo-puzzle-placeholder',
    authDomain: 'echo-puzzle-placeholder.firebaseapp.com',
    storageBucket: 'echo-puzzle-placeholder.appspot.com',
  );
}
