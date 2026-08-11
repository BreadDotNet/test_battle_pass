import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_state.dart';
import 'package:battle_pass/src/features/battle_pass/data/battle_pass_data_source.dart';
import 'package:battle_pass/src/features/battle_pass/data/battle_pass_mock_scenario.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef BattlePassBuilder = BlocBuilder<BattlePassCubit, BattlePassState>;
typedef BattlePassListener = BlocListener<BattlePassCubit, BattlePassState>;
typedef BattlePassSelector<T> =
    BlocSelector<BattlePassCubit, BattlePassState, T>;

final class BattlePassCubit extends Cubit<BattlePassState> {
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
    if (scenario == state.scenario) {
      return;
    }

    emit(_createState(_dataSource, scenario));
  }

  static BattlePassState _createState(
    BattlePassDataSource dataSource,
    BattlePassMockScenario scenario,
  ) {
    return BattlePassState(
      scenario: scenario,
      season: dataSource.load(scenario),
    );
  }
}
