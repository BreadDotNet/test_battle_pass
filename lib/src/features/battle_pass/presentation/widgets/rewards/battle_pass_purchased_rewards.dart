import 'package:battle_pass/src/features/battle_pass/domain/battle_pass.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_motion.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_animated_reward_slot.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_final_reward_card.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_level_marker.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_level_markers.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_paged_rail_content.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_rail_arrow_painter.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_rail_controls.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_reward_gradients.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_reward_progress_line.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_level_marker_entry.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_reward_badge.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_reward_visual.dart';
import 'package:flutter/material.dart';

class BattlePassPurchasedRewards extends StatelessWidget {
  const BattlePassPurchasedRewards({
    required this.season,
    required this.rewardRailPage,
    required this.selectedRewardId,
    super.key,
  });

  final BattlePassSeason season;
  final int rewardRailPage;
  final String? selectedRewardId;

  bool get _isMaximumLevel => season.progress.hasReachedMaxLevel;

  double get _progressWidth {
    if (_isMaximumLevel) return 2072;

    final completedSteps = (season.progress.currentLevel - 4).clamp(0, 6);
    return 821 + ((2072 - 821) * (completedSteps / 6));
  }

  BattlePassReward? _availableRewardAt(int level) {
    final rewards = season.levelByNumber(level)?.allRewards ?? const [];
    for (final reward in rewards) {
      if (reward.isClaimable) return reward;
    }
    return null;
  }

  BattlePassReward? _selectableRewardAt(int level) {
    final rewards = season.levelByNumber(level)?.allRewards ?? const [];
    for (final reward in rewards) {
      if (reward.isClaimable) return reward;
    }
    for (final reward in rewards) {
      if (reward.status == RewardStatus.claimed) return reward;
    }
    return null;
  }

  bool _isClaimedAt(int level) {
    final rewards = season.levelByNumber(level)?.allRewards ?? const [];
    return rewards.isNotEmpty &&
        rewards.every((reward) => reward.status == RewardStatus.claimed);
  }

  BattlePassRewardVisual _visualFor({
    required int level,
    required String asset,
    required BattlePassRewardBadge badge,
    required Gradient gradient,
  }) {
    final availableReward = _availableRewardAt(level);
    final selectableReward = _selectableRewardAt(level);
    final isClaimed = _isClaimedAt(level);

    return BattlePassRewardVisual(
      level: level,
      asset: asset,
      badge: badge,
      gradient: gradient,
      rewardId: availableReward?.id,
      selectionRewardId: selectableReward?.id,
      large: availableReward != null,
      selected: selectableReward?.id == selectedRewardId,
      dimmed: isClaimed || level > season.progress.currentLevel + 3,
      claimed: isClaimed,
    );
  }

  @override
  Widget build(BuildContext context) {
    final visuals = [
      _visualFor(
        level: 2,
        asset: BattlePassAssets.rewardPass,
        badge: BattlePassRewardBadge.gift,
        gradient: battlePassBlueRewardGradient,
      ),
      _visualFor(
        level: 3,
        asset: BattlePassAssets.rewardRedMask,
        badge: BattlePassRewardBadge.premium,
        gradient: battlePassPremiumRewardGradient,
      ),
      _visualFor(
        level: 4,
        asset: _isMaximumLevel
            ? BattlePassAssets.rewardWhiteMask
            : BattlePassAssets.rewardHero,
        badge: BattlePassRewardBadge.gift,
        gradient: battlePassNeutralRewardGradient,
      ),
      _visualFor(
        level: 5,
        asset: BattlePassAssets.rewardBelt,
        badge: BattlePassRewardBadge.gift,
        gradient: battlePassNeutralRewardGradient,
      ),
      _visualFor(
        level: 6,
        asset: _isMaximumLevel
            ? BattlePassAssets.rewardBlueMask
            : BattlePassAssets.rewardGasMask,
        badge: BattlePassRewardBadge.gift,
        gradient: _isMaximumLevel
            ? battlePassNeutralRewardGradient
            : battlePassPremiumRewardGradient,
      ),
      _visualFor(
        level: 7,
        asset: _isMaximumLevel
            ? BattlePassAssets.rewardGrinch
            : BattlePassAssets.rewardBlueMask,
        badge: BattlePassRewardBadge.gift,
        gradient: _isMaximumLevel
            ? battlePassPremiumRewardGradient
            : battlePassNeutralRewardGradient,
      ),
      _visualFor(
        level: 8,
        asset: _isMaximumLevel
            ? BattlePassAssets.rewardGasMask
            : BattlePassAssets.rewardGrinch,
        badge: BattlePassRewardBadge.gift,
        gradient: _isMaximumLevel
            ? battlePassNeutralRewardGradient
            : battlePassPremiumRewardGradient,
      ),
    ];
    const rewardX = [86.0, 320.0, 550.0, 784.0, 1018.0, 1252.0, 1486.0];

    return Stack(
      children: [
        Positioned.fill(
          child: BattlePassPagedRailContent(
            page: rewardRailPage,
            child: Stack(
              children: [
                for (var index = 0; index < visuals.length; index++)
                  Positioned(
                    left: rewardX[index],
                    top: 64,
                    width: 242,
                    height: 240,
                    child: BattlePassAnimatedRewardSlot(visual: visuals[index]),
                  ),
                for (final x in const [
                  310.0,
                  544.0,
                  778.0,
                  1012.0,
                  1246.0,
                  1480.0,
                ])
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
                Positioned(
                  left: 6,
                  top: 325,
                  width: 2072,
                  height: 10,
                  child: BattlePassRewardProgressLine(
                    filledWidth: _progressWidth,
                  ),
                ),
                Positioned.fill(
                  child: BattlePassLevelMarkers(
                    entries: List.generate(
                      7,
                      (index) => BattlePassLevelMarkerEntry(
                        left: 106 + (index * 234),
                        level: index + 2,
                        active:
                            _isMaximumLevel ||
                            index + 2 <= season.progress.currentLevel,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        BattlePassRailControls(page: rewardRailPage),
        Positioned(
          left: 1652,
          top: 70,
          width: 242,
          height: 220,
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
            child: BattlePassFinalRewardCard(
              key: ValueKey(_isMaximumLevel),
              claimed: _isClaimedAt(10),
              rewardId: _availableRewardAt(10)?.id,
            ),
          ),
        ),
        Positioned(
          left: 1743,
          top: 300,
          width: 60,
          height: 60,
          child: BattlePassLevelMarker(
            level: '10',
            active: _isMaximumLevel,
            maximum: _isMaximumLevel,
          ),
        ),
      ],
    );
  }
}
