import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:flutter/material.dart';

class BattlePassPanelTitle extends StatelessWidget {
  const BattlePassPanelTitle({
    required this.title,
    required this.subtitle,
    super.key,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: BattlePassDesign.semibold36(BattlePassDesign.gold),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: BattlePassDesign.medium26(
            BattlePassDesign.primaryText.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }
}
