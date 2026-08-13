import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/hero/battle_pass_premium_reward_caption.dart';
import 'package:flutter/material.dart';

class BattlePassPremiumRewardHero extends StatelessWidget {
  const BattlePassPremiumRewardHero({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 1019,
          top: 68,
          width: 512,
          height: 512,
          child: Image.asset(
            BattlePassAssets.rewardHero,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
          ),
        ),
        const Positioned(
          left: 922,
          top: 595,
          width: 758,
          height: 96,
          child: BattlePassPremiumRewardCaption(),
        ),
      ],
    );
  }
}
