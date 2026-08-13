import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_pressable.dart';
import 'package:flutter/material.dart';

class BattlePassInformationButton extends StatelessWidget {
  const BattlePassInformationButton({
    required this.title,
    required this.description,
    super.key,
  });

  final String title;
  final String description;

  Future<void> _showInformation(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF212331),
        title: Text(title, style: BattlePassDesign.semibold36()),
        content: Text(
          description,
          style: BattlePassDesign.medium22(
            BattlePassDesign.primaryText.withValues(alpha: 0.72),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: TextButton.styleFrom(
              foregroundColor: BattlePassDesign.gold,
              textStyle: BattlePassDesign.medium22(BattlePassDesign.gold),
            ),
            child: const Text('Понятно'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 36,
      child: BattlePassPressable(
        semanticLabel: 'Подробнее: $title',
        borderRadius: BorderRadius.circular(100),
        onPressed: () => _showInformation(context),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: BattlePassDesign.primaryText.withValues(alpha: 0.6),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              'i',
              style: BattlePassDesign.medium26(const Color(0xFF7E513C)),
            ),
          ),
        ),
      ),
    );
  }
}
