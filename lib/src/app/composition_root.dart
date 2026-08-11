import 'package:battle_pass/src/core/di/di_container.dart';
import 'package:battle_pass/src/features/battle_pass/data/battle_pass_data_source.dart';
import 'package:battle_pass/src/features/battle_pass/data/battle_pass_mock_data_source.dart';

DIContainer createAppDependencies() {
  final container = DIContainer();

  container.register<BattlePassDataSource>(const BattlePassMockDataSource());

  return container;
}
