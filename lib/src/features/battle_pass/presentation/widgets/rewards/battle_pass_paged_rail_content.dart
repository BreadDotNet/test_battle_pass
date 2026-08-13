import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_motion.dart';
import 'package:flutter/material.dart';

class BattlePassPagedRailContent extends StatelessWidget {
  const BattlePassPagedRailContent({
    required this.page,
    required this.child,
    super.key,
  });

  static const _pageStep = 234.0;

  final int page;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: -_pageStep * page),
      duration: BattlePassMotion.smartDuration(context),
      curve: Curves.easeOut,
      builder: (context, offset, child) {
        return Transform.translate(offset: Offset(offset, 0), child: child);
      },
      child: child,
    );
  }
}
