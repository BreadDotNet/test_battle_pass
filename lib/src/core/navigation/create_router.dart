import 'package:battle_pass/src/core/navigation/app_route_paths.dart';
import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_provider.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/pages/battle_pass_closed_page.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/pages/battle_pass_page.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/pages/host_feature_placeholder_page.dart';
import 'package:battle_pass/src/features/tasks/presentation/pages/tasks_page.dart';
import 'package:go_router/go_router.dart';

GoRouter createRouter() {
  return GoRouter(
    initialLocation: AppRoutePaths.battlePass,
    routes: [
      GoRoute(
        path: AppRoutePaths.battlePass,
        builder: (context, state) =>
            const BattlePassProvider(child: BattlePassPage()),
      ),
      GoRoute(
        path: AppRoutePaths.tasks,
        builder: (context, state) => const TasksPage(),
      ),
      GoRoute(
        path: AppRoutePaths.battlePassClosed,
        builder: (context, state) => const BattlePassClosedPage(),
      ),
      GoRoute(
        path: AppRoutePaths.hostFeature,
        builder: (context, state) => HostFeaturePlaceholderPage(
          featureId: state.pathParameters['featureId'] ?? '',
        ),
      ),
    ],
  );
}
