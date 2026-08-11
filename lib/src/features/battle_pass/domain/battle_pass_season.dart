import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_level.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_premium.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_progress.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_reward.dart';
import 'package:battle_pass/src/features/battle_pass/domain/internal/list_equality.dart';

class BattlePassSeason {
  BattlePassSeason({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.startsAt,
    required this.endsAt,
    required this.premium,
    required this.progress,
    required List<BattlePassLevel> levels,
  }) : levels = List.unmodifiable(levels) {
    if (id.isEmpty) {
      throw ArgumentError.value(id, 'id', 'Must not be empty');
    }
    if (title.isEmpty) {
      throw ArgumentError.value(title, 'title', 'Must not be empty');
    }
    if (!startsAt.isBefore(endsAt)) {
      throw ArgumentError.value(
        endsAt,
        'endsAt',
        'Must be later than startsAt',
      );
    }
    if (this.levels.isEmpty || this.levels.length > 50) {
      throw ArgumentError.value(
        levels,
        'levels',
        'A season must contain between 1 and 50 levels',
      );
    }
    if (this.levels.map((level) => level.levelNumber).toSet().length !=
        this.levels.length) {
      throw ArgumentError.value(
        levels,
        'levels',
        'Level numbers must be unique',
      );
    }
    if (levelByNumber(progress.currentLevel) == null) {
      throw ArgumentError.value(
        progress.currentLevel,
        'progress',
        'Current level must exist in levels',
      );
    }
    if (levelByNumber(progress.maxLevel) == null) {
      throw ArgumentError.value(
        progress.maxLevel,
        'progress',
        'Maximum level must exist in levels',
      );
    }

    final rewardIds = this.levels
        .expand((level) => level.allRewards)
        .map((reward) => reward.id)
        .toList();
    if (rewardIds.toSet().length != rewardIds.length) {
      throw ArgumentError.value(
        levels,
        'levels',
        'Reward ids must be unique inside a season',
      );
    }
  }

  final String id;
  final String title;
  final String subtitle;
  final DateTime startsAt;
  final DateTime endsAt;
  final BattlePassPremium premium;
  final BattlePassProgress progress;
  final List<BattlePassLevel> levels;

  bool isActiveAt(DateTime instant) {
    return !instant.isBefore(startsAt) && instant.isBefore(endsAt);
  }

  bool isExpiredAt(DateTime instant) => !instant.isBefore(endsAt);

  BattlePassLevel? levelByNumber(int levelNumber) {
    for (final level in levels) {
      if (level.levelNumber == levelNumber) {
        return level;
      }
    }

    return null;
  }

  BattlePassReward? rewardById(String rewardId) {
    for (final level in levels) {
      final reward = level.rewardById(rewardId);
      if (reward != null) {
        return reward;
      }
    }

    return null;
  }

  BattlePassSeason replaceReward(BattlePassReward reward) {
    final levelIndex = levels.indexWhere(
      (level) => level.rewardById(reward.id) != null,
    );
    if (levelIndex == -1) {
      throw StateError('Reward ${reward.id} does not belong to season $id');
    }

    final updatedLevels = List<BattlePassLevel>.of(levels);
    updatedLevels[levelIndex] = updatedLevels[levelIndex].replaceReward(reward);
    return copyWith(levels: updatedLevels);
  }

  BattlePassSeason claimReward(String rewardId) {
    final reward = rewardById(rewardId);
    if (reward == null) {
      throw StateError('Reward $rewardId does not belong to season $id');
    }

    return replaceReward(reward.claim());
  }

  BattlePassSeason copyWith({
    String? id,
    String? title,
    String? subtitle,
    DateTime? startsAt,
    DateTime? endsAt,
    BattlePassPremium? premium,
    BattlePassProgress? progress,
    List<BattlePassLevel>? levels,
  }) {
    return BattlePassSeason(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      startsAt: startsAt ?? this.startsAt,
      endsAt: endsAt ?? this.endsAt,
      premium: premium ?? this.premium,
      progress: progress ?? this.progress,
      levels: levels ?? this.levels,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BattlePassSeason &&
            other.runtimeType == runtimeType &&
            other.id == id &&
            other.title == title &&
            other.subtitle == subtitle &&
            other.startsAt == startsAt &&
            other.endsAt == endsAt &&
            other.premium == premium &&
            other.progress == progress &&
            listEquals(other.levels, levels);
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    subtitle,
    startsAt,
    endsAt,
    premium,
    progress,
    Object.hashAll(levels),
  );
}
