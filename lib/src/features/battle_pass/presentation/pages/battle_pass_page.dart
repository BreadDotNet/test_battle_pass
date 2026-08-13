import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_season.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_layout_metrics.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_demo_scenario_control.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_responsive_layout.dart';
import 'package:flutter/material.dart';

class BattlePassPage extends StatelessWidget {
  const BattlePassPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BattlePassSelector<
      ({BattlePassSeason season, String? selectedRewardId})
    >(
      selector: (state) =>
          (season: state.season, selectedRewardId: state.selectedRewardId),
      builder: (context, view) {
        return BattlePassDemoScenarioControl(
          child: Material(
            color: BattlePassDesign.sidebarSystemBackdrop,
            child: MediaQuery.withNoTextScaling(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final metrics = BattlePassLayoutMetrics.fromViewport(
                    viewportSize: constraints.biggest,
                    viewPadding: MediaQuery.viewPaddingOf(context),
                  );

                  return ClipRect(
                    child: FittedBox(
                      fit: BoxFit.fill,
                      alignment: Alignment.topLeft,
                      child: SizedBox(
                        width: metrics.logicalWidth,
                        height: BattlePassDesign.canvasHeight,
                        child: BattlePassResponsiveLayout(
                          metrics: metrics,
                          season: view.season,
                          selectedRewardId: view.selectedRewardId,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
