import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_season.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_background.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_demo_scenario_control.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_header.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_hero.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_premium_panel.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_rewards.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_task_card.dart';
import 'package:flutter/material.dart';

class BattlePassScreen extends StatelessWidget {
  const BattlePassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BattlePassSelector<BattlePassSeason>(
      selector: (state) => state.season,
      builder: (context, season) {
        return BattlePassDemoScenarioControl(
          child: Material(
            color: BattlePassDesign.sidebarSystemBackdrop,
            child: Center(
              child: FittedBox(
                fit: BoxFit.contain,
                child: SizedBox(
                  width: BattlePassDesign.canvasWidth,
                  height: BattlePassDesign.canvasHeight,
                  child: ClipRect(child: _BattlePassCanvas(season: season)),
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
  const _BattlePassCanvas({required this.season});

  final BattlePassSeason season;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: BattlePassBackground()),
        Positioned(
          left: 1715,
          top: 0,
          width: 605,
          height: 717,
          child: BattlePassPremiumPanel(season: season),
        ),
        const Positioned(
          left: 0,
          top: 0,
          width: 295,
          height: 1080,
          child: Image(
            image: AssetImage(BattlePassAssets.sidebar),
            fit: BoxFit.fill,
            filterQuality: FilterQuality.high,
          ),
        ),
        Positioned.fill(child: BattlePassHero(season: season)),
        Positioned(
          left: 346,
          top: 220,
          width: 400,
          height: 400,
          child: BattlePassTaskCard(season: season),
        ),
        Positioned(
          left: 346,
          top: 670,
          width: 1894,
          height: 360,
          child: BattlePassRewards(season: season),
        ),
        const Positioned(
          left: 346,
          top: 37,
          width: 606,
          height: 130,
          child: BattlePassHeader(),
        ),
        const Positioned(
          left: 2140,
          top: 50,
          width: 100,
          height: 100,
          child: Image(
            image: AssetImage(BattlePassAssets.closeButton),
            fit: BoxFit.fill,
            filterQuality: FilterQuality.high,
          ),
        ),
      ],
    );
  }
}
