import 'package:battle_pass/src/core/navigation/app_route_paths.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HostFeaturePlaceholderPage extends StatelessWidget {
  const HostFeaturePlaceholderPage({required this.featureId, super.key});

  final String featureId;

  static const _featureTitles = {
    'event': 'Ивент',
    'newcomer-calendar': 'Календарь новичка',
    'after-lessons': 'После уроков',
    'invite-friend': 'Пригласи друга',
    'promo-code': 'Промокод',
  };

  String get _title => _featureTitles[featureId] ?? 'Раздел игры';

  void _goBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
      return;
    }

    context.go(AppRoutePaths.battlePass);
  }

  @override
  Widget build(BuildContext context) {
    final canPop = context.canPop();

    return MediaQuery.withNoTextScaling(
      child: PopScope(
        canPop: canPop,
        onPopInvokedWithResult: (didPop, result) {
          if (!didPop && !canPop) {
            context.go(AppRoutePaths.battlePass);
          }
        },
        child: Scaffold(
          backgroundColor: BattlePassDesign.sidebarSystemBackdrop,
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                spacing: 8,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.extension_outlined,
                    size: 76,
                    color: BattlePassDesign.primaryText.withValues(alpha: 0.68),
                  ),
                  Text(
                    _title,
                    textAlign: TextAlign.center,
                    style: BattlePassDesign.semibold48(),
                  ),
                  Text(
                    'Этот раздел пока недоступен. Вернитесь в Battle Pass и продолжите прокачку.',
                    textAlign: TextAlign.center,
                    style: BattlePassDesign.medium26(
                      BattlePassDesign.primaryText.withValues(alpha: 0.6),
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: () => _goBack(context),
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
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: const Text('Назад'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
