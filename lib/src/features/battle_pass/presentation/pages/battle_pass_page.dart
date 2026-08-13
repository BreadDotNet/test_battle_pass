import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_season.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_canvas.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_demo_scenario_control.dart';
import 'package:flutter/material.dart';

class BattlePassPage extends StatelessWidget {
  const BattlePassPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BattlePassSelector<
      ({BattlePassSeason season, int rewardRailPage, String? selectedRewardId})
    >(
      selector: (state) => (
        season: state.season,
        rewardRailPage: state.rewardRailPage,
        selectedRewardId: state.selectedRewardId,
      ),
      builder: (context, view) {
        return BattlePassDemoScenarioControl(
          child: Material(
            color: BattlePassDesign.sidebarSystemBackdrop,
            child: Center(
              child: FittedBox(
                fit: BoxFit.contain,
                child: SizedBox(
                  width: BattlePassDesign.canvasWidth,
                  height: BattlePassDesign.canvasHeight,
                  child: ClipRect(
                    child: BattlePassCanvas(
                      season: view.season,
                      rewardRailPage: view.rewardRailPage,
                      selectedRewardId: view.selectedRewardId,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
