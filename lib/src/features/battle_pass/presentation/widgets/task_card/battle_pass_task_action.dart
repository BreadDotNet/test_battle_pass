import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_pressable.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/task_card/battle_pass_attention_badge.dart';
import 'package:flutter/material.dart';

class BattlePassTaskAction extends StatelessWidget {
  const BattlePassTaskAction({
    required this.isMaximumLevel,
    required this.hasAvailableReward,
    required this.canClaimTaskExperience,
    required this.taskExperienceClaimed,
    required this.onOpenTasks,
    required this.taskId,
    required this.onClaimTaskExperience,
    super.key,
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
              const Positioned(
                right: 10,
                top: -5,
                child: BattlePassAttentionBadge(),
              ),
          ],
        ),
      ),
    );
  }
}
