import 'package:battle_pass/src/features/battle_pass/domain/battle_pass.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('claiming a reward returns a new value without mutating the source', () {
    final reward = _reward(status: RewardStatus.available);

    final claimed = reward.claim();

    expect(reward.status, RewardStatus.available);
    expect(claimed.status, RewardStatus.claimed);
    expect(claimed, reward.copyWith(status: RewardStatus.claimed));
    expect(() => claimed.claim(), throwsStateError);
  });

  test('season updates nested rewards immutably and uses lifecycle bounds', () {
    final season = _season();

    final updated = season.claimReward('reward-1');

    expect(season.rewardById('reward-1')?.status, RewardStatus.available);
    expect(updated.rewardById('reward-1')?.status, RewardStatus.claimed);
    expect(season.isActiveAt(DateTime.utc(2026, 8, 1)), isTrue);
    expect(season.isExpiredAt(DateTime.utc(2026, 9, 1)), isTrue);
    expect(
      () => season.levels.add(season.levels.single),
      throwsUnsupportedError,
    );
  });

  test('progress exposes deterministic derived values', () {
    final progress = BattlePassProgress(
      currentLevel: 3,
      currentExperience: 40,
      experienceToNextLevel: 100,
      maxLevel: 10,
    );

    expect(progress.fraction, 0.4);
    expect(progress.hasUnlockedLevel(3), isTrue);
    expect(progress.hasUnlockedLevel(4), isFalse);
    expect(progress.hasReachedMaxLevel, isFalse);
  });
}

BattlePassReward _reward({required RewardStatus status}) {
  return BattlePassReward(
    id: 'reward-1',
    kind: RewardKind.currency,
    title: 'Coins',
    iconAssetKey: 'reward_coin',
    amount: 100,
    status: status,
  );
}

BattlePassSeason _season() {
  return BattlePassSeason(
    id: 'season-1',
    title: 'Battle Pass',
    subtitle: 'Season 1',
    startsAt: DateTime.utc(2026, 8),
    endsAt: DateTime.utc(2026, 9),
    premium: BattlePassPremium(
      status: PremiumStatus.purchased,
      priceLabel: '499 ₽',
      purchaseActionLabel: 'Active',
    ),
    progress: BattlePassProgress(
      currentLevel: 1,
      currentExperience: 0,
      experienceToNextLevel: 0,
      maxLevel: 1,
    ),
    levels: [
      BattlePassLevel(
        levelNumber: 1,
        requiredExperience: 100,
        rewardTracks: [
          BattlePassRewardTrack(
            id: 'free',
            title: 'Free',
            requiresPremium: false,
            rewards: [_reward(status: RewardStatus.available)],
          ),
        ],
      ),
    ],
  );
}
