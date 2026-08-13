import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_pressable.dart';
import 'package:flutter/material.dart';

class BattlePassClaimRewardButton extends StatelessWidget {
  const BattlePassClaimRewardButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return BattlePassPressable(
      semanticLabel: 'Забрать награду',
      borderRadius: BorderRadius.circular(18),
      onPressed: onPressed,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF56B877), Color(0xFF449660)],
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Text('Забрать', style: BattlePassDesign.medium26()),
        ),
      ),
    );
  }
}
