import 'package:battle_pass/src/features/battle_pass/data/battle_pass_data_source.dart';
import 'package:battle_pass/src/features/battle_pass/data/battle_pass_mock_scenario.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass.dart';

final class BattlePassMockDataSource implements BattlePassDataSource {
  const BattlePassMockDataSource();

  static const _maxLevel = 10;
  static const _freeRewardAssetKeys = [
    'reward_acc_14129',
    'reward_fuel',
    'reward_pass',
    'reward_acc_11199',
    'reward_acc_11193',
    'reward_acc_11192',
    'reward_acc_11200',
    'reward_acc_11211',
    'reward_lollipop',
    'final_vehicle',
  ];
  static const _premiumRewardAssetKeys = [
    'reward_acc_11193',
    'reward_lollipop',
    'reward_acc_11200',
    'reward_acc_14129',
    'reward_acc_14129',
    'reward_acc_11258',
    'reward_acc_11192',
    'reward_acc_11211',
    'reward_pass',
    'final_vehicle',
  ];

  @override
  BattlePassSeason load(BattlePassMockScenario scenario) {
    return switch (scenario) {
      BattlePassMockScenario.premiumNotPurchased => _buildSeason(
        premiumStatus: PremiumStatus.notPurchased,
        currentLevel: 3,
        currentExperience: 45,
        experienceToNextLevel: 100,
        availableRewardLevels: const {3},
        taskRewardExperience: 25,
        taskProgress: 6,
      ),
      BattlePassMockScenario.premiumPurchasedRewardAvailable => _buildSeason(
        premiumStatus: PremiumStatus.purchased,
        currentLevel: 4,
        currentExperience: 70,
        experienceToNextLevel: 120,
        availableRewardLevels: const {4},
        taskRewardExperience: 100,
        taskProgress: 8,
      ),
      BattlePassMockScenario.maximumLevel => _buildSeason(
        premiumStatus: PremiumStatus.purchased,
        currentLevel: _maxLevel,
        currentExperience: 0,
        experienceToNextLevel: 0,
        availableRewardLevels: const {4, 5},
        taskRewardExperience: 250,
        taskProgress: 10,
      ),
    };
  }

  BattlePassSeason _buildSeason({
    required PremiumStatus premiumStatus,
    required int currentLevel,
    required int currentExperience,
    required int experienceToNextLevel,
    required int taskRewardExperience,
    required int taskProgress,
    Set<int> availableRewardLevels = const {},
  }) {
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
                  iconAssetKey: _freeRewardAssetKeys[index],
                  amount: levelNumber * 100,
                  status: _rewardStatus(
                    levelNumber: levelNumber,
                    currentLevel: currentLevel,
                    availableRewardLevels: availableRewardLevels,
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
                  iconAssetKey: _premiumRewardAssetKeys[index],
                  amount: 1,
                  status: _rewardStatus(
                    levelNumber: levelNumber,
                    currentLevel: currentLevel,
                    availableRewardLevels: availableRewardLevels,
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
      tasks: [
        BattlePassTask(
          id: 'use-energy-drink',
          description: currentLevel == _maxLevel
              ? 'Используйте определенный предмет (Энергетик) 10 раз в классическом режиме.'
              : 'Используйте определенный предмет (Энергетик) 10 раз.',
          rewardExperience: taskRewardExperience,
          progress: taskProgress,
          target: 10,
        ),
      ],
    );
  }

  RewardStatus _rewardStatus({
    required int levelNumber,
    required int currentLevel,
    required Set<int> availableRewardLevels,
    bool isPremiumReward = false,
    bool isPremiumPurchased = false,
  }) {
    if (isPremiumReward && !isPremiumPurchased) {
      return RewardStatus.locked;
    }
    if (availableRewardLevels.contains(levelNumber)) {
      return RewardStatus.available;
    }
    if (levelNumber <= currentLevel) {
      return RewardStatus.claimed;
    }

    return RewardStatus.locked;
  }
}
