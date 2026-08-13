import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_state.dart';
import 'package:battle_pass/src/features/battle_pass/data/battle_pass_data_source.dart';
import 'package:battle_pass/src/features/battle_pass/data/battle_pass_mock_scenario.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef BattlePassBuilder = BlocBuilder<BattlePassCubit, BattlePassState>;
typedef BattlePassListener = BlocListener<BattlePassCubit, BattlePassState>;
typedef BattlePassSelector<T> =
    BlocSelector<BattlePassCubit, BattlePassState, T>;

final class BattlePassCubit extends Cubit<BattlePassState> {
  static const _minRewardRailPage = 0;
  static const _maxRewardRailPage = 1;

  BattlePassCubit(BattlePassDataSource dataSource)
    : _dataSource = dataSource,
      super(
        _createState(dataSource, BattlePassMockScenario.premiumNotPurchased),
      );

  final BattlePassDataSource _dataSource;

  static BattlePassCubit i(BuildContext context) {
    return context.read<BattlePassCubit>();
  }

  void selectScenario(BattlePassMockScenario scenario) {
    final initialState = _createState(_dataSource, scenario);
    if (initialState == state) return;

    emit(initialState);
  }

  void purchasePremium() {
    _emitSeason(state.season.purchasePremium());
  }

  void increaseLevel() {
    _emitSeason(state.season.increaseLevel());
  }

  void claimReward(String rewardId) {
    final reward = state.season.rewardById(rewardId);
    if (reward == null || !reward.isClaimable) {
      return;
    }

    emit(
      state.copyWith(
        season: state.season.claimReward(rewardId),
        selectedRewardId: state.selectedRewardId == rewardId
            ? null
            : state.selectedRewardId,
      ),
    );
  }

  void claimAllAvailableRewards() {
    final season = state.season.claimAllAvailableRewards();
    if (season == state.season) return;

    emit(state.copyWith(season: season, selectedRewardId: null));
  }

  void claimTaskExperience(String taskId) {
    final task = state.season.taskById(taskId);
    if (task == null || !task.canClaimExperience) {
      return;
    }

    _emitSeason(state.season.claimTaskExperience(taskId));
  }

  void selectReward(String rewardId) {
    final reward = state.season.rewardById(rewardId);
    if (reward == null || reward.status == RewardStatus.locked) return;
    if (state.selectedRewardId == rewardId) return;

    emit(state.copyWith(selectedRewardId: rewardId));
  }

  void previousRewardPage() {
    _emitRewardRailPage(state.rewardRailPage - 1);
  }

  void nextRewardPage() {
    _emitRewardRailPage(state.rewardRailPage + 1);
  }

  void _emitSeason(BattlePassSeason season) {
    if (season == state.season) {
      return;
    }

    emit(state.copyWith(season: season));
  }

  void _emitRewardRailPage(int rewardRailPage) {
    final clampedRewardRailPage = rewardRailPage.clamp(
      _minRewardRailPage,
      _maxRewardRailPage,
    );
    if (clampedRewardRailPage == state.rewardRailPage) {
      return;
    }

    emit(state.copyWith(rewardRailPage: clampedRewardRailPage));
  }

  static BattlePassState _createState(
    BattlePassDataSource dataSource,
    BattlePassMockScenario scenario,
  ) {
    return BattlePassState(
      scenario: scenario,
      season: dataSource.load(scenario),
      rewardRailPage: 0,
      selectedRewardId: null,
    );
  }
}
