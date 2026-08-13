import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_pressable.dart';
import 'package:flutter/material.dart';

class BattlePassRailControls extends StatelessWidget {
  const BattlePassRailControls({required this.page, super.key});

  final int page;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (page > 0)
          Positioned(
            left: 0,
            top: 138,
            width: 84,
            height: 84,
            child: BattlePassPressable(
              semanticLabel: 'Предыдущие награды',
              borderRadius: BorderRadius.circular(100),
              onPressed: BattlePassCubit.i(context).previousRewardPage,
              child: const Image(
                image: AssetImage(BattlePassAssets.carouselLeft),
                fit: BoxFit.fill,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),
        if (page < 1)
          Positioned(
            left: 1555,
            top: 138,
            width: 84,
            height: 84,
            child: BattlePassPressable(
              semanticLabel: 'Следующие награды',
              borderRadius: BorderRadius.circular(100),
              onPressed: BattlePassCubit.i(context).nextRewardPage,
              child: const Image(
                image: AssetImage(BattlePassAssets.carouselRight),
                fit: BoxFit.fill,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),
      ],
    );
  }
}
