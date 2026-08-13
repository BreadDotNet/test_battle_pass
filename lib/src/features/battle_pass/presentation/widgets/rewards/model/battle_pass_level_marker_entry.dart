class BattlePassLevelMarkerEntry {
  const BattlePassLevelMarkerEntry({
    required this.left,
    required this.level,
    this.active = false,
  });

  final double left;
  final int level;
  final bool active;
}
