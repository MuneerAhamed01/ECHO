import '../echo/echo_config.dart';

/// Static definition of a playable level.
class LevelDefinition {
  const LevelDefinition({
    required this.id,
    required this.name,
    this.echoConfig = EchoConfig.defaultConfig,
  });

  final String id;
  final String name;
  final EchoConfig echoConfig;
}
