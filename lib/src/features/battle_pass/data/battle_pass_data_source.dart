import 'package:battle_pass/src/core/di/dependency.dart';
import 'package:battle_pass/src/features/battle_pass/data/battle_pass_mock_scenario.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass.dart';

abstract interface class BattlePassDataSource implements DataSource {
  BattlePassSeason load(BattlePassMockScenario scenario);
}
