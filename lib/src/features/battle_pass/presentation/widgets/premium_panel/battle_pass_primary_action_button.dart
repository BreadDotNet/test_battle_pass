import 'dart:async';

import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_motion.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_pressable.dart';
import 'package:flutter/material.dart';

class BattlePassPrimaryActionButton extends StatefulWidget {
  const BattlePassPrimaryActionButton({required this.isEnabled, super.key});

  final bool isEnabled;

  @override
  State<BattlePassPrimaryActionButton> createState() =>
      _BattlePassPrimaryActionButtonState();
}

class _BattlePassPrimaryActionButtonState
    extends State<BattlePassPrimaryActionButton>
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
  void didUpdateWidget(BattlePassPrimaryActionButton oldWidget) {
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
