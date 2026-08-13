import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:flutter/material.dart';

class BattlePassPremiumRewardsLabel extends StatelessWidget {
  const BattlePassPremiumRewardsLabel({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x4DE29432),
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [
          BoxShadow(color: Color(0x22FF5C00), blurRadius: 14.4),
        ],
      ),
      child: Center(
        child: Text(
          'Получи все сразу!',
          style: BattlePassDesign.medium30(BattlePassDesign.gold),
        ),
      ),
    );
  }
}
