import 'package:battle_pass/src/core/navigation/app_route_paths.dart';
import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_provider.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/battle_pass_closed_screen.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/battle_pass_screen.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/host_feature_placeholder_screen.dart';
import 'package:battle_pass/src/features/tasks/presentation/tasks_screen.dart';
import 'package:go_router/go_router.dart';

GoRouter createRouter() {
  return GoRouter(
    initialLocation: AppRoutePaths.battlePass,
    routes: [
      GoRoute(
        path: AppRoutePaths.battlePass,
        builder: (context, state) =>
            const BattlePassProvider(child: BattlePassScreen()),
      ),
      GoRoute(
        path: AppRoutePaths.tasks,
        builder: (context, state) => const TasksScreen(),
      ),
      GoRoute(
        path: AppRoutePaths.battlePassClosed,
        builder: (context, state) => const BattlePassClosedScreen(),
      ),
      GoRoute(
        path: AppRoutePaths.hostFeature,
        builder: (context, state) => HostFeaturePlaceholderScreen(
          featureId: state.pathParameters['featureId'] ?? '',
        ),
      ),
    ],
  );
}
