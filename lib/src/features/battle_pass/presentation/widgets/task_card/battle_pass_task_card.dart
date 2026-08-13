import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_season.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/model/battle_pass_view_state.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/task_card/battle_pass_task_action.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/task_card/battle_pass_task_pager.dart';
import 'package:flutter/material.dart';

class BattlePassTaskCard extends StatelessWidget {
  const BattlePassTaskCard({
    required this.season,
    required this.onOpenTasks,
    required this.onClaimTaskExperience,
    super.key,
  });

  final BattlePassSeason season;
  final VoidCallback onOpenTasks;
  final ValueChanged<String> onClaimTaskExperience;

  @override
  Widget build(BuildContext context) {
    final viewState = season.viewState;
    final isMaximumLevel = viewState == BattlePassViewState.maximumLevel;
    final task = season.featuredTask;
    final hasAvailableReward =
        viewState == BattlePassViewState.premiumRewardAvailable;
    final completedTasks = switch (viewState) {
      BattlePassViewState.premiumLocked => 3,
      BattlePassViewState.premiumRewardAvailable ||
      BattlePassViewState.premiumPurchased ||
      BattlePassViewState.maximumLevel => 5,
    };

    return SizedBox(
      width: 400,
      height: 400,
      child: Column(
        children: [
          Container(
            width: 400,
            height: 110,
            decoration: const BoxDecoration(
              color: Color(0x99353847),
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            padding: const EdgeInsets.fromLTRB(30, 7, 40, 7),
            child: Row(
              children: [
                Image.asset(
                  BattlePassAssets.taskExperience,
                  width: 96,
                  height: 96,
                  fit: BoxFit.fill,
                  filterQuality: FilterQuality.high,
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 110,
                  height: 52,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'x ${task.rewardExperience}',
                      style: BattlePassDesign.medium26(),
                    ),
                  ),
                ),
                SizedBox(
                  width: 112,
                  height: 56,
                  child: DecoratedBox(
                    decoration: const BoxDecoration(
                      color: Color(0xFF232429),
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                    child: Center(
                      child: hasAvailableReward
                          ? const Icon(
                              Icons.done_all_rounded,
                              size: 36,
                              color: BattlePassDesign.success,
                            )
                          : Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: '$completedTasks',
                                    style: BattlePassDesign.medium26(
                                      BattlePassDesign.success,
                                    ),
                                  ),
                                  TextSpan(
                                    text: ' / 5',
                                    style: BattlePassDesign.medium26(
                                      BattlePassDesign.primaryText.withValues(
                                        alpha: 0.6,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 400,
            height: 290,
            decoration: const BoxDecoration(
              color: Color(0x99212331),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              children: [
                SizedBox(height: isMaximumLevel ? 31 : 44),
                SizedBox(
                  width: 320,
                  height: isMaximumLevel ? 78 : 52,
                  child: Text(
                    task.description,
                    style: BattlePassDesign.medium22(
                      BattlePassDesign.primaryText.withValues(alpha: 0.6),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(height: isMaximumLevel ? 37 : 50),
                const SizedBox(
                  width: 320,
                  height: 8,
                  child: BattlePassTaskPager(),
                ),
                const SizedBox(height: 26),
                SizedBox(
                  width: 320,
                  height: 74,
                  child: BattlePassTaskAction(
                    isMaximumLevel: isMaximumLevel,
                    hasAvailableReward: hasAvailableReward,
                    canClaimTaskExperience: task.canClaimExperience,
                    taskExperienceClaimed: task.experienceClaimed,
                    taskId: task.id,
                    onOpenTasks: onOpenTasks,
                    onClaimTaskExperience: onClaimTaskExperience,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
