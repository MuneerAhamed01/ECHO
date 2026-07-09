import '../echo/echo_config.dart';

/// Static definition of a playable level.
class LevelDefinition {
  const LevelDefinition({
    required this.id,
    required this.name,
    this.echoConfig = EchoConfig.defaultConfig,
    this.rows = 8,
    this.cols = 8,
    this.moveLimit = 25,
  });

  final String id;
  final String name;
  final EchoConfig echoConfig;
  final int rows;
  final int cols;
  final int moveLimit;
}
