import 'package:battle_pass/src/core/navigation/app_route_paths.dart';
import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_season.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_layout_profile.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/model/battle_pass_view_state.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_header.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_state_transition.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/task_card/battle_pass_task_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BattlePassPrimaryColumn extends StatelessWidget {
  const BattlePassPrimaryColumn({
    required this.season,
    required this.profile,
    super.key,
  });

  static const _designWidth = 606.0;
  static const _designHeight = 620.0;

  final BattlePassSeason season;
  final BattlePassLayoutProfile profile;

  @override
  Widget build(BuildContext context) {
    final designContent = SizedBox(
      width: _designWidth,
      height: _designHeight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 37),
          const BattlePassHeader(),
          const SizedBox(height: 53),
          SizedBox(
            width: 400,
            height: 400,
            child: BattlePassStateTransition(
              stateKey: season.viewState,
              child: BattlePassTaskCard(
                season: season,
                onOpenTasks: () => context.push(AppRoutePaths.tasks),
                onClaimTaskExperience: (taskId) {
                  BattlePassCubit.i(context).claimTaskExperience(taskId);
                },
              ),
            ),
          ),
        ],
      ),
    );

    if (profile == BattlePassLayoutProfile.wide) {
      return OverflowBox(
        alignment: Alignment.topLeft,
        minWidth: _designWidth,
        maxWidth: _designWidth,
        minHeight: _designHeight,
        maxHeight: _designHeight,
        child: designContent,
      );
    }

    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.topLeft,
      child: designContent,
    );
  }
}
