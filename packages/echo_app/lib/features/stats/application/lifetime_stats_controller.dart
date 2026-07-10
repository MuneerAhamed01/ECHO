import 'dart:convert';

import 'package:echo_app/di/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const lifetimeStatsKey = 'lifetime_stats';

class LifetimeStats {
  const LifetimeStats({
    this.levelsCompleted = 0,
    this.totalScore = 0,
    this.highestCombo = 0,
    this.echoesTriggered = 0,
    this.totalMoves = 0,
  });

  final int levelsCompleted;
  final int totalScore;
  final int highestCombo;
  final int echoesTriggered;
  final int totalMoves;

  LifetimeStats copyWith({
    int? levelsCompleted,
    int? totalScore,
    int? highestCombo,
    int? echoesTriggered,
    int? totalMoves,
  }) {
    return LifetimeStats(
      levelsCompleted: levelsCompleted ?? this.levelsCompleted,
      totalScore: totalScore ?? this.totalScore,
      highestCombo: highestCombo ?? this.highestCombo,
      echoesTriggered: echoesTriggered ?? this.echoesTriggered,
      totalMoves: totalMoves ?? this.totalMoves,
    );
  }

  Map<String, dynamic> toJson() => {
        'levelsCompleted': levelsCompleted,
        'totalScore': totalScore,
        'highestCombo': highestCombo,
        'echoesTriggered': echoesTriggered,
        'totalMoves': totalMoves,
      };

  factory LifetimeStats.fromJson(Map<String, dynamic> json) {
    return LifetimeStats(
      levelsCompleted: json['levelsCompleted'] as int? ?? 0,
      totalScore: json['totalScore'] as int? ?? 0,
      highestCombo: json['highestCombo'] as int? ?? 0,
      echoesTriggered: json['echoesTriggered'] as int? ?? 0,
      totalMoves: json['totalMoves'] as int? ?? 0,
    );
  }
}

class LifetimeStatsController
    extends AutoDisposeAsyncNotifier<LifetimeStats> {
  @override
  Future<LifetimeStats> build() async {
    final storage = ref.read(storageProvider);
    final raw = storage.readString(lifetimeStatsKey);
    if (raw == null || raw.isEmpty) {
      return const LifetimeStats();
    }
    return LifetimeStats.fromJson(
      Map<String, dynamic>.from(jsonDecode(raw) as Map),
    );
  }

  Future<void> recordWin({
    required int score,
    required int echoes,
    required int combo,
  }) async {
    final current = state.valueOrNull ?? const LifetimeStats();
    final next = current.copyWith(
      levelsCompleted: current.levelsCompleted + 1,
      totalScore: current.totalScore + score,
      highestCombo:
          combo > current.highestCombo ? combo : current.highestCombo,
      echoesTriggered: current.echoesTriggered + echoes,
    );
    await ref.read(storageProvider).writeString(
          lifetimeStatsKey,
          jsonEncode(next.toJson()),
        );
    state = AsyncData(next);
  }
}

final lifetimeStatsControllerProvider =
    AutoDisposeAsyncNotifierProvider<LifetimeStatsController, LifetimeStats>(
  LifetimeStatsController.new,
);
