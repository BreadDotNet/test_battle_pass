import 'package:battle_pass/src/features/battle_pass/presentation/widgets/hero/battle_pass_blurred_glow.dart';
import 'package:flutter/material.dart';

class BattlePassLockedHeroGlow extends StatelessWidget {
  const BattlePassLockedHeroGlow({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: const [
        Positioned(
          left: 1110,
          top: 260,
          width: 320,
          height: 320,
          child: BattlePassBlurredGlow(color: Color(0x558BFFFF), sigma: 106.85),
        ),
        Positioned(
          left: 1091,
          top: 241,
          width: 358,
          height: 358,
          child: BattlePassBlurredGlow(color: Color(0x2EFFFFFF), sigma: 61.2),
        ),
        Positioned(
          left: 1091,
          top: 241,
          width: 358,
          height: 358,
          child: BattlePassBlurredGlow(color: Color(0x1FFFFFFF), sigma: 83.6),
        ),
      ],
    );
  }
}
