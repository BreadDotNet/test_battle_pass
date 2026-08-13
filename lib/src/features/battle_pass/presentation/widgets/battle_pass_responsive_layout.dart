import 'package:battle_pass/src/core/navigation/app_route_paths.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_season.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_layout_metrics.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/model/battle_pass_view_state.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_background.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_pressable.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_primary_column.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_sidebar.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_state_transition.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/hero/battle_pass_hero.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/premium_panel/battle_pass_premium_panel.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_rewards.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BattlePassResponsiveLayout extends StatelessWidget {
  const BattlePassResponsiveLayout({
    required this.metrics,
    required this.season,
    required this.selectedRewardId,
    super.key,
  });

  static const _topRegionHeight = 717.0;
  static const _heroDesignWidth = 758.0;
  static const _premiumDesignWidth = 605.0;
  static const _rewardsHeight = 360.0;
  static const _rewardsBottomInset = 50.0;

  final BattlePassLayoutMetrics metrics;
  final BattlePassSeason season;
  final String? selectedRewardId;

  @override
  Widget build(BuildContext context) {
    final viewState = season.viewState;

    return Stack(
      fit: StackFit.expand,
      children: [
        const BattlePassBackground(),
        Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: metrics.navigationWidth,
              child: BattlePassSidebar(
                onBattlePassPressed: () {},
                onOpenHostFeature: (featureId) {
                  context.push(AppRoutePaths.hostFeatureLocation(featureId));
                },
              ),
            ),
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                clipBehavior: Clip.none,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: metrics.topLeftInset,
                      right: metrics.topRightInset,
                    ),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: SizedBox(
                        height: _topRegionHeight,
                        width: double.infinity,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: metrics.leftRegionWidth,
                              height: _topRegionHeight,
                              child: BattlePassPrimaryColumn(
                                season: season,
                                profile: metrics.profile,
                              ),
                            ),
                            Expanded(
                              child: SizedBox(
                                height: _topRegionHeight,
                                child: FittedBox(
                                  fit: BoxFit.contain,
                                  alignment: Alignment.topCenter,
                                  child: SizedBox(
                                    width: _heroDesignWidth,
                                    height: _topRegionHeight,
                                    child: BattlePassStateTransition(
                                      stateKey: viewState,
                                      child: BattlePassHero(season: season),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: metrics.heroPanelGap),
                            SizedBox(
                              width: metrics.premiumRegionWidth,
                              height: _topRegionHeight,
                              child: FittedBox(
                                fit: BoxFit.contain,
                                alignment: Alignment.topRight,
                                child: SizedBox(
                                  width: _premiumDesignWidth,
                                  height: _topRegionHeight,
                                  child: Stack(
                                    children: [
                                      Positioned.fill(
                                        child: BattlePassStateTransition(
                                          stateKey: viewState,
                                          child: BattlePassPremiumPanel(
                                            season: season,
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        left: 425,
                                        top: 50,
                                        width: 100,
                                        height: 100,
                                        child: BattlePassPressable(
                                          semanticLabel: 'Закрыть Battle Pass',
                                          borderRadius: BorderRadius.circular(
                                            100,
                                          ),
                                          onPressed: () => context.push(
                                            AppRoutePaths.battlePassClosed,
                                          ),
                                          child: const Image(
                                            image: AssetImage(
                                              BattlePassAssets.closeButton,
                                            ),
                                            fit: BoxFit.fill,
                                            filterQuality: FilterQuality.high,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      left: metrics.rewardsLeftInset,
                      right: metrics.rewardsRightInset,
                      bottom: _rewardsBottomInset,
                    ),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: SizedBox(
                        width: double.infinity,
                        height: _rewardsHeight,
                        child: BattlePassRewards(
                          season: season,
                          selectedRewardId: selectedRewardId,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
