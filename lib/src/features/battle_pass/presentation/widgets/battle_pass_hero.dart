import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_season.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/model/battle_pass_view_state.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_crown.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_information_button.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_locked_hero.dart';
import 'package:flutter/material.dart';

class BattlePassHero extends StatelessWidget {
  const BattlePassHero({required this.season, super.key});

  final BattlePassSeason season;

  @override
  Widget build(BuildContext context) {
    return switch (season.viewState) {
      BattlePassViewState.premiumLocked => const BattlePassLockedHero(),
      BattlePassViewState.maximumLevel => const _MaximumLevelHero(),
      BattlePassViewState.premiumRewardAvailable ||
      BattlePassViewState.premiumPurchased => const _PremiumRewardHero(),
    };
  }
}

class _PremiumRewardHero extends StatelessWidget {
  const _PremiumRewardHero();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 1019,
          top: 68,
          width: 512,
          height: 512,
          child: Image.asset(
            BattlePassAssets.rewardHero,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
          ),
        ),
        const Positioned(
          left: 922,
          top: 595,
          width: 758,
          height: 96,
          child: _PremiumRewardCaption(),
        ),
      ],
    );
  }
}

class _MaximumLevelHero extends StatelessWidget {
  const _MaximumLevelHero();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 1006,
          top: 85,
          width: 521,
          height: 521,
          child: Image.asset(
            BattlePassAssets.maximumLevelHero,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
          ),
        ),
        Positioned(
          left: 1160.5,
          top: 644,
          width: 214,
          height: 47,
          child: Row(
            children: [
              Text('Мега пак', style: BattlePassDesign.semibold36()),
              const Spacer(),
              const BattlePassInformationButton(
                title: 'Мега пак',
                description:
                    'Финальный набор наград сезона, доступный на максимальном уровне Battle Pass.',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PremiumRewardCaption extends StatelessWidget {
  const _PremiumRewardCaption();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Positioned(
          top: 0,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: BattlePassDesign.premiumGradient,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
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
        ),
        Positioned(
          top: 49,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '«Роковая женщина» или «Босс мафии»',
                style: BattlePassDesign.semibold36(),
              ),
              const SizedBox(width: 16),
              const BattlePassInformationButton(
                title: 'Награда за прокачку',
                description:
                    'При достижении нужного уровня можно выбрать одну из двух премиальных наград.',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
