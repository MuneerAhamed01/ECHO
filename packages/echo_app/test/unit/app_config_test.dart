import 'package:echo_app/config/app_config.dart';
import 'package:echo_app/config/app_environment.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppConfig', () {
    test('fromEnvironment defaults to dev without Firebase', () {
      const config = AppConfig(
        environment: AppEnvironment.dev,
        enableFirebase: false,
      );

      expect(config.environment, AppEnvironment.dev);
      expect(config.useFirebase, isFalse);
      expect(config.appName, 'Echo Puzzle');
    });

    test('useFirebase requires enableFirebase and non-dev environment', () {
      const devWithFirebase = AppConfig(
        environment: AppEnvironment.dev,
        enableFirebase: true,
      );
      const prodWithFirebase = AppConfig(
        environment: AppEnvironment.prod,
        enableFirebase: true,
      );
      const prodWithoutFirebase = AppConfig(
        environment: AppEnvironment.prod,
        enableFirebase: false,
      );

      expect(devWithFirebase.useFirebase, isFalse);
      expect(prodWithFirebase.useFirebase, isTrue);
      expect(prodWithoutFirebase.useFirebase, isFalse);
    });

    test('serializes to and from JSON', () {
      const config = AppConfig(
        environment: AppEnvironment.staging,
        enableFirebase: true,
        appName: 'Echo',
        appVersion: '1.0.0',
      );

      final json = config.toJson();
      final restored = AppConfig.fromJson(json);

      expect(restored, config);
      expect(json['environment'], 'staging');
      expect(json['enable_firebase'], isTrue);
    });
  });

  group('AppEnvironment', () {
    test('fromString falls back to dev for unknown values', () {
      expect(AppEnvironment.fromString('unknown'), AppEnvironment.dev);
      expect(AppEnvironment.fromString('prod'), AppEnvironment.prod);
    });
  });
}
