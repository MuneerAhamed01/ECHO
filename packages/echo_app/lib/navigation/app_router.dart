import 'package:echo_app/features/game/presentation/screens/game_screen.dart';
import 'package:echo_app/features/home/presentation/screens/home_screen.dart';
import 'package:echo_app/features/settings/presentation/screens/settings_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/play/:levelId',
        builder: (context, state) {
          final levelId = state.pathParameters['levelId'] ?? 'level-1';
          return GameScreen(levelId: levelId);
        },
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});
