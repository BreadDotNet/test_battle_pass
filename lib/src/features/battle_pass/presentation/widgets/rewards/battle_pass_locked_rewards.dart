import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_final_reward_card.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_level_marker.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_level_markers.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_paged_rail_content.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_premium_rewards_label.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_rail_arrow_painter.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_rail_controls.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_reward_gradients.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_reward_progress_line.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_small_reward_card.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_level_marker_entry.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_reward_badge.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_reward_visual.dart';
import 'package:flutter/material.dart';

class BattlePassLockedRewards extends StatelessWidget {
  const BattlePassLockedRewards({required this.rewardRailPage, super.key});

  final int rewardRailPage;

  static const _rewardX = [
    0.0,
    202.0,
    404.0,
    638.0,
    872.0,
    1106.0,
    1340.0,
    1574.0,
  ];
  static const _arrowX = [636.0, 870.0, 1104.0, 1338.0, 1572.0];
  static const _rewards = [
    BattlePassRewardVisual(
      level: 1,
      asset: BattlePassAssets.rewardBelt,
      badge: BattlePassRewardBadge.premium,
      gradient: battlePassNeutralRewardGradient,
    ),
    BattlePassRewardVisual(
      level: 1,
      asset: BattlePassAssets.rewardBag,
      badge: BattlePassRewardBadge.premium,
      gradient: battlePassBlueRewardGradient,
    ),
    BattlePassRewardVisual(
      level: 2,
      asset: BattlePassAssets.rewardFuel,
      badge: BattlePassRewardBadge.premium,
      gradient: battlePassPremiumRewardGradient,
      selected: true,
    ),
    BattlePassRewardVisual(
      level: 2,
      asset: BattlePassAssets.rewardLollipop,
      badge: BattlePassRewardBadge.gift,
      gradient: battlePassNeutralRewardGradient,
      dimmed: true,
      claimed: true,
    ),
    BattlePassRewardVisual(
      level: 3,
      asset: BattlePassAssets.rewardPass,
      badge: BattlePassRewardBadge.gift,
      gradient: battlePassNeutralRewardGradient,
    ),
    BattlePassRewardVisual(
      level: 3,
      asset: BattlePassAssets.rewardRedMask,
      badge: BattlePassRewardBadge.premium,
      gradient: battlePassPremiumRewardGradient,
    ),
    BattlePassRewardVisual(
      level: 4,
      asset: BattlePassAssets.rewardWhiteMask,
      badge: BattlePassRewardBadge.gift,
      gradient: battlePassNeutralRewardGradient,
    ),
    BattlePassRewardVisual(
      level: 4,
      asset: BattlePassAssets.rewardBelt,
      badge: BattlePassRewardBadge.gift,
      gradient: battlePassNeutralRewardGradient,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: BattlePassPagedRailContent(
            page: rewardRailPage,
            child: Stack(
              children: [
                for (var index = 0; index < _rewards.length; index++)
                  Positioned(
                    left: _rewardX[index],
                    top: 64,
                    width: 242,
                    height: 240,
                    child: BattlePassSmallRewardCard(visual: _rewards[index]),
                  ),
                for (final x in _arrowX)
                  Positioned(
                    left: x,
                    top: 174,
                    width: 12,
                    height: 20,
                    child: CustomPaint(
                      painter: BattlePassRailArrowPainter(
                        BattlePassDesign.primaryText.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                const Positioned(
                  left: 761,
                  top: 325,
                  width: 2072,
                  height: 10,
                  child: BattlePassRewardProgressLine(filledWidth: 353),
                ),
                const Positioned(
                  left: 6,
                  top: 300,
                  width: 596,
                  height: 60,
                  child: BattlePassPremiumRewardsLabel(),
                ),
                const Positioned.fill(
                  child: BattlePassLevelMarkers(
                    entries: [
                      BattlePassLevelMarkerEntry(
                        left: 728,
                        level: 1,
                        active: true,
                      ),
                      BattlePassLevelMarkerEntry(
                        left: 960,
                        level: 2,
                        active: true,
                      ),
                      BattlePassLevelMarkerEntry(left: 1192, level: 3),
                      BattlePassLevelMarkerEntry(left: 1424, level: 4),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        BattlePassRailControls(page: rewardRailPage),
        const Positioned(
          left: 1652,
          top: 70,
          width: 242,
          height: 220,
          child: BattlePassFinalRewardCard(),
        ),
        const Positioned(
          left: 1743,
          top: 300,
          width: 60,
          height: 60,
          child: BattlePassLevelMarker(level: '10'),
        ),
      ],
    );
  }
}
