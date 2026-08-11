import 'package:battle_pass/src/features/battle_pass/data/battle_pass_data_source.dart';
import 'package:battle_pass/src/features/battle_pass/data/battle_pass_mock_scenario.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass.dart';

final class BattlePassMockDataSource implements BattlePassDataSource {
  const BattlePassMockDataSource();

  static const _maxLevel = 10;

  @override
  BattlePassSeason load(BattlePassMockScenario scenario) {
    return switch (scenario) {
      BattlePassMockScenario.premiumNotPurchased => _buildSeason(
        premiumStatus: PremiumStatus.notPurchased,
        currentLevel: 3,
        currentExperience: 45,
        experienceToNextLevel: 100,
      ),
      BattlePassMockScenario.premiumPurchasedRewardAvailable => _buildSeason(
        premiumStatus: PremiumStatus.purchased,
        currentLevel: 6,
        currentExperience: 70,
        experienceToNextLevel: 120,
      ),
      BattlePassMockScenario.maximumLevel => _buildSeason(
        premiumStatus: PremiumStatus.purchased,
        currentLevel: _maxLevel,
        currentExperience: 0,
        experienceToNextLevel: 0,
      ),
    };
  }

  BattlePassSeason _buildSeason({
    required PremiumStatus premiumStatus,
    required int currentLevel,
    required int currentExperience,
    required int experienceToNextLevel,
  }) {
    final hasReachedMaxLevel = currentLevel >= _maxLevel;

    return BattlePassSeason(
      id: 'season-01',
      title: 'Боевой пропуск',
      subtitle: 'Сезон 1',
      startsAt: DateTime.utc(2026, 8),
      endsAt: DateTime.utc(2026, 9),
      premium: BattlePassPremium(
        status: premiumStatus,
        priceLabel: '499 ₽',
        purchaseActionLabel: premiumStatus == PremiumStatus.purchased
            ? 'Премиум активен'
            : 'Купить премиум',
      ),
      progress: BattlePassProgress(
        currentLevel: currentLevel,
        currentExperience: currentExperience,
        experienceToNextLevel: experienceToNextLevel,
        maxLevel: _maxLevel,
      ),
      levels: List.generate(_maxLevel, (index) {
        final levelNumber = index + 1;

        return BattlePassLevel(
          levelNumber: levelNumber,
          requiredExperience: levelNumber * 100,
          rewardTracks: [
            BattlePassRewardTrack(
              id: 'free',
              title: 'Бесплатно',
              requiresPremium: false,
              rewards: [
                BattlePassReward(
                  id: 'free-$levelNumber',
                  kind: RewardKind.currency,
                  title: 'Монеты',
                  iconAssetKey: 'reward_coin',
                  amount: levelNumber * 100,
                  status: _rewardStatus(
                    levelNumber: levelNumber,
                    currentLevel: currentLevel,
                    hasReachedMaxLevel: hasReachedMaxLevel,
                  ),
                ),
              ],
            ),
            BattlePassRewardTrack(
              id: 'premium',
              title: 'Премиум',
              requiresPremium: true,
              rewards: [
                BattlePassReward(
                  id: 'premium-$levelNumber',
                  kind: RewardKind.booster,
                  title: 'Премиум-награда',
                  iconAssetKey: 'reward_premium',
                  amount: 1,
                  status: _rewardStatus(
                    levelNumber: levelNumber,
                    currentLevel: currentLevel,
                    hasReachedMaxLevel: hasReachedMaxLevel,
                    isPremiumReward: true,
                    isPremiumPurchased:
                        premiumStatus == PremiumStatus.purchased,
                  ),
                ),
              ],
            ),
          ],
        );
      }),
    );
  }

  RewardStatus _rewardStatus({
    required int levelNumber,
    required int currentLevel,
    required bool hasReachedMaxLevel,
    bool isPremiumReward = false,
    bool isPremiumPurchased = false,
  }) {
    if (isPremiumReward && !isPremiumPurchased) {
      return RewardStatus.locked;
    }
    if (hasReachedMaxLevel || levelNumber < currentLevel) {
      return RewardStatus.claimed;
    }
    if (levelNumber == currentLevel) {
      return RewardStatus.available;
    }

    return RewardStatus.locked;
  }
}
