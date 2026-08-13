import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_season.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/model/battle_pass_view_state.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/hero/battle_pass_locked_hero.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/hero/battle_pass_maximum_level_hero.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/hero/battle_pass_premium_reward_hero.dart';
import 'package:flutter/material.dart';

class BattlePassHero extends StatelessWidget {
  const BattlePassHero({required this.season, super.key});

  final BattlePassSeason season;

  @override
  Widget build(BuildContext context) {
    return switch (season.viewState) {
      BattlePassViewState.premiumLocked => const BattlePassLockedHero(),
      BattlePassViewState.maximumLevel => const BattlePassMaximumLevelHero(),
      BattlePassViewState.premiumRewardAvailable ||
      BattlePassViewState.premiumPurchased =>
        const BattlePassPremiumRewardHero(),
    };
  }
}
