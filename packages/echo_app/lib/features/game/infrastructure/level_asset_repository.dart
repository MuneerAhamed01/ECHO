import 'package:echo_engine/echo_engine.dart';

/// Loads level definitions from bundled JSON assets.
class LevelAssetRepository {
  LevelAssetRepository(this._readAsset);

  final Future<String> Function(String path) _readAsset;

  final _loader = const LevelLoader();

  Future<LevelDefinition> load(String levelId) async {
    final json = await _readAsset('assets/levels/$levelId.json');
    return _loader.fromJsonString(json);
  }
}
