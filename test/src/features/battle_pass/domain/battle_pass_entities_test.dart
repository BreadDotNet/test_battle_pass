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
    final season = _singleLevelSeason();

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

  test(
    'purchasePremium activates premium and unlocks reached premium rewards',
    () {
      final season = _season(
        premiumStatus: PremiumStatus.notPurchased,
        premiumActionLabel: 'Купить премиум',
        currentLevel: 2,
        maxLevel: 3,
        experienceToNextLevel: 200,
        levels: [
          _level(
            levelNumber: 1,
            freeStatus: RewardStatus.claimed,
            premiumStatus: RewardStatus.locked,
          ),
          _level(
            levelNumber: 2,
            freeStatus: RewardStatus.available,
            premiumStatus: RewardStatus.locked,
          ),
          _level(
            levelNumber: 3,
            freeStatus: RewardStatus.locked,
            premiumStatus: RewardStatus.locked,
          ),
        ],
      );

      final updated = season.purchasePremium();

      expect(updated.premium.status, PremiumStatus.purchased);
      expect(updated.premium.purchaseActionLabel, 'Премиум активен');
      expect(updated.rewardById('premium-1')?.status, RewardStatus.available);
      expect(updated.rewardById('premium-2')?.status, RewardStatus.available);
      expect(updated.rewardById('premium-3')?.status, RewardStatus.locked);
      expect(updated.rewardById('free-2')?.status, RewardStatus.available);
    },
  );

  test(
    'increaseLevel advances progress and unlocks only the new level rewards',
    () {
      final season = _season(
        currentLevel: 2,
        maxLevel: 4,
        experienceToNextLevel: 150,
        levels: [
          _level(
            levelNumber: 1,
            freeStatus: RewardStatus.claimed,
            premiumStatus: RewardStatus.claimed,
          ),
          _level(
            levelNumber: 2,
            freeStatus: RewardStatus.available,
            premiumStatus: RewardStatus.available,
          ),
          _level(
            levelNumber: 3,
            requiredExperience: 300,
            freeStatus: RewardStatus.locked,
            premiumStatus: RewardStatus.locked,
          ),
          _level(
            levelNumber: 4,
            requiredExperience: 400,
            freeStatus: RewardStatus.locked,
            premiumStatus: RewardStatus.locked,
          ),
        ],
      );

      final updated = season.increaseLevel();

      expect(updated.progress.currentLevel, 3);
      expect(updated.progress.currentExperience, 0);
      expect(updated.progress.experienceToNextLevel, 100);
      expect(updated.rewardById('free-3')?.status, RewardStatus.available);
      expect(updated.rewardById('premium-3')?.status, RewardStatus.available);
      expect(updated.rewardById('free-4')?.status, RewardStatus.locked);
    },
  );

  test('claimAllAvailableRewards claims every currently available reward', () {
    final season = _season(
      currentLevel: 3,
      maxLevel: 3,
      experienceToNextLevel: 0,
      levels: [
        _level(
          levelNumber: 1,
          freeStatus: RewardStatus.claimed,
          premiumStatus: RewardStatus.claimed,
        ),
        _level(
          levelNumber: 2,
          freeStatus: RewardStatus.available,
          premiumStatus: RewardStatus.locked,
        ),
        _level(
          levelNumber: 3,
          freeStatus: RewardStatus.available,
          premiumStatus: RewardStatus.available,
        ),
      ],
    );

    final updated = season.claimAllAvailableRewards();

    expect(updated.availableRewards, isEmpty);
    expect(updated.rewardById('free-2')?.status, RewardStatus.claimed);
    expect(updated.rewardById('free-3')?.status, RewardStatus.claimed);
    expect(updated.rewardById('premium-3')?.status, RewardStatus.claimed);
    expect(updated.rewardById('premium-2')?.status, RewardStatus.locked);
  });

  test('claimTaskExperience updates a completed task immutably', () {
    final season = _singleLevelSeason();

    final updated = season.claimTaskExperience('task-1');

    expect(season.featuredTask.experienceClaimed, isFalse);
    expect(updated.featuredTask.experienceClaimed, isTrue);
    expect(updated.featuredTask.canClaimExperience, isFalse);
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

BattlePassSeason _singleLevelSeason() {
  return _season(
    levels: [
      _level(
        levelNumber: 1,
        requiredExperience: 100,
        freeRewardId: 'reward-1',
        freeStatus: RewardStatus.available,
        includePremiumTrack: false,
      ),
    ],
    maxLevel: 1,
    currentLevel: 1,
    experienceToNextLevel: 0,
  );
}

BattlePassSeason _season({
  PremiumStatus premiumStatus = PremiumStatus.purchased,
  String premiumActionLabel = 'Active',
  int currentLevel = 1,
  int maxLevel = 1,
  int experienceToNextLevel = 0,
  List<BattlePassLevel>? levels,
}) {
  return BattlePassSeason(
    id: 'season-1',
    title: 'Battle Pass',
    subtitle: 'Season 1',
    startsAt: DateTime.utc(2026, 8),
    endsAt: DateTime.utc(2026, 9),
    premium: BattlePassPremium(
      status: premiumStatus,
      priceLabel: '499 ₽',
      purchaseActionLabel: premiumActionLabel,
    ),
    progress: BattlePassProgress(
      currentLevel: currentLevel,
      currentExperience: 0,
      experienceToNextLevel: experienceToNextLevel,
      maxLevel: maxLevel,
    ),
    levels:
        levels ??
        [
          _level(
            levelNumber: 1,
            includePremiumTrack: false,
            freeRewardId: 'reward-1',
            freeStatus: RewardStatus.available,
          ),
        ],
    tasks: [
      BattlePassTask(
        id: 'task-1',
        description: 'Complete one match',
        rewardExperience: 100,
        progress: 1,
        target: 1,
      ),
    ],
  );
}

BattlePassLevel _level({
  required int levelNumber,
  int? requiredExperience,
  String? freeRewardId,
  RewardStatus freeStatus = RewardStatus.claimed,
  RewardStatus premiumStatus = RewardStatus.claimed,
  bool includePremiumTrack = true,
}) {
  return BattlePassLevel(
    levelNumber: levelNumber,
    requiredExperience: requiredExperience ?? levelNumber * 100,
    rewardTracks: [
      BattlePassRewardTrack(
        id: 'free',
        title: 'Free',
        requiresPremium: false,
        rewards: [
          BattlePassReward(
            id: freeRewardId ?? 'free-$levelNumber',
            kind: RewardKind.currency,
            title: 'Coins',
            iconAssetKey: 'reward_coin',
            amount: 100,
            status: freeStatus,
          ),
        ],
      ),
      if (includePremiumTrack)
        BattlePassRewardTrack(
          id: 'premium',
          title: 'Premium',
          requiresPremium: true,
          rewards: [
            BattlePassReward(
              id: 'premium-$levelNumber',
              kind: RewardKind.booster,
              title: 'Premium Coins',
              iconAssetKey: 'reward_premium',
              amount: 1,
              status: premiumStatus,
            ),
          ],
        ),
    ],
  );
}
