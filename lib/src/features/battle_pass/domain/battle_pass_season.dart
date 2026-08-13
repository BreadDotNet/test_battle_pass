import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_level.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_premium.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_progress.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_reward.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_task.dart';
import 'package:battle_pass/src/features/battle_pass/domain/internal/list_equality.dart';
import 'package:battle_pass/src/features/battle_pass/domain/premium_status.dart';
import 'package:battle_pass/src/features/battle_pass/domain/reward_status.dart';

class BattlePassSeason {
  static const _activePremiumActionLabel = 'Премиум активен';

  BattlePassSeason({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.startsAt,
    required this.endsAt,
    required this.premium,
    required this.progress,
    required List<BattlePassLevel> levels,
    required List<BattlePassTask> tasks,
  }) : levels = List.unmodifiable(levels),
       tasks = List.unmodifiable(tasks) {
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
    if (this.tasks.isEmpty || this.tasks.length > 20) {
      throw ArgumentError.value(
        tasks,
        'tasks',
        'A season must contain between 1 and 20 tasks',
      );
    }
    if (this.tasks.map((task) => task.id).toSet().length != this.tasks.length) {
      throw ArgumentError.value(tasks, 'tasks', 'Task ids must be unique');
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
  final List<BattlePassTask> tasks;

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

  BattlePassTask? taskById(String taskId) {
    for (final task in tasks) {
      if (task.id == taskId) {
        return task;
      }
    }

    return null;
  }

  BattlePassTask get featuredTask => tasks.first;

  BattlePassSeason claimTaskExperience(String taskId) {
    final taskIndex = tasks.indexWhere((task) => task.id == taskId);
    if (taskIndex == -1) {
      throw StateError('Task $taskId does not belong to season $id');
    }

    final task = tasks[taskIndex];
    final updatedTasks = List<BattlePassTask>.of(tasks);
    updatedTasks[taskIndex] = task.claimExperience();
    return copyWith(tasks: updatedTasks);
  }

  List<BattlePassReward> get availableRewards => List.unmodifiable(
    levels
        .expand((level) => level.allRewards)
        .where((reward) => reward.isClaimable),
  );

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

  BattlePassSeason claimAllAvailableRewards() {
    final rewardsToClaim = availableRewards;
    if (rewardsToClaim.isEmpty) {
      return this;
    }

    final updatedLevels = levels.map((level) {
      final updatedTracks = level.rewardTracks.map((track) {
        final updatedRewards = track.rewards.map((reward) {
          return reward.isClaimable ? reward.claim() : reward;
        }).toList();
        return track.copyWith(rewards: updatedRewards);
      }).toList();
      return level.copyWith(rewardTracks: updatedTracks);
    }).toList();

    return copyWith(levels: updatedLevels);
  }

  BattlePassSeason purchasePremium() {
    if (premium.isPurchased) {
      return this;
    }

    final updatedLevels = levels.map((level) {
      if (!progress.hasUnlockedLevel(level.levelNumber)) {
        return level;
      }

      final updatedTracks = level.rewardTracks.map((track) {
        if (!track.requiresPremium) {
          return track;
        }

        final updatedRewards = track.rewards.map((reward) {
          return reward.status == RewardStatus.locked
              ? reward.copyWith(status: RewardStatus.available)
              : reward;
        }).toList();

        return track.copyWith(rewards: updatedRewards);
      }).toList();

      return level.copyWith(rewardTracks: updatedTracks);
    }).toList();

    return copyWith(
      premium: premium.copyWith(
        status: PremiumStatus.purchased,
        purchaseActionLabel: _activePremiumActionLabel,
      ),
      levels: updatedLevels,
    );
  }

  BattlePassSeason increaseLevel() {
    if (progress.hasReachedMaxLevel) {
      return this;
    }

    final nextLevelNumber = progress.currentLevel + 1;
    final nextLevel = levelByNumber(nextLevelNumber);
    if (nextLevel == null) {
      return this;
    }

    final updatedProgress = progress.copyWith(
      currentLevel: nextLevelNumber,
      currentExperience: 0,
      experienceToNextLevel: nextLevelNumber >= progress.maxLevel
          ? 0
          : _experienceRequiredForNextLevel(nextLevelNumber),
    );

    return copyWith(
      progress: updatedProgress,
      levels: levels.map((level) {
        if (level.levelNumber != nextLevelNumber) {
          return level;
        }

        return _unlockLevelRewards(level);
      }).toList(),
    );
  }

  int _experienceRequiredForNextLevel(int currentLevelNumber) {
    final currentLevel = levelByNumber(currentLevelNumber);
    final upcomingLevel = levelByNumber(currentLevelNumber + 1);
    if (currentLevel == null || upcomingLevel == null) {
      return progress.experienceToNextLevel;
    }

    final thresholdDifference =
        upcomingLevel.requiredExperience - currentLevel.requiredExperience;
    return thresholdDifference > 0
        ? thresholdDifference
        : progress.experienceToNextLevel;
  }

  BattlePassLevel _unlockLevelRewards(BattlePassLevel level) {
    final updatedTracks = level.rewardTracks.map((track) {
      final updatedRewards = track.rewards.map((reward) {
        if (reward.status != RewardStatus.locked) {
          return reward;
        }

        if (track.requiresPremium && !premium.isPurchased) {
          return reward;
        }

        return reward.copyWith(status: RewardStatus.available);
      }).toList();

      return track.copyWith(rewards: updatedRewards);
    }).toList();

    return level.copyWith(rewardTracks: updatedTracks);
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
    List<BattlePassTask>? tasks,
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
      tasks: tasks ?? this.tasks,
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
            listEquals(other.levels, levels) &&
            listEquals(other.tasks, tasks);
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
    Object.hashAll(tasks),
  );
}
