import 'package:battle_pass/src/features/battle_pass/domain/battle_pass.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_motion.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/model/battle_pass_view_state.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_locked_rewards.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_purchased_rewards.dart';
import 'package:flutter/material.dart';

class BattlePassRewards extends StatelessWidget {
  const BattlePassRewards({
    required this.season,
    required this.rewardRailPage,
    required this.selectedRewardId,
    super.key,
  });

  final BattlePassSeason season;
  final int rewardRailPage;
  final String? selectedRewardId;

  @override
  Widget build(BuildContext context) {
    final isLocked = season.viewState == BattlePassViewState.premiumLocked;

    return ClipRect(
      child: SizedBox(
        width: 1894,
        height: 360,
        child: AnimatedSwitcher(
          duration: BattlePassMotion.transitionDuration(context),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeOut,
          layoutBuilder: (currentChild, previousChildren) {
            return Stack(
              fit: StackFit.expand,
              children: [...previousChildren, ?currentChild],
            );
          },
          transitionBuilder: (child, animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: KeyedSubtree(
            key: ValueKey(isLocked),
            child: isLocked
                ? BattlePassLockedRewards(rewardRailPage: rewardRailPage)
                : BattlePassPurchasedRewards(
                    season: season,
                    rewardRailPage: rewardRailPage,
                    selectedRewardId: selectedRewardId,
                  ),
          ),
        ),
      ),
    );
  }
}
