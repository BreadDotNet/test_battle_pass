import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:flutter/material.dart';

class BattlePassAttentionBadge extends StatelessWidget {
  const BattlePassAttentionBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: 0.12,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFFFFC431),
          borderRadius: BorderRadius.circular(9),
          boxShadow: const [
            BoxShadow(color: Color(0x99FF8A00), blurRadius: 12),
          ],
        ),
        child: SizedBox(
          width: 32,
          height: 34,
          child: Center(
            child: Text(
              '!',
              style: BattlePassDesign.semibold36(BattlePassDesign.darkText),
            ),
          ),
        ),
      ),
    );
  }
}
