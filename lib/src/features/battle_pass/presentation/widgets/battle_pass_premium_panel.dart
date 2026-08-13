import 'dart:async';

import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass_season.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_motion.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_crown.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_pressable.dart';
import 'package:flutter/material.dart';

class BattlePassPremiumPanel extends StatelessWidget {
  const BattlePassPremiumPanel({required this.season, super.key});

  final BattlePassSeason season;

  bool get _isLocked => !season.premium.isPurchased;
  bool get _isMaxLevel => season.progress.hasReachedMaxLevel;

  @override
  Widget build(BuildContext context) {
    if (_isLocked) {
      return SizedBox(
        width: 605,
        height: 690,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                BattlePassAssets.premiumLockedPanel,
                fit: BoxFit.fill,
                filterQuality: FilterQuality.high,
              ),
            ),
            Positioned(
              left: 125,
              top: 520,
              width: 400,
              height: 100,
              child: BattlePassPressable(
                semanticLabel: 'Купить премиум',
                onPressed: BattlePassCubit.i(context).purchasePremium,
                child: const SizedBox.expand(),
              ),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      width: 605,
      height: 717,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            bottom: 27,
            child: Image.asset(
              BattlePassAssets.levelUpPanel,
              fit: BoxFit.fill,
              filterQuality: FilterQuality.high,
            ),
          ),
          const Positioned(
            left: 125,
            top: 367,
            width: 400,
            child: _PanelTitle(
              title: 'Повышение уровня',
              subtitle:
                  'Повышай уровень боевого\nпропуска и забирай новые награды!',
            ),
          ),
          Positioned(
            left: 125,
            top: 520,
            width: 400,
            height: 100,
            child: _PrimaryActionButton(isEnabled: !_isMaxLevel),
          ),
          if (_isMaxLevel)
            Positioned(
              left: 125,
              top: 643,
              width: 400,
              height: 74,
              child: _ClaimAllButton(
                hasAvailableRewards: season.levels.any(
                  (level) =>
                      level.allRewards.any((reward) => reward.isClaimable),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PanelTitle extends StatelessWidget {
  const _PanelTitle({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: BattlePassDesign.semibold36(BattlePassDesign.gold),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: BattlePassDesign.medium26(
            BattlePassDesign.primaryText.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }
}

class _PrimaryActionButton extends StatefulWidget {
  const _PrimaryActionButton({required this.isEnabled});

  final bool isEnabled;

  @override
  State<_PrimaryActionButton> createState() => _PrimaryActionButtonState();
}

class _PrimaryActionButtonState extends State<_PrimaryActionButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _glowController;
  Timer? _startTimer;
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
    _syncMotion();
  }

  @override
  void didUpdateWidget(_PrimaryActionButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isEnabled != widget.isEnabled) _syncMotion();
  }

  void _syncMotion() {
    final motionEnabled =
        widget.isEnabled && BattlePassMotion.isEnabled(context);
    if (_motionEnabled == motionEnabled) return;

    _motionEnabled = motionEnabled;
    _startTimer?.cancel();
    _startTimer = null;

    if (motionEnabled) {
      _startTimer = Timer(BattlePassMotion.primaryActionDelay, () {
        if (mounted && _motionEnabled) {
          _glowController.repeat(reverse: true);
        }
      });
    } else {
      _glowController
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _startTimer?.cancel();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BattlePassPressable(
      semanticLabel: widget.isEnabled
          ? 'Повысить уровень'
          : 'Достигнут максимальный уровень',
      onPressed: widget.isEnabled
          ? BattlePassCubit.i(context).increaseLevel
          : null,
      child: AnimatedBuilder(
        animation: _glowController,
        builder: (context, child) {
          final pulse = Curves.easeOut.transform(_glowController.value);
          final glowStrength = 1 - (pulse * 0.28);

          return DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: widget.isEnabled
                  ? const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFEFCB4C), Color(0xFFDE8029)],
                    )
                  : null,
              color: widget.isEnabled
                  ? null
                  : BattlePassDesign.primaryText.withValues(alpha: 0.1),
              boxShadow: widget.isEnabled
                  ? [
                      BoxShadow(
                        color: const Color(
                          0xB3FF8A00,
                        ).withValues(alpha: (0.7 * glowStrength)),
                        blurRadius: 41.5 * glowStrength,
                        offset: const Offset(0, 8),
                      ),
                    ]
                  : null,
            ),
            child: child,
          );
        },
        child: Center(
          child: widget.isEnabled
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.north_rounded,
                      size: 40,
                      color: BattlePassDesign.darkText,
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Повысить уровень',
                      style: BattlePassDesign.medium30(
                        BattlePassDesign.darkText,
                      ),
                    ),
                  ],
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'Достигнут максимальный\nуровень',
                    textAlign: TextAlign.center,
                    style: BattlePassDesign.medium22(
                      BattlePassDesign.primaryText.withValues(alpha: 0.3),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

class _ClaimAllButton extends StatelessWidget {
  const _ClaimAllButton({required this.hasAvailableRewards});

  final bool hasAvailableRewards;

  @override
  Widget build(BuildContext context) {
    return BattlePassPressable(
      semanticLabel: hasAvailableRewards
          ? 'Забрать все награды'
          : 'Все награды получены',
      onPressed: hasAvailableRewards
          ? BattlePassCubit.i(context).claimAllAvailableRewards
          : null,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: hasAvailableRewards
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF56B877), Color(0xFF449660)],
                )
              : null,
          color: hasAvailableRewards
              ? null
              : BattlePassDesign.primaryText.withValues(alpha: 0.1),
          boxShadow: hasAvailableRewards
              ? const [
                  BoxShadow(
                    color: Color(0xB33BCF6C),
                    blurRadius: 45.1,
                    offset: Offset(0, 8),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              BattlePassCrown(
                color: BattlePassDesign.primaryText.withValues(
                  alpha: hasAvailableRewards ? 1 : 0.3,
                ),
                size: 30,
              ),
              const SizedBox(width: 12),
              Text(
                hasAvailableRewards
                    ? 'Забрать все награды'
                    : 'Все награды получены',
                style: BattlePassDesign.medium30(
                  BattlePassDesign.primaryText.withValues(
                    alpha: hasAvailableRewards ? 1 : 0.3,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
