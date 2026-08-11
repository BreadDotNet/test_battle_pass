import 'package:battle_pass/src/core/bloc/bloc_wrapper.dart';
import 'package:battle_pass/src/core/di/di_provider.dart';
import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/data/battle_pass_data_source.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BattlePassProvider extends StatelessWidget {
  const BattlePassProvider({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocWrapper.single(
      provider: (child) => BlocProvider<BattlePassCubit>(
        create: (context) =>
            BattlePassCubit(context.readDependency<BattlePassDataSource>()),
        child: child,
      ),
      child: child,
    );
  }
}
