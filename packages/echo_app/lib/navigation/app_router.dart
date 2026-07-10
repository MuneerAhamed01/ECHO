import 'package:echo_app/features/campaign/presentation/screens/world_map_screen.dart';
import 'package:echo_app/features/economy/presentation/screens/shop_screen.dart';
import 'package:echo_app/features/game/presentation/screens/game_screen.dart';
import 'package:echo_app/features/home/presentation/screens/home_screen.dart';
import 'package:echo_app/features/level_select/presentation/screens/level_select_screen.dart';
import 'package:echo_app/features/missions/presentation/screens/missions_screen.dart';
import 'package:echo_app/features/modes/presentation/screens/daily_challenge_screen.dart';
import 'package:echo_app/features/modes/presentation/screens/endless_screen.dart';
import 'package:echo_app/features/settings/presentation/screens/settings_screen.dart';
import 'package:echo_app/features/stats/presentation/screens/stats_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/worlds',
        builder: (context, state) => const WorldMapScreen(),
      ),
      GoRoute(
        path: '/levels',
        builder: (context, state) {
          final worldId = state.uri.queryParameters['world'];
          return LevelSelectScreen(worldId: worldId);
        },
      ),
      GoRoute(
        path: '/play/:levelId',
        builder: (context, state) {
          final levelId = state.pathParameters['levelId'] ?? 'level_001';
          return GameScreen(levelId: levelId);
        },
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/missions',
        builder: (context, state) => const MissionsScreen(),
      ),
      GoRoute(
        path: '/shop',
        builder: (context, state) => const ShopScreen(),
      ),
      GoRoute(
        path: '/stats',
        builder: (context, state) => const StatsScreen(),
      ),
      GoRoute(
        path: '/daily',
        builder: (context, state) => const DailyChallengeScreen(),
      ),
      GoRoute(
        path: '/endless',
        builder: (context, state) => const EndlessScreen(),
      ),
    ],
  );
});
