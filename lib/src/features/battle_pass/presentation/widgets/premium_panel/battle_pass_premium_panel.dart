import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_season.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_pressable.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/premium_panel/battle_pass_claim_all_button.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/premium_panel/battle_pass_panel_title.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/premium_panel/battle_pass_primary_action_button.dart';
import 'package:flutter/material.dart';

class BattlePassPremiumPanel extends StatelessWidget {
  const BattlePassPremiumPanel({required this.season, super.key});

  final BattlePassSeason season;

  bool get _isLocked => !season.premium.isPurchased;
  bool get _isMaxLevel => season.progress.hasReachedMaxLevel;

  @override
  Widget build(BuildContext context) {
    if (_isLocked) {
      return SizedBox(
        width: 605,
        height: 690,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                BattlePassAssets.premiumLockedPanel,
                fit: BoxFit.fill,
                filterQuality: FilterQuality.high,
              ),
            ),
            Positioned(
              left: 125,
              top: 520,
              width: 400,
              height: 100,
              child: BattlePassPressable(
                semanticLabel: 'Купить премиум',
                onPressed: BattlePassCubit.i(context).purchasePremium,
                child: const SizedBox.expand(),
              ),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      width: 605,
      height: 717,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            bottom: 27,
            child: Image.asset(
              BattlePassAssets.levelUpPanel,
              fit: BoxFit.fill,
              filterQuality: FilterQuality.high,
            ),
          ),
          const Positioned(
            left: 125,
            top: 367,
            width: 400,
            child: BattlePassPanelTitle(
              title: 'Повышение уровня',
              subtitle:
                  'Повышай уровень боевого\nпропуска и забирай новые награды!',
            ),
          ),
          Positioned(
            left: 125,
            top: 520,
            width: 400,
            height: 100,
            child: BattlePassPrimaryActionButton(isEnabled: !_isMaxLevel),
          ),
          if (_isMaxLevel)
            Positioned(
              left: 125,
              top: 643,
              width: 400,
              height: 74,
              child: BattlePassClaimAllButton(
                hasAvailableRewards: season.levels.any(
                  (level) =>
                      level.allRewards.any((reward) => reward.isClaimable),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
