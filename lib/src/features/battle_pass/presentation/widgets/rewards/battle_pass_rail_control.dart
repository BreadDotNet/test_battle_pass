import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_motion.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_pressable.dart';
import 'package:flutter/material.dart';

class BattlePassRailControl extends StatelessWidget {
  const BattlePassRailControl({
    required this.asset,
    required this.semanticLabel,
    required this.enabled,
    required this.onPressed,
    super.key,
  });

  final String asset;
  final String semanticLabel;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !enabled,
      child: AnimatedOpacity(
        opacity: enabled ? 1 : 0,
        duration: BattlePassMotion.smartDuration(context),
        child: BattlePassPressable(
          semanticLabel: semanticLabel,
          borderRadius: BorderRadius.circular(100),
          onPressed: onPressed,
          child: Image(
            image: AssetImage(asset),
            fit: BoxFit.fill,
            filterQuality: FilterQuality.high,
          ),
        ),
      ),
    );
  }
}
