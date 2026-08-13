import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/data/battle_pass_mock_scenario.dart';
import 'package:flutter/material.dart';

class BattlePassDemoScenarioControl extends StatelessWidget {
  const BattlePassDemoScenarioControl({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () => _showScenarioDialog(context),
      child: child,
    );
  }

  Future<void> _showScenarioDialog(BuildContext context) {
    final currentScenario = BattlePassCubit.i(context).state.scenario;

    return showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Демо-сценарий'),
          contentPadding: const EdgeInsets.only(top: 12, bottom: 8),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: BattlePassMockScenario.values.map((scenario) {
              final isSelected = scenario == currentScenario;

              return ListTile(
                title: Text(_labelFor(scenario)),
                subtitle: isSelected
                    ? const Text('Исходный сценарий · нажмите, чтобы сбросить')
                    : null,
                trailing: isSelected ? const Icon(Icons.check_rounded) : null,
                onTap: () {
                  BattlePassCubit.i(context).selectScenario(scenario);
                  Navigator.of(dialogContext).pop();
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  String _labelFor(BattlePassMockScenario scenario) {
    return switch (scenario) {
      BattlePassMockScenario.premiumNotPurchased => 'Премиум не куплен',
      BattlePassMockScenario.premiumPurchasedRewardAvailable =>
        'Премиум куплен, награда доступна',
      BattlePassMockScenario.maximumLevel => 'Максимальный уровень',
    };
  }
}
