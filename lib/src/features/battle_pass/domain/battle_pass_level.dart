import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_reward.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_reward_track.dart';
import 'package:battle_pass/src/features/battle_pass/domain/internal/list_equality.dart';

class BattlePassLevel {
  BattlePassLevel({
    required this.levelNumber,
    required this.requiredExperience,
    required List<BattlePassRewardTrack> rewardTracks,
  }) : rewardTracks = List.unmodifiable(rewardTracks) {
    if (levelNumber <= 0) {
      throw ArgumentError.value(
        levelNumber,
        'levelNumber',
        'Must be greater than zero',
      );
    }
    if (requiredExperience < 0) {
      throw ArgumentError.value(
        requiredExperience,
        'requiredExperience',
        'Must not be negative',
      );
    }
    if (this.rewardTracks.isEmpty || this.rewardTracks.length > 4) {
      throw ArgumentError.value(
        rewardTracks,
        'rewardTracks',
        'A level must contain between 1 and 4 reward tracks',
      );
    }
    if (this.rewardTracks.map((track) => track.id).toSet().length !=
        this.rewardTracks.length) {
      throw ArgumentError.value(
        rewardTracks,
        'rewardTracks',
        'Track ids must be unique inside a level',
      );
    }

    final rewardIds = allRewards.map((reward) => reward.id).toList();
    if (rewardIds.toSet().length != rewardIds.length) {
      throw ArgumentError.value(
        rewardTracks,
        'rewardTracks',
        'Reward ids must be unique inside a level',
      );
    }
  }

  final int levelNumber;
  final int requiredExperience;
  final List<BattlePassRewardTrack> rewardTracks;

  List<BattlePassReward> get allRewards =>
      List.unmodifiable(rewardTracks.expand((track) => track.rewards));

  BattlePassRewardTrack? trackById(String trackId) {
    for (final track in rewardTracks) {
      if (track.id == trackId) {
        return track;
      }
    }

    return null;
  }

  BattlePassReward? rewardById(String rewardId) {
    for (final track in rewardTracks) {
      final reward = track.rewardById(rewardId);
      if (reward != null) {
        return reward;
      }
    }

    return null;
  }

  BattlePassLevel replaceReward(BattlePassReward reward) {
    final trackIndex = rewardTracks.indexWhere(
      (track) => track.rewardById(reward.id) != null,
    );
    if (trackIndex == -1) {
      throw StateError(
        'Reward ${reward.id} does not belong to level $levelNumber',
      );
    }

    final updatedTracks = List<BattlePassRewardTrack>.of(rewardTracks);
    updatedTracks[trackIndex] = updatedTracks[trackIndex].replaceReward(reward);
    return copyWith(rewardTracks: updatedTracks);
  }

  BattlePassLevel copyWith({
    int? levelNumber,
    int? requiredExperience,
    List<BattlePassRewardTrack>? rewardTracks,
  }) {
    return BattlePassLevel(
      levelNumber: levelNumber ?? this.levelNumber,
      requiredExperience: requiredExperience ?? this.requiredExperience,
      rewardTracks: rewardTracks ?? this.rewardTracks,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BattlePassLevel &&
            other.runtimeType == runtimeType &&
            other.levelNumber == levelNumber &&
            other.requiredExperience == requiredExperience &&
            listEquals(other.rewardTracks, rewardTracks);
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    levelNumber,
    requiredExperience,
    Object.hashAll(rewardTracks),
  );
}
