/// Configuration for the Echo mechanic on a level or session.
class EchoConfig {
  const EchoConfig({required this.delayTurns});

  /// Number of turns after which a player action is replayed automatically.
  final int delayTurns;

  static const EchoConfig defaultConfig = EchoConfig(delayTurns: 3);
}
