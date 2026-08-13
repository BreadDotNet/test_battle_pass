import 'dart:ui';

import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_motion.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_crown.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_information_button.dart';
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
            child: const _LockedHeroGlow(),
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
          child: _LockedHeroCaption(),
        ),
      ],
    );
  }
}

class _LockedHeroGlow extends StatelessWidget {
  const _LockedHeroGlow();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: const [
        Positioned(
          left: 1110,
          top: 260,
          width: 320,
          height: 320,
          child: _BlurredGlow(color: Color(0x558BFFFF), sigma: 106.85),
        ),
        Positioned(
          left: 1091,
          top: 241,
          width: 358,
          height: 358,
          child: _BlurredGlow(color: Color(0x2EFFFFFF), sigma: 61.2),
        ),
        Positioned(
          left: 1091,
          top: 241,
          width: 358,
          height: 358,
          child: _BlurredGlow(color: Color(0x1FFFFFFF), sigma: 83.6),
        ),
      ],
    );
  }
}

class _BlurredGlow extends StatelessWidget {
  const _BlurredGlow({required this.color, required this.sigma});

  final Color color;
  final double sigma;

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
      child: DecoratedBox(
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}

class _LockedHeroCaption extends StatelessWidget {
  const _LockedHeroCaption();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          width: 324,
          height: 39,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: BattlePassDesign.premiumGradient,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                const SizedBox(width: 12),
                const BattlePassCrown(
                  color: BattlePassDesign.darkText,
                  size: 30,
                ),
                const SizedBox(width: 10),
                Text(
                  'Доступно с прокачкой!',
                  style: BattlePassDesign.medium22(BattlePassDesign.darkText),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 55,
          top: 49,
          width: 214,
          height: 47,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Мега пак', style: BattlePassDesign.semibold36()),
              const Spacer(),
              const BattlePassInformationButton(
                title: 'Мега пак',
                description:
                    'Финальный набор Battle Pass. Купите премиум и повышайте уровень, чтобы открыть его.',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
