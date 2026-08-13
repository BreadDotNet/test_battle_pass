import 'package:battle_pass/src/core/navigation/app_route_paths.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TasksPage extends StatelessWidget {
  const TasksPage({super.key});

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
          body: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF242738), Color(0xFF11131E)],
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: SizedBox(
                      width: 720,
                      height: 200,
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
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.assignment_turned_in_outlined,
                                size: 64,
                                color: BattlePassDesign.gold,
                              ),
                              const SizedBox(width: 24),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Задания',
                                      style: BattlePassDesign.semibold42(),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Полный список пока недоступен. Текущее задание и награда показаны в Battle Pass.',
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: BattlePassDesign.regular22(
                                        BattlePassDesign.primaryText.withValues(
                                          alpha: 0.62,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 24),
                              SizedBox(
                                width: 170,
                                height: 64,
                                child: FilledButton.icon(
                                  onPressed: () => _goBack(context),
                                  style: FilledButton.styleFrom(
                                    backgroundColor: BattlePassDesign.gold,
                                    foregroundColor: BattlePassDesign.darkText,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    textStyle: BattlePassDesign.medium22(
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
        ),
      ),
    );
  }
}
