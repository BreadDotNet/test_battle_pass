import 'package:battle_pass/src/features/battle_pass/data/battle_pass_data_source.dart';
import 'package:battle_pass/src/features/battle_pass/data/battle_pass_mock_data_source.dart';
import 'package:battle_pass/src/features/battle_pass/data/battle_pass_mock_scenario.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('mock source returns coherent required scenarios', () {
    const BattlePassDataSource source = BattlePassMockDataSource();

    final free = source.load(BattlePassMockScenario.premiumNotPurchased);
    final premium = source.load(
      BattlePassMockScenario.premiumPurchasedRewardAvailable,
    );
    final maximum = source.load(BattlePassMockScenario.maximumLevel);

    expect(free.premium.isPurchased, isFalse);
    expect(_currentReward(free, 'premium').status, RewardStatus.locked);
    expect(premium.premium.isPurchased, isTrue);
    expect(premium.progress.currentLevel, 4);
    expect(premium.featuredTask.progress, 8);
    expect(premium.featuredTask.canClaimExperience, isFalse);
    expect(_currentReward(premium, 'premium').status, RewardStatus.available);
    expect(maximum.progress.hasReachedMaxLevel, isTrue);
    expect(maximum.featuredTask.rewardExperience, 250);
    expect(maximum.featuredTask.canClaimExperience, isTrue);
    expect(
      maximum.levels
          .expand((level) => level.allRewards)
          .where((reward) => reward.status == RewardStatus.available)
          .length,
      4,
    );
    expect(
      maximum.levelByNumber(4)?.allRewards,
      everyElement(
        isA<BattlePassReward>().having(
          (reward) => reward.status,
          'status',
          RewardStatus.available,
        ),
      ),
    );
  });
}

BattlePassReward _currentReward(BattlePassSeason season, String trackId) {
  final level = season.levelByNumber(season.progress.currentLevel);
  final track = level?.trackById(trackId);

  if (track == null || track.rewards.isEmpty) {
    throw StateError('Missing $trackId reward for current level');
  }

  return track.rewards.first;
}
