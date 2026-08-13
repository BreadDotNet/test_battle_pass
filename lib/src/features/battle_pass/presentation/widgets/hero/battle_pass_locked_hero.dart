import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_motion.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/hero/battle_pass_locked_hero_caption.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/hero/battle_pass_locked_hero_glow.dart';
import 'package:flutter/material.dart';

class BattlePassLockedHero extends StatefulWidget {
  const BattlePassLockedHero({super.key});

  @override
  State<BattlePassLockedHero> createState() => _BattlePassLockedHeroState();
}

class _BattlePassLockedHeroState extends State<BattlePassLockedHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _glowController;
  bool _motionEnabled = false;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: BattlePassMotion.smartAnimate,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final motionEnabled = BattlePassMotion.isEnabled(context);
    if (_motionEnabled == motionEnabled) return;

    _motionEnabled = motionEnabled;
    if (motionEnabled) {
      _glowController.repeat(reverse: true);
    } else {
      _glowController
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _glowController,
            child: const BattlePassLockedHeroGlow(),
            builder: (context, child) {
              final pulse = Curves.easeInOut.transform(_glowController.value);
              return Opacity(opacity: 1 - (pulse * 0.22), child: child);
            },
          ),
        ),
        Positioned(
          left: 1006,
          top: 105,
          width: 521,
          height: 521,
          child: ClipRect(
            child: Stack(
              children: [
                Positioned(
                  left: 108.9,
                  top: 57.7,
                  width: 302.7,
                  height: 405.6,
                  child: Image.asset(
                    BattlePassAssets.lockedVest,
                    fit: BoxFit.fill,
                    filterQuality: FilterQuality.high,
                  ),
                ),
              ],
            ),
          ),
        ),
        const Positioned(
          left: 1105,
          top: 595,
          width: 324,
          height: 96,
          child: BattlePassLockedHeroCaption(),
        ),
      ],
    );
  }
}
