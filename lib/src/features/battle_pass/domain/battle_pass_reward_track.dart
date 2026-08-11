import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_reward.dart';
import 'package:battle_pass/src/features/battle_pass/domain/internal/list_equality.dart';

class BattlePassRewardTrack {
  BattlePassRewardTrack({
    required this.id,
    required this.title,
    required this.requiresPremium,
    required List<BattlePassReward> rewards,
  }) : rewards = List.unmodifiable(rewards) {
    if (id.isEmpty) {
      throw ArgumentError.value(id, 'id', 'Must not be empty');
    }
    if (title.isEmpty) {
      throw ArgumentError.value(title, 'title', 'Must not be empty');
    }
    if (this.rewards.length > 3) {
      throw ArgumentError.value(
        rewards,
        'rewards',
        'A reward track supports at most 3 rewards per level',
      );
    }
    if (this.rewards.map((reward) => reward.id).toSet().length !=
        this.rewards.length) {
      throw ArgumentError.value(
        rewards,
        'rewards',
        'Reward ids must be unique inside a track',
      );
    }
  }

  final String id;
  final String title;
  final bool requiresPremium;
  final List<BattlePassReward> rewards;

  List<BattlePassReward> get availableRewards =>
      List.unmodifiable(rewards.where((reward) => reward.isClaimable));

  BattlePassReward? rewardById(String rewardId) {
    for (final reward in rewards) {
      if (reward.id == rewardId) {
        return reward;
      }
    }

    return null;
  }

  BattlePassRewardTrack replaceReward(BattlePassReward reward) {
    final index = rewards.indexWhere((item) => item.id == reward.id);
    if (index == -1) {
      throw StateError('Reward ${reward.id} does not belong to track $id');
    }

    final updatedRewards = List<BattlePassReward>.of(rewards);
    updatedRewards[index] = reward;
    return copyWith(rewards: updatedRewards);
  }

  BattlePassRewardTrack copyWith({
    String? id,
    String? title,
    bool? requiresPremium,
    List<BattlePassReward>? rewards,
  }) {
    return BattlePassRewardTrack(
      id: id ?? this.id,
      title: title ?? this.title,
      requiresPremium: requiresPremium ?? this.requiresPremium,
      rewards: rewards ?? this.rewards,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BattlePassRewardTrack &&
            other.runtimeType == runtimeType &&
            other.id == id &&
            other.title == title &&
            other.requiresPremium == requiresPremium &&
            listEquals(other.rewards, rewards);
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    requiresPremium,
    Object.hashAll(rewards),
  );
}
