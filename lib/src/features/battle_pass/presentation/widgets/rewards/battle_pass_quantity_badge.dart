import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:flutter/material.dart';

class BattlePassQuantityBadge extends StatelessWidget {
  const BattlePassQuantityBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x9918191F),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Center(child: Text('x16', style: BattlePassDesign.medium26())),
    );
  }
}
