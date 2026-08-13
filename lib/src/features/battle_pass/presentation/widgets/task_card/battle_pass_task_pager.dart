import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:flutter/material.dart';

class BattlePassTaskPager extends StatelessWidget {
  const BattlePassTaskPager({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        5,
        (index) => DecoratedBox(
          decoration: BoxDecoration(
            color: BattlePassDesign.primaryText.withValues(
              alpha: index == 0 ? 0.6 : 0.1,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          child: const SizedBox(width: 54, height: 8),
        ),
      ),
    );
  }
}
