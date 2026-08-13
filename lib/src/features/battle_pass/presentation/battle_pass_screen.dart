import 'package:battle_pass/src/core/navigation/app_route_paths.dart';
import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_season.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/model/battle_pass_view_state.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_background.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_demo_scenario_control.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_header.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_hero.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_premium_panel.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_pressable.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_rewards.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_sidebar.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_state_transition.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_task_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BattlePassScreen extends StatelessWidget {
  const BattlePassScreen({super.key});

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
                    child: _BattlePassCanvas(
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

class _BattlePassCanvas extends StatelessWidget {
  const _BattlePassCanvas({
    required this.season,
    required this.rewardRailPage,
    required this.selectedRewardId,
  });

  final BattlePassSeason season;
  final int rewardRailPage;
  final String? selectedRewardId;

  @override
  Widget build(BuildContext context) {
    final viewState = season.viewState;

    return Stack(
      children: [
        const Positioned.fill(child: BattlePassBackground()),
        Positioned(
          left: 1715,
          top: 0,
          width: 605,
          height: 717,
          child: BattlePassStateTransition(
            stateKey: viewState,
            child: BattlePassPremiumPanel(season: season),
          ),
        ),
        Positioned(
          left: 0,
          top: 0,
          width: 295,
          height: 1080,
          child: BattlePassSidebar(
            onBattlePassPressed: () {},
            onOpenHostFeature: (featureId) {
              context.push(AppRoutePaths.hostFeatureLocation(featureId));
            },
          ),
        ),
        Positioned.fill(
          child: BattlePassStateTransition(
            stateKey: viewState,
            child: BattlePassHero(season: season),
          ),
        ),
        Positioned(
          left: 346,
          top: 220,
          width: 400,
          height: 400,
          child: BattlePassStateTransition(
            stateKey: viewState,
            child: BattlePassTaskCard(
              season: season,
              onOpenTasks: () => context.push(AppRoutePaths.tasks),
              onClaimTaskExperience: (taskId) {
                BattlePassCubit.i(context).claimTaskExperience(taskId);
              },
            ),
          ),
        ),
        Positioned(
          left: 346,
          top: 670,
          width: 1894,
          height: 360,
          child: BattlePassRewards(
            season: season,
            rewardRailPage: rewardRailPage,
            selectedRewardId: selectedRewardId,
          ),
        ),
        const Positioned(
          left: 346,
          top: 37,
          width: 606,
          height: 130,
          child: BattlePassHeader(),
        ),
        Positioned(
          left: 2140,
          top: 50,
          width: 100,
          height: 100,
          child: BattlePassPressable(
            semanticLabel: 'Закрыть Battle Pass',
            borderRadius: BorderRadius.circular(100),
            onPressed: () => context.push(AppRoutePaths.battlePassClosed),
            child: const Image(
              image: AssetImage(BattlePassAssets.closeButton),
              fit: BoxFit.fill,
              filterQuality: FilterQuality.high,
            ),
          ),
        ),
      ],
    );
  }
}
