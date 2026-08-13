import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_motion.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_large_reward_card.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_small_reward_card.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_reward_visual.dart';
import 'package:flutter/material.dart';

class BattlePassAnimatedRewardSlot extends StatelessWidget {
  const BattlePassAnimatedRewardSlot({required this.visual, super.key});

  final BattlePassRewardVisual visual;

  @override
  Widget build(BuildContext context) {
    final transitionKey = [
      visual.level,
      visual.asset,
      visual.large,
      visual.dimmed,
      visual.claimed,
      visual.rewardId,
      visual.selectionRewardId,
    ].join('|');

    return AnimatedSwitcher(
      duration: BattlePassMotion.transitionDuration(context),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeOut,
      layoutBuilder: (currentChild, previousChildren) {
        return Stack(
          fit: StackFit.expand,
          children: [...previousChildren, ?currentChild],
        );
      },
      child: Semantics(
        key: ValueKey(transitionKey),
        button: visual.selectionRewardId != null,
        label: 'Награда уровня ${visual.level}',
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: visual.selectionRewardId == null
              ? null
              : () {
                  BattlePassCubit.i(
                    context,
                  ).selectReward(visual.selectionRewardId!);
                },
          child: SizedBox(
            width: 242,
            height: 240,
            child: Padding(
              padding: EdgeInsets.only(top: visual.large ? 6 : 0),
              child: Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                  width: 242,
                  height: visual.large ? 220 : 240,
                  child: visual.large
                      ? BattlePassLargeRewardCard(visual: visual)
                      : BattlePassSmallRewardCard(visual: visual),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
