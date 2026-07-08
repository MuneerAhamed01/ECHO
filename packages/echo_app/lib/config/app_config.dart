import 'package:echo_app/config/app_environment.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_config.freezed.dart';
part 'app_config.g.dart';

/// Application configuration resolved at startup.
///
/// Override with `--dart-define`:
/// - `APP_ENV=dev|staging|prod`
/// - `ENABLE_FIREBASE=true|false`
@freezed
abstract class AppConfig with _$AppConfig {
  const factory AppConfig({
    required AppEnvironment environment,
    @Default(false) bool enableFirebase,
    @Default('Echo Puzzle') String appName,
    @Default('0.1.0') String appVersion,
  }) = _AppConfig;

  const AppConfig._();

  factory AppConfig.fromJson(Map<String, dynamic> json) =>
      _$AppConfigFromJson(json);

  /// Resolves config from compile-time environment variables.
  factory AppConfig.fromEnvironment() {
    const envName = String.fromEnvironment('APP_ENV', defaultValue: 'dev');
    const enableFirebase = bool.fromEnvironment(
      'ENABLE_FIREBASE',
      defaultValue: false,
    );
    const appName = String.fromEnvironment(
      'APP_NAME',
      defaultValue: 'Echo Puzzle',
    );
    const appVersion = String.fromEnvironment(
      'APP_VERSION',
      defaultValue: '0.1.0',
    );

    return AppConfig(
      environment: AppEnvironment.fromString(envName),
      enableFirebase: enableFirebase,
      appName: appName,
      appVersion: appVersion,
    );
  }

  bool get useFirebase => enableFirebase && !environment.isDev;
}
