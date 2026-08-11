import 'package:battle_pass/src/features/battle_pass/domain/reward_kind.dart';
import 'package:battle_pass/src/features/battle_pass/domain/reward_status.dart';

class BattlePassReward {
  BattlePassReward({
    required this.id,
    required this.kind,
    required this.title,
    required this.iconAssetKey,
    required this.amount,
    required this.status,
  }) {
    if (id.isEmpty) {
      throw ArgumentError.value(id, 'id', 'Must not be empty');
    }
    if (title.isEmpty) {
      throw ArgumentError.value(title, 'title', 'Must not be empty');
    }
    if (iconAssetKey.isEmpty) {
      throw ArgumentError.value(
        iconAssetKey,
        'iconAssetKey',
        'Must not be empty',
      );
    }
    if (amount <= 0) {
      throw ArgumentError.value(amount, 'amount', 'Must be greater than zero');
    }
  }

  final String id;
  final RewardKind kind;
  final String title;
  final String iconAssetKey;
  final int amount;
  final RewardStatus status;

  bool get isClaimable => status == RewardStatus.available;

  BattlePassReward claim() {
    if (!isClaimable) {
      throw StateError('Reward $id is not available for claiming');
    }

    return copyWith(status: RewardStatus.claimed);
  }

  BattlePassReward copyWith({
    String? id,
    RewardKind? kind,
    String? title,
    String? iconAssetKey,
    int? amount,
    RewardStatus? status,
  }) {
    return BattlePassReward(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      iconAssetKey: iconAssetKey ?? this.iconAssetKey,
      amount: amount ?? this.amount,
      status: status ?? this.status,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BattlePassReward &&
            other.runtimeType == runtimeType &&
            other.id == id &&
            other.kind == kind &&
            other.title == title &&
            other.iconAssetKey == iconAssetKey &&
            other.amount == amount &&
            other.status == status;
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, kind, title, iconAssetKey, amount, status);
}
