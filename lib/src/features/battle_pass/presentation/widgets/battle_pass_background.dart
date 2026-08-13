import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:flutter/material.dart';

class BattlePassBackground extends StatelessWidget {
  const BattlePassBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          BattlePassAssets.background,
          fit: BoxFit.cover,
          alignment: Alignment.center,
          filterQuality: FilterQuality.high,
        ),
        const Align(
          alignment: Alignment.bottomCenter,
          child: FractionallySizedBox(
            widthFactor: 1,
            heightFactor: 440 / 1080,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0, 0.5, 1],
                  colors: [
                    Color(0x001D0502),
                    Color(0xB3360D03),
                    Color(0xFF220402),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
