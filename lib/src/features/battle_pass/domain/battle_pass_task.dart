class BattlePassTask {
  BattlePassTask({
    required this.id,
    required this.description,
    required this.rewardExperience,
    required this.progress,
    required this.target,
    this.experienceClaimed = false,
  }) {
    if (id.isEmpty) {
      throw ArgumentError.value(id, 'id', 'Must not be empty');
    }
    if (description.isEmpty) {
      throw ArgumentError.value(
        description,
        'description',
        'Must not be empty',
      );
    }
    if (rewardExperience <= 0) {
      throw ArgumentError.value(
        rewardExperience,
        'rewardExperience',
        'Must be greater than zero',
      );
    }
    if (target <= 0) {
      throw ArgumentError.value(target, 'target', 'Must be greater than zero');
    }
    if (progress < 0 || progress > target) {
      throw ArgumentError.value(
        progress,
        'progress',
        'Must be between zero and target',
      );
    }
    if (experienceClaimed && !isCompleted) {
      throw ArgumentError.value(
        experienceClaimed,
        'experienceClaimed',
        'An incomplete task cannot have a claimed reward',
      );
    }
  }

  final String id;
  final String description;
  final int rewardExperience;
  final int progress;
  final int target;
  final bool experienceClaimed;

  bool get isCompleted => progress >= target;
  bool get canClaimExperience => isCompleted && !experienceClaimed;

  BattlePassTask claimExperience() {
    if (!canClaimExperience) {
      throw StateError('Task $id experience cannot be claimed');
    }

    return copyWith(experienceClaimed: true);
  }

  BattlePassTask copyWith({
    String? id,
    String? description,
    int? rewardExperience,
    int? progress,
    int? target,
    bool? experienceClaimed,
  }) {
    return BattlePassTask(
      id: id ?? this.id,
      description: description ?? this.description,
      rewardExperience: rewardExperience ?? this.rewardExperience,
      progress: progress ?? this.progress,
      target: target ?? this.target,
      experienceClaimed: experienceClaimed ?? this.experienceClaimed,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BattlePassTask &&
            other.runtimeType == runtimeType &&
            other.id == id &&
            other.description == description &&
            other.rewardExperience == rewardExperience &&
            other.progress == progress &&
            other.target == target &&
            other.experienceClaimed == experienceClaimed;
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    description,
    rewardExperience,
    progress,
    target,
    experienceClaimed,
  );
}
