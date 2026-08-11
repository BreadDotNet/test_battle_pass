import 'package:battle_pass/src/features/battle_pass/data/battle_pass_mock_scenario.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass.dart';

final class BattlePassState {
  const BattlePassState({required this.scenario, required this.season});

  final BattlePassMockScenario scenario;
  final BattlePassSeason season;
}
