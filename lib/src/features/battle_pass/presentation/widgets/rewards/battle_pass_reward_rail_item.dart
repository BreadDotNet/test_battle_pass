import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_animated_reward_slot.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_level_marker.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_rail_arrow_painter.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_reward_rail_entry.dart';
import 'package:flutter/material.dart';

class BattlePassRewardRailItem extends StatelessWidget {
  const BattlePassRewardRailItem({required this.entry, super.key});

  final BattlePassRewardRailEntry entry;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: entry.width,
      height: 360,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: entry.cardLeft,
            top: entry.cardTop,
            width: 242,
            height: 240,
            child: BattlePassAnimatedRewardSlot(visual: entry.visual),
          ),
          if (entry.showsConnector)
            Positioned(
              left: entry.connectorLeft,
              top: 174,
              width: 12,
              height: 20,
              child: CustomPaint(
                painter: BattlePassRailArrowPainter(
                  BattlePassDesign.primaryText.withValues(alpha: 0.2),
                ),
              ),
            ),
          if (entry.showsLevelMarker)
            Positioned(
              left: entry.markerLeft,
              top: 300,
              width: 60,
              height: 60,
              child: BattlePassLevelMarker(
                level: '${entry.markerLevel ?? entry.level}',
                active: entry.levelActive,
                maximum: entry.levelMaximum,
              ),
            ),
        ],
      ),
    );
  }
}
