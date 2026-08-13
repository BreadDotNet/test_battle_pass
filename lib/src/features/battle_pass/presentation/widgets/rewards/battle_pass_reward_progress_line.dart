import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_motion.dart';
import 'package:flutter/material.dart';

class BattlePassRewardProgressLine extends StatelessWidget {
  const BattlePassRewardProgressLine({required this.filledWidth, super.key});

  final double filledWidth;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: filledWidth, end: filledWidth),
      duration: BattlePassMotion.smartDuration(context),
      curve: Curves.easeOut,
      builder: (context, animatedWidth, child) {
        return Stack(
          children: [
            const Positioned.fill(
              child: ColoredBox(color: BattlePassDesign.background),
            ),
            Positioned(
              left: 0,
              width: animatedWidth,
              height: 10,
              child: child!,
            ),
          ],
        );
      },
      child: const ColoredBox(color: BattlePassDesign.progress),
    );
  }
}
