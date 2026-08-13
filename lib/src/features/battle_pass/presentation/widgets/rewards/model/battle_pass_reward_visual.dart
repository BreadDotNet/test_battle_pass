import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_reward_badge.dart';
import 'package:flutter/material.dart';

class BattlePassRewardVisual {
  const BattlePassRewardVisual({
    required this.level,
    required this.asset,
    required this.amount,
    required this.badge,
    required this.gradient,
    this.large = false,
    this.selected = false,
    this.dimmed = false,
    this.claimed = false,
    this.rewardId,
    this.selectionRewardId,
  });

  final int level;
  final String asset;
  final int amount;
  final BattlePassRewardBadge badge;
  final Gradient gradient;
  final bool large;
  final bool selected;
  final bool dimmed;
  final bool claimed;
  final String? rewardId;
  final String? selectionRewardId;
}
