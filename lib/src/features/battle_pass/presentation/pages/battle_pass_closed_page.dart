import 'package:battle_pass/src/core/navigation/app_route_paths.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BattlePassClosedPage extends StatelessWidget {
  const BattlePassClosedPage({super.key});

  void _openBattlePass(BuildContext context) {
    if (context.canPop()) {
      context.pop();
      return;
    }

    context.go(AppRoutePaths.battlePass);
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery.withNoTextScaling(
      child: Scaffold(
        backgroundColor: BattlePassDesign.sidebarSystemBackdrop,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_circle_outline_rounded,
                  size: 80,
                  color: BattlePassDesign.primaryText.withValues(alpha: 0.72),
                ),
                Text(
                  'Боевой пропуск закрыт',
                  textAlign: TextAlign.center,
                  style: BattlePassDesign.semibold48(),
                ),
                Text(
                  'Возвращайтесь, когда будете готовы продолжить прокачку и забрать новые награды.',
                  textAlign: TextAlign.center,
                  style: BattlePassDesign.medium26(
                    BattlePassDesign.primaryText.withValues(alpha: 0.6),
                  ),
                ),
                FilledButton(
                  onPressed: () => _openBattlePass(context),
                  style: FilledButton.styleFrom(
                    backgroundColor: BattlePassDesign.gold,
                    foregroundColor: BattlePassDesign.darkText,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    textStyle: BattlePassDesign.medium26(
                      BattlePassDesign.darkText,
                    ),
                  ),
                  child: const Text('Открыть Battle Pass'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
