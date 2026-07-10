import 'dart:convert';

import '../core/board.dart';
import '../core/cell.dart';
import '../core/coordinate.dart';
import '../core/obstacle.dart';
import '../core/piece.dart';
import '../core/piece_color.dart';
import '../echo/echo_config.dart';
import '../levels/level_definition.dart';
import '../levels/level_objective.dart';
import '../levels/level_validator.dart';
import '../rules/match_detector.dart';

/// Parses level JSON into [LevelDefinition].
class LevelLoader {
  const LevelLoader();

  LevelDefinition fromJsonString(String jsonString) {
    final json = jsonDecode(jsonString);
    if (json is! Map<String, dynamic>) {
      throw const FormatException('Level JSON must be an object');
    }
    return fromJson(json);
  }

  LevelDefinition fromJson(Map<String, dynamic> json) {
    final schemaVersion = json['schemaVersion'];
    if (schemaVersion != 1 && schemaVersion != 2) {
      throw FormatException('Unsupported schemaVersion: $schemaVersion');
    }

    final grid = json['grid'];
    if (grid is! Map<String, dynamic>) {
      throw const FormatException('grid must be an object');
    }

    final starThresholds =
        _readIntList(json['starThresholds'], 'starThresholds');
    final initialBoardJson = json['initialBoard'];
    final rows = _readInt(grid['rows'], 'grid.rows');
    final cols = _readInt(grid['cols'], 'grid.cols');

    final level = LevelDefinition(
      id: _readString(json['id'], 'id'),
      name: _readString(json['name'], 'name'),
      rows: rows,
      cols: cols,
      pieceColorCount: _readInt(json['pieceColors'], 'pieceColors'),
      echoConfig: EchoConfig(
        delayTurns: _readInt(json['echoDelayTurns'], 'echoDelayTurns'),
      ),
      moveLimit: _readInt(json['moveLimit'], 'moveLimit'),
      starThresholds: starThresholds,
      seed: _readInt(json['seed'], 'seed'),
      initialBoard: initialBoardJson == null
          ? null
          : _parseInitialBoard(initialBoardJson, rows: rows, cols: cols),
      objectives: _parseObjectives(json['objectives'], starThresholds),
      bonusObjectives: _parseObjectives(json['bonusObjectives'], starThresholds),
    );

    LevelValidator.validate(level);
    if (level.initialBoard != null &&
        findMatches(level.initialBoard!).isNotEmpty) {
      throw FormatException('initialBoard contains pre-existing matches');
    }

    return level;
  }

  List<LevelObjective> _parseObjectives(
    Object? value,
    List<int> starThresholds,
  ) {
    if (value == null) {
      return const [];
    }
    if (value is! List) {
      throw const FormatException('objectives must be an array');
    }
    return [
      for (final item in value)
        _parseObjective(Map<String, dynamic>.from(item as Map)),
    ];
  }

  LevelObjective _parseObjective(Map<String, dynamic> json) {
    final type = json['type'] as String?;
    return switch (type) {
      'reach_score' => ReachScoreObjective(
          threshold: json['threshold'] as int,
          id: json['id'] as String? ?? 'reach_score',
        ),
      'collect_color' => CollectColorObjective(
          color: _parseColorName(json['color']),
          count: json['count'] as int,
          id: json['id'] as String? ?? 'collect_color',
        ),
      'clear_obstacle' => ClearObstacleObjective(
          obstacleType: json['obstacleType'] as String,
          count: json['count'] as int,
          id: json['id'] as String? ?? 'clear_obstacle',
        ),
      'trigger_echoes' => TriggerEchoesObjective(
          count: json['count'] as int,
          id: json['id'] as String? ?? 'trigger_echoes',
        ),
      'survive_turns' => SurviveTurnsObjective(
          turns: json['turns'] as int,
          id: json['id'] as String? ?? 'survive_turns',
        ),
      _ => throw FormatException('Unknown objective type: $type'),
    };
  }

  Board _parseInitialBoard(
    Object? value, {
    required int rows,
    required int cols,
  }) {
    if (value is! List) {
      throw const FormatException('initialBoard must be an array or null');
    }
    if (value.length != rows) {
      throw FormatException('initialBoard row count must be $rows');
    }

    final cells = <List<Cell>>[];
    for (var r = 0; r < value.length; r++) {
      final row = value[r];
      if (row is! List) {
        throw const FormatException('initialBoard rows must be arrays');
      }
      if (row.length != cols) {
        throw FormatException('initialBoard column count must be $cols');
      }

      cells.add([
        for (var c = 0; c < row.length; c++)
          _parseCell(row[c], Coordinate(row: r, col: c)),
      ]);
    }

    return Board.fromCells(rows: rows, cols: cols, cells: cells);
  }

  Cell _parseCell(Object? value, Coordinate at) {
    if (value is String) {
      return Cell(piece: Piece(color: _parseColorName(value)));
    }
    if (value is Map) {
      final map = Map<String, dynamic>.from(value);
      final color = map['color'];
      final obstacle = map['obstacle'];
      final portal = map['portal'];
      return Cell(
        piece: color == null ? null : Piece(color: _parseColorName(color)),
        obstacle: obstacle == null ? null : _parseObstacle(obstacle),
        portal: portal == null
            ? null
            : PortalMechanic(pairId: portal as String),
      );
    }
    throw FormatException('Invalid cell at $at');
  }

  Obstacle _parseObstacle(Object value) {
    if (value is String) {
      return switch (value) {
        'ice' => const IceObstacle(),
        'crate' => const CrateObstacle(),
        'stone' => const StoneObstacle(),
        _ => throw FormatException('Unknown obstacle: $value'),
      };
    }
    if (value is Map) {
      final map = Map<String, dynamic>.from(value);
      final type = map['type'] as String;
      final hp = map['hitPoints'] as int? ?? 1;
      return switch (type) {
        'ice' => IceObstacle(hitPoints: hp),
        'crate' => CrateObstacle(hitPoints: hp),
        'stone' => const StoneObstacle(),
        _ => throw FormatException('Unknown obstacle type: $type'),
      };
    }
    throw const FormatException('Invalid obstacle');
  }

  PieceColor _parseColorName(Object? value) {
    if (value is! String) {
      throw const FormatException('initialBoard colors must be strings');
    }

    return PieceColor.values.firstWhere(
      (color) => color.name == value,
      orElse: () => throw FormatException('Unknown piece color: $value'),
    );
  }

  String _readString(Object? value, String field) {
    if (value is! String || value.isEmpty) {
      throw FormatException('$field must be a non-empty string');
    }
    return value;
  }

  int _readInt(Object? value, String field) {
    if (value is! int) {
      throw FormatException('$field must be an integer');
    }
    return value;
  }

  List<int> _readIntList(Object? value, String field) {
    if (value is! List ||
        value.length != 3 ||
        value.any((item) => item is! int)) {
      throw FormatException('$field must be an array of 3 integers');
    }
    return value.cast<int>();
  }
}
