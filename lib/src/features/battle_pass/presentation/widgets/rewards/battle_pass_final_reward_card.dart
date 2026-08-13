import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_claim_reward_button.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_reward_badge_view.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_reward_badge.dart';
import 'package:flutter/material.dart';

class BattlePassFinalRewardCard extends StatelessWidget {
  const BattlePassFinalRewardCard({
    this.claimed = false,
    this.rewardId,
    super.key,
  });

  final bool claimed;
  final String? rewardId;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: claimed ? 0.55 : 1,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0, 0.52, 1],
                  colors: [
                    Color(0xFF2C2323),
                    Color(0xFF432723),
                    Color(0xFF7A2C00),
                  ],
                ),
                border: Border.all(
                  color: claimed
                      ? BattlePassDesign.primaryText
                      : const Color(0xFFF48025),
                  width: 4,
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: claimed
                    ? null
                    : const [
                        BoxShadow(color: Color(0x99FF5C00), blurRadius: 24),
                      ],
              ),
            ),
          ),
          Positioned(
            left: 29.333,
            top: 18.333,
            width: 183.333,
            height: 183.333,
            child: Image.asset(
              BattlePassAssets.finalVehicle,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.high,
            ),
          ),
          const Positioned(
            left: 34,
            top: 10,
            width: 55,
            height: 50,
            child: BattlePassRewardBadgeView(
              type: BattlePassRewardBadge.premium,
            ),
          ),
          if (claimed)
            const Positioned(
              right: 12,
              top: 18,
              child: Icon(
                Icons.done_all_rounded,
                size: 48,
                color: BattlePassDesign.success,
              ),
            ),
          if (rewardId case final rewardId?)
            Positioned(
              left: 22,
              bottom: 10,
              width: 198,
              height: 60,
              child: BattlePassClaimRewardButton(
                onPressed: () {
                  BattlePassCubit.i(context).claimReward(rewardId);
                },
              ),
            ),
        ],
      ),
    );
  }
}
