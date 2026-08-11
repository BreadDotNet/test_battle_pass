class BattlePassProgress {
  BattlePassProgress({
    required this.currentLevel,
    required this.currentExperience,
    required this.experienceToNextLevel,
    required this.maxLevel,
  }) {
    if (currentLevel <= 0) {
      throw ArgumentError.value(
        currentLevel,
        'currentLevel',
        'Must be greater than zero',
      );
    }
    if (maxLevel < currentLevel) {
      throw ArgumentError.value(
        maxLevel,
        'maxLevel',
        'Must be greater than or equal to currentLevel',
      );
    }
    if (currentExperience < 0) {
      throw ArgumentError.value(
        currentExperience,
        'currentExperience',
        'Must not be negative',
      );
    }
    if (experienceToNextLevel < 0) {
      throw ArgumentError.value(
        experienceToNextLevel,
        'experienceToNextLevel',
        'Must not be negative',
      );
    }
    if (hasReachedMaxLevel && experienceToNextLevel != 0) {
      throw ArgumentError.value(
        experienceToNextLevel,
        'experienceToNextLevel',
        'Must be zero at maximum level',
      );
    }
    if (!hasReachedMaxLevel && experienceToNextLevel == 0) {
      throw ArgumentError.value(
        experienceToNextLevel,
        'experienceToNextLevel',
        'Must be greater than zero before maximum level',
      );
    }
    if (!hasReachedMaxLevel && currentExperience > experienceToNextLevel) {
      throw ArgumentError.value(
        currentExperience,
        'currentExperience',
        'Must not exceed experienceToNextLevel',
      );
    }
  }

  final int currentLevel;
  final int currentExperience;
  final int experienceToNextLevel;
  final int maxLevel;

  bool get hasReachedMaxLevel => currentLevel >= maxLevel;

  double get fraction {
    if (hasReachedMaxLevel) {
      return 1;
    }

    return currentExperience / experienceToNextLevel;
  }

  bool hasUnlockedLevel(int levelNumber) {
    return levelNumber > 0 && levelNumber <= currentLevel;
  }

  BattlePassProgress copyWith({
    int? currentLevel,
    int? currentExperience,
    int? experienceToNextLevel,
    int? maxLevel,
  }) {
    return BattlePassProgress(
      currentLevel: currentLevel ?? this.currentLevel,
      currentExperience: currentExperience ?? this.currentExperience,
      experienceToNextLevel:
          experienceToNextLevel ?? this.experienceToNextLevel,
      maxLevel: maxLevel ?? this.maxLevel,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BattlePassProgress &&
            other.runtimeType == runtimeType &&
            other.currentLevel == currentLevel &&
            other.currentExperience == currentExperience &&
            other.experienceToNextLevel == experienceToNextLevel &&
            other.maxLevel == maxLevel;
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    currentLevel,
    currentExperience,
    experienceToNextLevel,
    maxLevel,
  );
}
