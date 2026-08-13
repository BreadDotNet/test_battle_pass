import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_crown.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_pressable.dart';
import 'package:flutter/material.dart';

class BattlePassClaimAllButton extends StatelessWidget {
  const BattlePassClaimAllButton({
    required this.hasAvailableRewards,
    super.key,
  });

  final bool hasAvailableRewards;

  @override
  Widget build(BuildContext context) {
    return BattlePassPressable(
      semanticLabel: hasAvailableRewards
          ? 'Забрать все награды'
          : 'Все награды получены',
      onPressed: hasAvailableRewards
          ? BattlePassCubit.i(context).claimAllAvailableRewards
          : null,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: hasAvailableRewards
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF56B877), Color(0xFF449660)],
                )
              : null,
          color: hasAvailableRewards
              ? null
              : BattlePassDesign.primaryText.withValues(alpha: 0.1),
          boxShadow: hasAvailableRewards
              ? const [
                  BoxShadow(
                    color: Color(0xB33BCF6C),
                    blurRadius: 45.1,
                    offset: Offset(0, 8),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              BattlePassCrown(
                color: BattlePassDesign.primaryText.withValues(
                  alpha: hasAvailableRewards ? 1 : 0.3,
                ),
                size: 30,
              ),
              const SizedBox(width: 12),
              Text(
                hasAvailableRewards
                    ? 'Забрать все награды'
                    : 'Все награды получены',
                style: BattlePassDesign.medium30(
                  BattlePassDesign.primaryText.withValues(
                    alpha: hasAvailableRewards ? 1 : 0.3,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
