import 'dart:convert';

import 'package:echo_app/di/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const achievementsStorageKey = 'achievements_unlocked';
const missionsStorageKey = 'missions_progress';

class AchievementDef {
  const AchievementDef({
    required this.id,
    required this.title,
    required this.description,
  });

  final String id;
  final String title;
  final String description;
}

const kAchievementCatalog = <AchievementDef>[
  AchievementDef(
    id: 'first_victory',
    title: 'First Victory',
    description: 'Win any level',
  ),
  AchievementDef(
    id: 'levels_10',
    title: 'Getting Started',
    description: 'Complete 10 levels',
  ),
  AchievementDef(
    id: 'levels_50',
    title: 'Halfway',
    description: 'Complete 50 levels',
  ),
  AchievementDef(
    id: 'levels_100',
    title: 'Campaign Clear',
    description: 'Complete 100 levels',
  ),
  AchievementDef(
    id: 'echoes_100',
    title: 'Echo Apprentice',
    description: 'Trigger 100 echoes',
  ),
  AchievementDef(
    id: 'echoes_1000',
    title: 'Echo Master',
    description: 'Trigger 1000 echoes',
  ),
  AchievementDef(
    id: 'combo_5',
    title: 'Combo Starter',
    description: 'Reach a 5-step combo',
  ),
  AchievementDef(
    id: 'combo_10',
    title: 'Combo King',
    description: 'Reach a 10-step combo',
  ),
  AchievementDef(
    id: 'perfect_world',
    title: 'Perfect World',
    description: '3★ every level in a world',
  ),
  AchievementDef(
    id: 'daily_streak_7',
    title: 'Week Streak',
    description: '7-day daily challenge streak',
  ),
];

class MissionsState {
  const MissionsState({
    this.unlockedAchievements = const {},
    this.echoesLifetime = 0,
    this.levelsWon = 0,
    this.missionEchoes = 0,
    this.missionTargetEchoes = 20,
  });

  final Set<String> unlockedAchievements;
  final int echoesLifetime;
  final int levelsWon;
  final int missionEchoes;
  final int missionTargetEchoes;

  MissionsState copyWith({
    Set<String>? unlockedAchievements,
    int? echoesLifetime,
    int? levelsWon,
    int? missionEchoes,
    int? missionTargetEchoes,
  }) {
    return MissionsState(
      unlockedAchievements:
          unlockedAchievements ?? this.unlockedAchievements,
      echoesLifetime: echoesLifetime ?? this.echoesLifetime,
      levelsWon: levelsWon ?? this.levelsWon,
      missionEchoes: missionEchoes ?? this.missionEchoes,
      missionTargetEchoes: missionTargetEchoes ?? this.missionTargetEchoes,
    );
  }
}

class MissionsController extends AutoDisposeAsyncNotifier<MissionsState> {
  @override
  Future<MissionsState> build() async {
    final storage = ref.read(storageProvider);
    final unlockedRaw = storage.readString(achievementsStorageKey);
    final unlocked = unlockedRaw == null || unlockedRaw.isEmpty
        ? <String>{}
        : unlockedRaw.split(',').toSet();
    final progressRaw = storage.readString(missionsStorageKey);
    var echoes = 0;
    var levels = 0;
    var missionEchoes = 0;
    if (progressRaw != null && progressRaw.isNotEmpty) {
      final map = jsonDecode(progressRaw) as Map<String, dynamic>;
      echoes = map['echoes'] as int? ?? 0;
      levels = map['levels'] as int? ?? 0;
      missionEchoes = map['missionEchoes'] as int? ?? 0;
    }
    return MissionsState(
      unlockedAchievements: unlocked,
      echoesLifetime: echoes,
      levelsWon: levels,
      missionEchoes: missionEchoes,
    );
  }

  Future<void> onLevelWon({
    required int echoes,
    required int score,
  }) async {
    final current = state.valueOrNull ?? const MissionsState();
    final next = current.copyWith(
      echoesLifetime: current.echoesLifetime + echoes,
      levelsWon: current.levelsWon + 1,
      missionEchoes: current.missionEchoes + echoes,
    );
    final unlocked = Set<String>.from(next.unlockedAchievements);
    if (next.levelsWon >= 1) {
      unlocked.add('first_victory');
    }
    if (next.levelsWon >= 10) {
      unlocked.add('levels_10');
    }
    if (next.levelsWon >= 50) {
      unlocked.add('levels_50');
    }
    if (next.levelsWon >= 100) {
      unlocked.add('levels_100');
    }
    if (next.echoesLifetime >= 100) {
      unlocked.add('echoes_100');
    }
    if (next.echoesLifetime >= 1000) {
      unlocked.add('echoes_1000');
    }
    final updated = next.copyWith(unlockedAchievements: unlocked);
    await _persist(updated);
    state = AsyncData(updated);
  }

  Future<void> _persist(MissionsState next) async {
    final storage = ref.read(storageProvider);
    await storage.writeString(
      achievementsStorageKey,
      next.unlockedAchievements.join(','),
    );
    await storage.writeString(
      missionsStorageKey,
      jsonEncode({
        'echoes': next.echoesLifetime,
        'levels': next.levelsWon,
        'missionEchoes': next.missionEchoes,
      }),
    );
  }
}

final missionsControllerProvider =
    AutoDisposeAsyncNotifierProvider<MissionsController, MissionsState>(
  MissionsController.new,
);
