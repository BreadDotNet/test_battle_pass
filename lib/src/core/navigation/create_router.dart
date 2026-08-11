import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_provider.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/battle_pass_placeholder_screen.dart';
import 'package:go_router/go_router.dart';

GoRouter createRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) =>
            const BattlePassProvider(child: BattlePassPlaceholderScreen()),
      ),
    ],
  );
}
