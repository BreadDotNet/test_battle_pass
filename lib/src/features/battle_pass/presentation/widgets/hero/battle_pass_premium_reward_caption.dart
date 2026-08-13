import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_crown.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_information_button.dart';
import 'package:flutter/material.dart';

class BattlePassPremiumRewardCaption extends StatelessWidget {
  const BattlePassPremiumRewardCaption({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Positioned(
          top: 0,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: BattlePassDesign.premiumGradient,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const BattlePassCrown(
                    color: BattlePassDesign.darkText,
                    size: 30,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Доступно с прокачкой!',
                    style: BattlePassDesign.medium22(BattlePassDesign.darkText),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 49,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '«Роковая женщина» или «Босс мафии»',
                style: BattlePassDesign.semibold36(),
              ),
              const SizedBox(width: 16),
              const BattlePassInformationButton(
                title: 'Награда за прокачку',
                description:
                    'При достижении нужного уровня можно выбрать одну из двух премиальных наград.',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
