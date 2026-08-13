import 'package:battle_pass/src/features/battle_pass/data/battle_pass_mock_scenario.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass.dart';

const _keepSelectedRewardId = Object();

final class BattlePassState {
  const BattlePassState({
    required this.scenario,
    required this.season,
    int rewardRailPage = 0,
    this.selectedRewardId,
  }) : rewardRailPage = rewardRailPage < 0
           ? 0
           : rewardRailPage > 1
           ? 1
           : rewardRailPage;

  final BattlePassMockScenario scenario;
  final BattlePassSeason season;
  final int rewardRailPage;
  final String? selectedRewardId;

  BattlePassState copyWith({
    BattlePassMockScenario? scenario,
    BattlePassSeason? season,
    int? rewardRailPage,
    Object? selectedRewardId = _keepSelectedRewardId,
  }) {
    return BattlePassState(
      scenario: scenario ?? this.scenario,
      season: season ?? this.season,
      rewardRailPage: rewardRailPage ?? this.rewardRailPage,
      selectedRewardId: identical(selectedRewardId, _keepSelectedRewardId)
          ? this.selectedRewardId
          : selectedRewardId as String?,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BattlePassState &&
            other.runtimeType == runtimeType &&
            other.scenario == scenario &&
            other.season == season &&
            other.rewardRailPage == rewardRailPage &&
            other.selectedRewardId == selectedRewardId;
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    scenario,
    season,
    rewardRailPage,
    selectedRewardId,
  );
}
