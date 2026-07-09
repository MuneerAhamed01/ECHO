import 'dart:convert';

import '../core/board.dart';
import '../core/cell.dart';
import '../core/piece.dart';
import '../core/piece_color.dart';
import '../echo/echo_config.dart';
import '../levels/level_definition.dart';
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
    if (schemaVersion != 1) {
      throw FormatException('Unsupported schemaVersion: $schemaVersion');
    }

    final grid = json['grid'];
    if (grid is! Map<String, dynamic>) {
      throw const FormatException('grid must be an object');
    }

    final starThresholds = _readIntList(json['starThresholds'], 'starThresholds');
    final initialBoardJson = json['initialBoard'];

    final level = LevelDefinition(
      id: _readString(json['id'], 'id'),
      name: _readString(json['name'], 'name'),
      rows: _readInt(grid['rows'], 'grid.rows'),
      cols: _readInt(grid['cols'], 'grid.cols'),
      pieceColorCount: _readInt(json['pieceColors'], 'pieceColors'),
      echoConfig: EchoConfig(
        delayTurns: _readInt(json['echoDelayTurns'], 'echoDelayTurns'),
      ),
      moveLimit: _readInt(json['moveLimit'], 'moveLimit'),
      starThresholds: starThresholds,
      seed: _readInt(json['seed'], 'seed'),
      initialBoard: initialBoardJson == null
          ? null
          : _parseInitialBoard(
              initialBoardJson,
              rows: _readInt(grid['rows'], 'grid.rows'),
              cols: _readInt(grid['cols'], 'grid.cols'),
            ),
    );

    LevelValidator.validate(level);
    if (level.initialBoard != null && findMatches(level.initialBoard!).isNotEmpty) {
      throw FormatException('initialBoard contains pre-existing matches');
    }

    return level;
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
    for (final row in value) {
      if (row is! List) {
        throw const FormatException('initialBoard rows must be arrays');
      }
      if (row.length != cols) {
        throw FormatException('initialBoard column count must be $cols');
      }

      cells.add([
        for (final colorName in row)
          Cell(piece: Piece(color: _parseColorName(colorName))),
      ]);
    }

    return Board.fromCells(rows: rows, cols: cols, cells: cells);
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
    if (value is! List || value.length != 3 || value.any((item) => item is! int)) {
      throw FormatException('$field must be an array of 3 integers');
    }
    return value.cast<int>();
  }
}
