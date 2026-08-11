import 'package:battle_pass/src/features/battle_pass/domain/premium_status.dart';

class BattlePassPremium {
  BattlePassPremium({
    required this.status,
    required this.priceLabel,
    required this.purchaseActionLabel,
  }) {
    if (priceLabel.isEmpty) {
      throw ArgumentError.value(priceLabel, 'priceLabel', 'Must not be empty');
    }
    if (purchaseActionLabel.isEmpty) {
      throw ArgumentError.value(
        purchaseActionLabel,
        'purchaseActionLabel',
        'Must not be empty',
      );
    }
  }

  final PremiumStatus status;
  final String priceLabel;
  final String purchaseActionLabel;

  bool get isPurchased => status == PremiumStatus.purchased;

  BattlePassPremium copyWith({
    PremiumStatus? status,
    String? priceLabel,
    String? purchaseActionLabel,
  }) {
    return BattlePassPremium(
      status: status ?? this.status,
      priceLabel: priceLabel ?? this.priceLabel,
      purchaseActionLabel: purchaseActionLabel ?? this.purchaseActionLabel,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BattlePassPremium &&
            other.runtimeType == runtimeType &&
            other.status == status &&
            other.priceLabel == priceLabel &&
            other.purchaseActionLabel == purchaseActionLabel;
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, status, priceLabel, purchaseActionLabel);
}
