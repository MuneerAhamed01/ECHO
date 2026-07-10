import 'dart:convert';

import '../actions/player_action.dart';
import '../core/coordinate.dart';
import '../events/engine_event.dart';

/// A single recorded turn in a replay (RFC-011).
class ReplayEntry {
  const ReplayEntry({
    required this.turn,
    required this.action,
    required this.eventTypes,
  });

  final int turn;
  final PlayerAction action;
  final List<String> eventTypes;

  Map<String, dynamic> toJson() => {
        'turn': turn,
        'action': _actionToJson(action),
        'eventTypes': eventTypes,
      };

  factory ReplayEntry.fromJson(Map<String, dynamic> json) {
    return ReplayEntry(
      turn: json['turn'] as int,
      action: _actionFromJson(Map<String, dynamic>.from(json['action'] as Map)),
      eventTypes: (json['eventTypes'] as List).cast<String>(),
    );
  }
}

/// Immutable replay log for a completed level.
class ReplayLog {
  const ReplayLog({
    required this.levelId,
    required this.seed,
    required this.entries,
    required this.finalScore,
  });

  final String levelId;
  final int seed;
  final List<ReplayEntry> entries;
  final int finalScore;

  String toJsonString() => jsonEncode(toJson());

  Map<String, dynamic> toJson() => {
        'levelId': levelId,
        'seed': seed,
        'finalScore': finalScore,
        'entries': [for (final e in entries) e.toJson()],
      };

  factory ReplayLog.fromJsonString(String source) {
    return ReplayLog.fromJson(
      Map<String, dynamic>.from(jsonDecode(source) as Map),
    );
  }

  factory ReplayLog.fromJson(Map<String, dynamic> json) {
    return ReplayLog(
      levelId: json['levelId'] as String,
      seed: json['seed'] as int,
      finalScore: json['finalScore'] as int,
      entries: [
        for (final e in json['entries'] as List)
          ReplayEntry.fromJson(Map<String, dynamic>.from(e as Map)),
      ],
    );
  }

  /// Builds a log from session events + applied actions.
  static ReplayLog fromSessionEvents({
    required String levelId,
    required int seed,
    required int finalScore,
    required List<EngineEvent> events,
    required List<PlayerAction> actions,
  }) {
    final entries = <ReplayEntry>[];
    var actionIndex = 0;
    final buffered = <String>[];

    for (final event in events) {
      buffered.add(event.runtimeType.toString());
      if (event is ActionApplied && actionIndex < actions.length) {
        entries.add(
          ReplayEntry(
            turn: event.turn,
            action: actions[actionIndex],
            eventTypes: List.of(buffered),
          ),
        );
        buffered.clear();
        actionIndex++;
      }
    }

    if (entries.isEmpty && actions.isNotEmpty) {
      for (var i = 0; i < actions.length; i++) {
        entries.add(
          ReplayEntry(
            turn: i,
            action: actions[i],
            eventTypes: const ['ActionApplied'],
          ),
        );
      }
    }

    return ReplayLog(
      levelId: levelId,
      seed: seed,
      entries: entries,
      finalScore: finalScore,
    );
  }
}

Map<String, dynamic> _actionToJson(PlayerAction action) {
  return switch (action) {
    SwapAction(:final from, :final to) => {
        'type': 'swap',
        'from': {'row': from.row, 'col': from.col},
        'to': {'row': to.row, 'col': to.col},
      },
    TapAction(:final position) => {
        'type': 'tap',
        'position': {'row': position.row, 'col': position.col},
      },
    ShuffleAction() => {'type': 'shuffle'},
    ExtraMoveAction() => {'type': 'extra_move'},
  };
}

PlayerAction _actionFromJson(Map<String, dynamic> json) {
  return switch (json['type']) {
    'swap' => SwapAction(
        from: Coordinate(
          row: (json['from'] as Map)['row'] as int,
          col: (json['from'] as Map)['col'] as int,
        ),
        to: Coordinate(
          row: (json['to'] as Map)['row'] as int,
          col: (json['to'] as Map)['col'] as int,
        ),
      ),
    'tap' => TapAction(
        position: Coordinate(
          row: (json['position'] as Map)['row'] as int,
          col: (json['position'] as Map)['col'] as int,
        ),
      ),
    'shuffle' => const ShuffleAction(),
    'extra_move' => const ExtraMoveAction(),
    _ => throw FormatException('Unknown action type: ${json['type']}'),
  };
}
