/// Runtime environment selected via `--dart-define=APP_ENV=...`.
enum AppEnvironment {
  dev,
  staging,
  prod;

  static AppEnvironment fromString(String value) {
    return AppEnvironment.values.firstWhere(
      (environment) => environment.name == value,
      orElse: () => AppEnvironment.dev,
    );
  }

  bool get isDev => this == AppEnvironment.dev;

  bool get isProd => this == AppEnvironment.prod;
}
