import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_crown.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_information_button.dart';
import 'package:flutter/material.dart';

class BattlePassLockedHeroCaption extends StatelessWidget {
  const BattlePassLockedHeroCaption({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          width: 324,
          height: 39,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: BattlePassDesign.premiumGradient,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                const SizedBox(width: 12),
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
        Positioned(
          left: 55,
          top: 49,
          width: 214,
          height: 47,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Мега пак', style: BattlePassDesign.semibold36()),
              const Spacer(),
              const BattlePassInformationButton(
                title: 'Мега пак',
                description:
                    'Финальный набор Battle Pass. Купите премиум и повышайте уровень, чтобы открыть его.',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
