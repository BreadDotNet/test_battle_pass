import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_season.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/model/battle_pass_view_state.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_pressable.dart';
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
      child: Stack(
        children: [
          const Positioned(
            top: 110,
            width: 400,
            height: 290,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0x99212331),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
              ),
            ),
          ),
          const Positioned(
            width: 400,
            height: 110,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0x99353847),
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
            ),
          ),
          Positioned(
            left: 30,
            top: 7,
            width: 96,
            height: 96,
            child: Image.asset(
              BattlePassAssets.taskExperience,
              fit: BoxFit.fill,
              filterQuality: FilterQuality.high,
            ),
          ),
          Positioned(
            left: 138,
            top: 29,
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
          Positioned(
            left: 248,
            top: 27,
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
          Positioned(
            left: 40,
            top: isMaximumLevel ? 141 : 154,
            width: 320,
            height: isMaximumLevel ? 78 : 52,
            child: Text(
              task.description,
              style: BattlePassDesign.medium22(
                BattlePassDesign.primaryText.withValues(alpha: 0.6),
              ),
              maxLines: 2,
            ),
          ),
          const Positioned(
            left: 40,
            top: 256,
            width: 320,
            height: 8,
            child: _TaskPager(),
          ),
          Positioned(
            left: 40,
            top: 290,
            width: 320,
            height: 74,
            child: _TaskAction(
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
    );
  }
}

class _TaskAction extends StatelessWidget {
  const _TaskAction({
    required this.isMaximumLevel,
    required this.hasAvailableReward,
    required this.canClaimTaskExperience,
    required this.taskExperienceClaimed,
    required this.onOpenTasks,
    required this.taskId,
    required this.onClaimTaskExperience,
  });

  final bool isMaximumLevel;
  final bool hasAvailableReward;
  final bool canClaimTaskExperience;
  final bool taskExperienceClaimed;
  final String taskId;
  final VoidCallback onOpenTasks;
  final ValueChanged<String> onClaimTaskExperience;

  @override
  Widget build(BuildContext context) {
    if (isMaximumLevel) {
      return BattlePassPressable(
        semanticLabel: taskExperienceClaimed
            ? 'Опыт задания получен'
            : !canClaimTaskExperience
            ? 'Задание ещё не выполнено'
            : 'Забрать опыт задания',
        onPressed: canClaimTaskExperience
            ? () => onClaimTaskExperience(taskId)
            : null,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: taskExperienceClaimed
                  ? const [Color(0xFF3A7350), Color(0xFF315F43)]
                  : const [Color(0xFF56B877), Color(0xFF449660)],
            ),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: Text(
              taskExperienceClaimed
                  ? 'Опыт получен'
                  : canClaimTaskExperience
                  ? 'Забрать опыт'
                  : 'Задание не выполнено',
              style: BattlePassDesign.medium26(),
            ),
          ),
        ),
      );
    }

    return BattlePassPressable(
      semanticLabel: 'Открыть задания',
      onPressed: onOpenTasks,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: BattlePassDesign.primaryText.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.assignment_turned_in_outlined,
                  size: 30,
                  color: BattlePassDesign.primaryText,
                ),
                const SizedBox(width: 16),
                Text('Задания', style: BattlePassDesign.medium26()),
              ],
            ),
            if (hasAvailableReward)
              const Positioned(right: 10, top: -5, child: _AttentionBadge()),
          ],
        ),
      ),
    );
  }
}

class _AttentionBadge extends StatelessWidget {
  const _AttentionBadge();

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: 0.12,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFFFFC431),
          borderRadius: BorderRadius.circular(9),
          boxShadow: const [
            BoxShadow(color: Color(0x99FF8A00), blurRadius: 12),
          ],
        ),
        child: SizedBox(
          width: 32,
          height: 34,
          child: Center(
            child: Text(
              '!',
              style: BattlePassDesign.semibold36(BattlePassDesign.darkText),
            ),
          ),
        ),
      ),
    );
  }
}

class _TaskPager extends StatelessWidget {
  const _TaskPager();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        5,
        (index) => DecoratedBox(
          decoration: BoxDecoration(
            color: BattlePassDesign.primaryText.withValues(
              alpha: index == 0 ? 0.6 : 0.1,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          child: const SizedBox(width: 54, height: 8),
        ),
      ),
    );
  }
}
