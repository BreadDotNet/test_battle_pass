import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_quantity_badge.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_reward_badge_view.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_reward_visual.dart';
import 'package:flutter/material.dart';

class BattlePassSmallRewardCard extends StatelessWidget {
  const BattlePassSmallRewardCard({required this.visual, super.key});

  final BattlePassRewardVisual visual;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Opacity(
          opacity: visual.dimmed ? 0.3 : 1,
          child: Stack(
            children: [
              Positioned(
                left: 21,
                top: 28,
                width: 200,
                height: 184,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: visual.gradient,
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
              Positioned(
                left: 45,
                top: 44,
                width: 152,
                height: 152,
                child: Image.asset(
                  visual.asset,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                ),
              ),
              Positioned(
                left: 47,
                top: 38,
                width: 55,
                height: 50,
                child: BattlePassRewardBadgeView(type: visual.badge),
              ),
              const Positioned(
                left: 124,
                top: 164,
                width: 69,
                height: 36,
                child: BattlePassQuantityBadge(),
              ),
            ],
          ),
        ),
        if (visual.selected)
          Positioned(
            left: 21,
            top: 28,
            width: 200,
            height: 184,
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(
                  color: BattlePassDesign.primaryText,
                  width: 4,
                ),
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
        if (visual.claimed)
          const Positioned(
            left: 158,
            top: 34,
            width: 48,
            height: 48,
            child: Icon(
              Icons.done_all_rounded,
              size: 48,
              color: BattlePassDesign.success,
            ),
          ),
      ],
    );
  }
}
