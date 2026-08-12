import 'package:battle_pass/src/features/battle_pass/domain/battle_pass.dart';

enum BattlePassViewState {
  premiumLocked,
  premiumRewardAvailable,
  premiumPurchased,
  maximumLevel,
}

extension BattlePassSeasonViewState on BattlePassSeason {
  BattlePassViewState get viewState {
    if (!premium.isPurchased) {
      return BattlePassViewState.premiumLocked;
    }
    if (progress.hasReachedMaxLevel) {
      return BattlePassViewState.maximumLevel;
    }

    final currentLevel = levelByNumber(progress.currentLevel);
    final hasAvailableReward =
        currentLevel?.allRewards.any((reward) => reward.isClaimable) ?? false;

    return hasAvailableReward
        ? BattlePassViewState.premiumRewardAvailable
        : BattlePassViewState.premiumPurchased;
  }
}
