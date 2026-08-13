import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_reward_visual.dart';

class BattlePassRewardRailEntry {
  const BattlePassRewardRailEntry({
    required this.level,
    required this.width,
    required this.visual,
    this.cardLeft = 0,
    this.cardTop = 64,
    this.connectorLeft = 224,
    this.markerLeft = 20,
    this.showsConnector = true,
    this.showsLevelMarker = true,
    this.markerLevel,
    this.levelActive = false,
    this.levelMaximum = false,
  });

  final int level;
  final double width;
  final BattlePassRewardVisual visual;
  final double cardLeft;
  final double cardTop;
  final double connectorLeft;
  final double markerLeft;
  final bool showsConnector;
  final bool showsLevelMarker;
  final int? markerLevel;
  final bool levelActive;
  final bool levelMaximum;
}
