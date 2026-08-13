import 'package:battle_pass/src/core/navigation/app_route_paths.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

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

    return PopScope(
      canPop: canPop,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !canPop) {
          context.go(AppRoutePaths.battlePass);
        }
      },
      child: Scaffold(
        backgroundColor: BattlePassDesign.sidebarSystemBackdrop,
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF242738), Color(0xFF11131E)],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Padding(
                  padding: const EdgeInsets.all(40),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: const Color(0xFF212331).withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: BattlePassDesign.primaryText.withValues(
                          alpha: 0.12,
                        ),
                        width: 2,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x66000000),
                          blurRadius: 36,
                          offset: Offset(0, 18),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(52, 44, 52, 48),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.assignment_turned_in_outlined,
                            size: 72,
                            color: BattlePassDesign.gold,
                          ),
                          const SizedBox(height: 22),
                          Text('Задания', style: BattlePassDesign.semibold48()),
                          const SizedBox(height: 14),
                          Text(
                            'Полный список заданий пока недоступен. Текущее задание и его награда показаны на экране Battle Pass.',
                            textAlign: TextAlign.center,
                            style: BattlePassDesign.medium26(
                              BattlePassDesign.primaryText.withValues(
                                alpha: 0.62,
                              ),
                            ),
                          ),
                          const SizedBox(height: 36),
                          SizedBox(
                            width: 320,
                            height: 74,
                            child: FilledButton.icon(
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
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
