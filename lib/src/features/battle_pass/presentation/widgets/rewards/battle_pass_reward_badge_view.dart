import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_crown.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_reward_badge.dart';
import 'package:flutter/material.dart';

class BattlePassRewardBadgeView extends StatelessWidget {
  const BattlePassRewardBadgeView({required this.type, super.key});

  final BattlePassRewardBadge type;

  @override
  Widget build(BuildContext context) {
    final isPremium = type == BattlePassRewardBadge.premium;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: isPremium ? BattlePassDesign.premiumGradient : null,
        color: isPremium ? null : const Color(0x9918191F),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: isPremium
            ? const BattlePassCrown(color: BattlePassDesign.darkText, size: 37)
            : Icon(
                Icons.card_giftcard_rounded,
                size: 34,
                color: BattlePassDesign.primaryText.withValues(alpha: 0.6),
              ),
      ),
    );
  }
}
