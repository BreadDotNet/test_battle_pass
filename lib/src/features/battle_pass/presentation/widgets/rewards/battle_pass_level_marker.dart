import 'dart:math' as math;

import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_motion.dart';
import 'package:flutter/material.dart';

class BattlePassLevelMarker extends StatelessWidget {
  const BattlePassLevelMarker({
    required this.level,
    this.active = false,
    this.maximum = false,
    super.key,
  });

  final String level;
  final bool active;
  final bool maximum;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Transform.rotate(
          angle: math.pi / 4,
          child: AnimatedContainer(
            duration: BattlePassMotion.smartDuration(context),
            curve: Curves.easeOut,
            decoration: BoxDecoration(
              color: maximum
                  ? const Color(0xFFBF1DE5)
                  : active
                  ? BattlePassDesign.progress
                  : BattlePassDesign.background,
              borderRadius: BorderRadius.circular(8),
            ),
            width: 42.43,
            height: 42.43,
          ),
        ),
        Text(level, style: BattlePassDesign.medium22()),
      ],
    );
  }
}
