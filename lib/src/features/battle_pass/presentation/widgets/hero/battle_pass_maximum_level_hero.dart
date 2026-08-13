import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_information_button.dart';
import 'package:flutter/material.dart';

class BattlePassMaximumLevelHero extends StatelessWidget {
  const BattlePassMaximumLevelHero({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 1006,
          top: 85,
          width: 521,
          height: 521,
          child: Image.asset(
            BattlePassAssets.maximumLevelHero,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
          ),
        ),
        Positioned(
          left: 1160.5,
          top: 644,
          width: 214,
          height: 47,
          child: Row(
            children: [
              Text('Мега пак', style: BattlePassDesign.semibold36()),
              const Spacer(),
              const BattlePassInformationButton(
                title: 'Мега пак',
                description:
                    'Финальный набор наград сезона, доступный на максимальном уровне Battle Pass.',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
