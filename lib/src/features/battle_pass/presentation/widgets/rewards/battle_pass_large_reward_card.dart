import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_motion.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_claim_reward_button.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_quantity_badge.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_reward_badge_view.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_reward_visual.dart';
import 'package:flutter/material.dart';

class BattlePassLargeRewardCard extends StatefulWidget {
  const BattlePassLargeRewardCard({required this.visual, super.key});

  final BattlePassRewardVisual visual;

  @override
  State<BattlePassLargeRewardCard> createState() =>
      _BattlePassLargeRewardCardState();
}

class _BattlePassLargeRewardCardState extends State<BattlePassLargeRewardCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _glowController;
  late final Animation<double> _glowStrength;
  bool _motionEnabled = false;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: BattlePassMotion.claimGlowSequence,
    );
    _glowStrength = TweenSequence<double>([
      TweenSequenceItem(tween: ConstantTween(1), weight: 600),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.0,
          end: 0.45,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 300,
      ),
      TweenSequenceItem(tween: ConstantTween(0.45), weight: 300),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.45,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 200,
      ),
    ]).animate(_glowController);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncMotion();
  }

  @override
  void didUpdateWidget(BattlePassLargeRewardCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.visual.rewardId != widget.visual.rewardId) _syncMotion();
  }

  void _syncMotion() {
    final motionEnabled =
        widget.visual.rewardId != null && BattlePassMotion.isEnabled(context);
    if (_motionEnabled == motionEnabled) return;

    _motionEnabled = motionEnabled;
    if (motionEnabled) {
      _glowController.repeat();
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
    return AnimatedBuilder(
      animation: _glowStrength,
      builder: (context, child) {
        return DecoratedBox(
          decoration: BoxDecoration(
            gradient: widget.visual.gradient,
            borderRadius: BorderRadius.circular(30),
            border: widget.visual.selected
                ? Border.all(color: BattlePassDesign.primaryText, width: 4)
                : widget.visual.rewardId != null
                ? Border.all(color: BattlePassDesign.success, width: 4)
                : null,
            boxShadow: widget.visual.rewardId != null
                ? [
                    BoxShadow(
                      color: const Color(
                        0xB33BCF6C,
                      ).withValues(alpha: 0.7 * _glowStrength.value),
                      blurRadius: 24,
                    ),
                  ]
                : null,
          ),
          child: child,
        );
      },
      child: Stack(
        children: [
          Positioned(
            left: 29.333,
            top: 5,
            width: 183.333,
            height: 170,
            child: Image.asset(
              widget.visual.asset,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.high,
            ),
          ),
          Positioned(
            left: 34,
            top: 10,
            width: 55,
            height: 50,
            child: BattlePassRewardBadgeView(type: widget.visual.badge),
          ),
          Positioned(
            left: 145,
            top: 92,
            width: 69,
            height: 36,
            child: BattlePassQuantityBadge(amount: widget.visual.amount),
          ),
          if (widget.visual.rewardId case final rewardId?)
            Positioned(
              left: 13,
              top: 149,
              width: 198,
              height: 60,
              child: BattlePassClaimRewardButton(
                onPressed: () {
                  BattlePassCubit.i(context).claimReward(rewardId);
                },
              ),
            ),
          if (widget.visual.claimed)
            const Positioned(
              right: 14,
              top: 14,
              child: Icon(
                Icons.done_all_rounded,
                size: 48,
                color: BattlePassDesign.success,
              ),
            ),
        ],
      ),
    );
  }
}
