import 'dart:math' as math;

import 'package:battle_pass/src/features/battle_pass/application/cubit/battle_pass_cubit/battle_pass_cubit.dart';
import 'package:battle_pass/src/features/battle_pass/domain/battle_pass.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_motion.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/model/battle_pass_view_state.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_crown.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/battle_pass_pressable.dart';
import 'package:flutter/material.dart';

class BattlePassRewards extends StatelessWidget {
  const BattlePassRewards({
    required this.season,
    required this.rewardRailPage,
    required this.selectedRewardId,
    super.key,
  });

  final BattlePassSeason season;
  final int rewardRailPage;
  final String? selectedRewardId;

  @override
  Widget build(BuildContext context) {
    final isLocked = season.viewState == BattlePassViewState.premiumLocked;

    return ClipRect(
      child: SizedBox(
        width: 1894,
        height: 360,
        child: AnimatedSwitcher(
          duration: BattlePassMotion.transitionDuration(context),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeOut,
          layoutBuilder: (currentChild, previousChildren) {
            return Stack(
              fit: StackFit.expand,
              children: [...previousChildren, ?currentChild],
            );
          },
          transitionBuilder: (child, animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: KeyedSubtree(
            key: ValueKey(isLocked),
            child: isLocked
                ? _LockedRewards(rewardRailPage: rewardRailPage)
                : _PurchasedRewards(
                    season: season,
                    rewardRailPage: rewardRailPage,
                    selectedRewardId: selectedRewardId,
                  ),
          ),
        ),
      ),
    );
  }
}

class _LockedRewards extends StatelessWidget {
  const _LockedRewards({required this.rewardRailPage});

  final int rewardRailPage;

  static const _rewardX = [
    0.0,
    202.0,
    404.0,
    638.0,
    872.0,
    1106.0,
    1340.0,
    1574.0,
  ];
  static const _arrowX = [636.0, 870.0, 1104.0, 1338.0, 1572.0];
  static const _rewards = [
    _RewardVisual(
      level: 1,
      asset: BattlePassAssets.rewardBelt,
      badge: _RewardBadge.premium,
      gradient: _neutralGradient,
    ),
    _RewardVisual(
      level: 1,
      asset: BattlePassAssets.rewardBag,
      badge: _RewardBadge.premium,
      gradient: _blueGradient,
    ),
    _RewardVisual(
      level: 2,
      asset: BattlePassAssets.rewardFuel,
      badge: _RewardBadge.premium,
      gradient: _premiumGradient,
      selected: true,
    ),
    _RewardVisual(
      level: 2,
      asset: BattlePassAssets.rewardLollipop,
      badge: _RewardBadge.gift,
      gradient: _neutralGradient,
      dimmed: true,
      claimed: true,
    ),
    _RewardVisual(
      level: 3,
      asset: BattlePassAssets.rewardPass,
      badge: _RewardBadge.gift,
      gradient: _neutralGradient,
    ),
    _RewardVisual(
      level: 3,
      asset: BattlePassAssets.rewardRedMask,
      badge: _RewardBadge.premium,
      gradient: _premiumGradient,
    ),
    _RewardVisual(
      level: 4,
      asset: BattlePassAssets.rewardWhiteMask,
      badge: _RewardBadge.gift,
      gradient: _neutralGradient,
    ),
    _RewardVisual(
      level: 4,
      asset: BattlePassAssets.rewardBelt,
      badge: _RewardBadge.gift,
      gradient: _neutralGradient,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: _PagedRailContent(
            page: rewardRailPage,
            child: Stack(
              children: [
                for (var index = 0; index < _rewards.length; index++)
                  Positioned(
                    left: _rewardX[index],
                    top: 64,
                    width: 242,
                    height: 240,
                    child: _SmallRewardCard(visual: _rewards[index]),
                  ),
                for (final x in _arrowX)
                  Positioned(
                    left: x,
                    top: 174,
                    width: 12,
                    height: 20,
                    child: CustomPaint(
                      painter: _RailArrowPainter(
                        BattlePassDesign.primaryText.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                const Positioned(
                  left: 761,
                  top: 325,
                  width: 2072,
                  height: 10,
                  child: _RewardProgressLine(filledWidth: 353),
                ),
                const Positioned(
                  left: 6,
                  top: 300,
                  width: 596,
                  height: 60,
                  child: _PremiumRewardsLabel(),
                ),
                const Positioned.fill(
                  child: _LevelMarkers(
                    entries: [
                      _LevelMarkerEntry(left: 728, level: 1, active: true),
                      _LevelMarkerEntry(left: 960, level: 2, active: true),
                      _LevelMarkerEntry(left: 1192, level: 3),
                      _LevelMarkerEntry(left: 1424, level: 4),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        _RailControls(page: rewardRailPage),
        const Positioned(
          left: 1652,
          top: 70,
          width: 242,
          height: 220,
          child: _FinalRewardCard(),
        ),
        const Positioned(
          left: 1743,
          top: 300,
          width: 60,
          height: 60,
          child: _LevelMarker(level: '10'),
        ),
      ],
    );
  }
}

class _PurchasedRewards extends StatelessWidget {
  const _PurchasedRewards({
    required this.season,
    required this.rewardRailPage,
    required this.selectedRewardId,
  });

  final BattlePassSeason season;
  final int rewardRailPage;
  final String? selectedRewardId;

  bool get _isMaximumLevel => season.progress.hasReachedMaxLevel;

  double get _progressWidth {
    if (_isMaximumLevel) return 2072;

    final completedSteps = (season.progress.currentLevel - 4).clamp(0, 6);
    return 821 + ((2072 - 821) * (completedSteps / 6));
  }

  BattlePassReward? _availableRewardAt(int level) {
    final rewards = season.levelByNumber(level)?.allRewards ?? const [];
    for (final reward in rewards) {
      if (reward.isClaimable) return reward;
    }
    return null;
  }

  BattlePassReward? _selectableRewardAt(int level) {
    final rewards = season.levelByNumber(level)?.allRewards ?? const [];
    for (final reward in rewards) {
      if (reward.isClaimable) return reward;
    }
    for (final reward in rewards) {
      if (reward.status == RewardStatus.claimed) return reward;
    }
    return null;
  }

  bool _isClaimedAt(int level) {
    final rewards = season.levelByNumber(level)?.allRewards ?? const [];
    return rewards.isNotEmpty &&
        rewards.every((reward) => reward.status == RewardStatus.claimed);
  }

  _RewardVisual _visualFor({
    required int level,
    required String asset,
    required _RewardBadge badge,
    required Gradient gradient,
  }) {
    final availableReward = _availableRewardAt(level);
    final selectableReward = _selectableRewardAt(level);
    final isClaimed = _isClaimedAt(level);

    return _RewardVisual(
      level: level,
      asset: asset,
      badge: badge,
      gradient: gradient,
      rewardId: availableReward?.id,
      selectionRewardId: selectableReward?.id,
      large: availableReward != null,
      selected: selectableReward?.id == selectedRewardId,
      dimmed: isClaimed || level > season.progress.currentLevel + 3,
      claimed: isClaimed,
    );
  }

  @override
  Widget build(BuildContext context) {
    final visuals = [
      _visualFor(
        level: 2,
        asset: BattlePassAssets.rewardPass,
        badge: _RewardBadge.gift,
        gradient: _blueGradient,
      ),
      _visualFor(
        level: 3,
        asset: BattlePassAssets.rewardRedMask,
        badge: _RewardBadge.premium,
        gradient: _premiumGradient,
      ),
      _visualFor(
        level: 4,
        asset: _isMaximumLevel
            ? BattlePassAssets.rewardWhiteMask
            : BattlePassAssets.rewardHero,
        badge: _RewardBadge.gift,
        gradient: _neutralGradient,
      ),
      _visualFor(
        level: 5,
        asset: BattlePassAssets.rewardBelt,
        badge: _RewardBadge.gift,
        gradient: _neutralGradient,
      ),
      _visualFor(
        level: 6,
        asset: _isMaximumLevel
            ? BattlePassAssets.rewardBlueMask
            : BattlePassAssets.rewardGasMask,
        badge: _RewardBadge.gift,
        gradient: _isMaximumLevel ? _neutralGradient : _premiumGradient,
      ),
      _visualFor(
        level: 7,
        asset: _isMaximumLevel
            ? BattlePassAssets.rewardGrinch
            : BattlePassAssets.rewardBlueMask,
        badge: _RewardBadge.gift,
        gradient: _isMaximumLevel ? _premiumGradient : _neutralGradient,
      ),
      _visualFor(
        level: 8,
        asset: _isMaximumLevel
            ? BattlePassAssets.rewardGasMask
            : BattlePassAssets.rewardGrinch,
        badge: _RewardBadge.gift,
        gradient: _isMaximumLevel ? _neutralGradient : _premiumGradient,
      ),
    ];
    const rewardX = [86.0, 320.0, 550.0, 784.0, 1018.0, 1252.0, 1486.0];

    return Stack(
      children: [
        Positioned.fill(
          child: _PagedRailContent(
            page: rewardRailPage,
            child: Stack(
              children: [
                for (var index = 0; index < visuals.length; index++)
                  Positioned(
                    left: rewardX[index],
                    top: 64,
                    width: 242,
                    height: 240,
                    child: _AnimatedRewardSlot(visual: visuals[index]),
                  ),
                for (final x in const [
                  310.0,
                  544.0,
                  778.0,
                  1012.0,
                  1246.0,
                  1480.0,
                ])
                  Positioned(
                    left: x,
                    top: 174,
                    width: 12,
                    height: 20,
                    child: CustomPaint(
                      painter: _RailArrowPainter(
                        BattlePassDesign.primaryText.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                Positioned(
                  left: 6,
                  top: 325,
                  width: 2072,
                  height: 10,
                  child: _RewardProgressLine(filledWidth: _progressWidth),
                ),
                Positioned.fill(
                  child: _LevelMarkers(
                    entries: List.generate(
                      7,
                      (index) => _LevelMarkerEntry(
                        left: 106 + (index * 234),
                        level: index + 2,
                        active:
                            _isMaximumLevel ||
                            index + 2 <= season.progress.currentLevel,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        _RailControls(page: rewardRailPage),
        Positioned(
          left: 1652,
          top: 70,
          width: 242,
          height: 220,
          child: AnimatedSwitcher(
            duration: BattlePassMotion.transitionDuration(context),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeOut,
            layoutBuilder: (currentChild, previousChildren) {
              return Stack(
                fit: StackFit.expand,
                children: [...previousChildren, ?currentChild],
              );
            },
            child: _FinalRewardCard(
              key: ValueKey(_isMaximumLevel),
              claimed: _isClaimedAt(10),
              rewardId: _availableRewardAt(10)?.id,
            ),
          ),
        ),
        Positioned(
          left: 1743,
          top: 300,
          width: 60,
          height: 60,
          child: _LevelMarker(
            level: '10',
            active: _isMaximumLevel,
            maximum: _isMaximumLevel,
          ),
        ),
      ],
    );
  }
}

enum _RewardBadge { premium, gift }

class _RewardVisual {
  const _RewardVisual({
    required this.level,
    required this.asset,
    required this.badge,
    required this.gradient,
    this.large = false,
    this.selected = false,
    this.dimmed = false,
    this.claimed = false,
    this.rewardId,
    this.selectionRewardId,
  });

  final int level;
  final String asset;
  final _RewardBadge badge;
  final Gradient gradient;
  final bool large;
  final bool selected;
  final bool dimmed;
  final bool claimed;
  final String? rewardId;
  final String? selectionRewardId;
}

class _AnimatedRewardSlot extends StatelessWidget {
  const _AnimatedRewardSlot({required this.visual});

  final _RewardVisual visual;

  @override
  Widget build(BuildContext context) {
    final transitionKey = [
      visual.level,
      visual.asset,
      visual.large,
      visual.dimmed,
      visual.claimed,
      visual.rewardId,
      visual.selectionRewardId,
    ].join('|');

    return AnimatedSwitcher(
      duration: BattlePassMotion.transitionDuration(context),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeOut,
      layoutBuilder: (currentChild, previousChildren) {
        return Stack(
          fit: StackFit.expand,
          children: [...previousChildren, ?currentChild],
        );
      },
      child: Semantics(
        key: ValueKey(transitionKey),
        button: visual.selectionRewardId != null,
        label: 'Награда уровня ${visual.level}',
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: visual.selectionRewardId == null
              ? null
              : () {
                  BattlePassCubit.i(
                    context,
                  ).selectReward(visual.selectionRewardId!);
                },
          child: SizedBox(
            width: 242,
            height: 240,
            child: Padding(
              padding: EdgeInsets.only(top: visual.large ? 6 : 0),
              child: Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                  width: 242,
                  height: visual.large ? 220 : 240,
                  child: visual.large
                      ? _LargeRewardCard(visual: visual)
                      : _SmallRewardCard(visual: visual),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

const _neutralGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  stops: [0, 0.52, 1],
  colors: [Color(0xFF29292C), Color(0xFF2E2E31), Color(0xFF424345)],
);

const _blueGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  stops: [0, 0.52, 1],
  colors: [Color(0xFF222431), Color(0xFF1F3351), Color(0xFF265374)],
);

const _premiumGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  stops: [0, 0.52, 1],
  colors: [Color(0xFF2C232A), Color(0xFF4A2442), Color(0xFF611163)],
);

class _SmallRewardCard extends StatelessWidget {
  const _SmallRewardCard({required this.visual});

  final _RewardVisual visual;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Opacity(
          opacity: visual.dimmed ? 0.3 : 1,
          child: Stack(
            children: [
              Positioned(
                left: 21,
                top: 28,
                width: 200,
                height: 184,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: visual.gradient,
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
              Positioned(
                left: 45,
                top: 44,
                width: 152,
                height: 152,
                child: Image.asset(
                  visual.asset,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                ),
              ),
              Positioned(
                left: 47,
                top: 38,
                width: 55,
                height: 50,
                child: _RewardBadgeView(type: visual.badge),
              ),
              const Positioned(
                left: 124,
                top: 164,
                width: 69,
                height: 36,
                child: _QuantityBadge(),
              ),
            ],
          ),
        ),
        if (visual.selected)
          Positioned(
            left: 21,
            top: 28,
            width: 200,
            height: 184,
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(
                  color: BattlePassDesign.primaryText,
                  width: 4,
                ),
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
        if (visual.claimed)
          const Positioned(
            left: 158,
            top: 34,
            width: 48,
            height: 48,
            child: Icon(
              Icons.done_all_rounded,
              size: 48,
              color: BattlePassDesign.success,
            ),
          ),
      ],
    );
  }
}

class _LargeRewardCard extends StatefulWidget {
  const _LargeRewardCard({required this.visual});

  final _RewardVisual visual;

  @override
  State<_LargeRewardCard> createState() => _LargeRewardCardState();
}

class _LargeRewardCardState extends State<_LargeRewardCard>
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
  void didUpdateWidget(_LargeRewardCard oldWidget) {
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
            child: _RewardBadgeView(type: widget.visual.badge),
          ),
          const Positioned(
            left: 145,
            top: 92,
            width: 69,
            height: 36,
            child: _QuantityBadge(),
          ),
          if (widget.visual.rewardId case final rewardId?)
            Positioned(
              left: 13,
              top: 149,
              width: 198,
              height: 60,
              child: _ClaimRewardButton(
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

class _QuantityBadge extends StatelessWidget {
  const _QuantityBadge();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x9918191F),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Center(child: Text('x16', style: BattlePassDesign.medium26())),
    );
  }
}

class _ClaimRewardButton extends StatelessWidget {
  const _ClaimRewardButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return BattlePassPressable(
      semanticLabel: 'Забрать награду',
      borderRadius: BorderRadius.circular(18),
      onPressed: onPressed,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF56B877), Color(0xFF449660)],
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Text('Забрать', style: BattlePassDesign.medium26()),
        ),
      ),
    );
  }
}

class _RewardBadgeView extends StatelessWidget {
  const _RewardBadgeView({required this.type});

  final _RewardBadge type;

  @override
  Widget build(BuildContext context) {
    final isPremium = type == _RewardBadge.premium;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: isPremium ? BattlePassDesign.premiumGradient : null,
        color: isPremium ? null : const Color(0x9918191F),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: isPremium
            ? const BattlePassCrown(color: BattlePassDesign.darkText, size: 37)
            : Icon(
                Icons.card_giftcard_rounded,
                size: 34,
                color: BattlePassDesign.primaryText.withValues(alpha: 0.6),
              ),
      ),
    );
  }
}

class _FinalRewardCard extends StatelessWidget {
  const _FinalRewardCard({this.claimed = false, this.rewardId, super.key});

  final bool claimed;
  final String? rewardId;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: claimed ? 0.55 : 1,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0, 0.52, 1],
                  colors: [
                    Color(0xFF2C2323),
                    Color(0xFF432723),
                    Color(0xFF7A2C00),
                  ],
                ),
                border: Border.all(
                  color: claimed
                      ? BattlePassDesign.primaryText
                      : const Color(0xFFF48025),
                  width: 4,
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: claimed
                    ? null
                    : const [
                        BoxShadow(color: Color(0x99FF5C00), blurRadius: 24),
                      ],
              ),
            ),
          ),
          Positioned(
            left: 29.333,
            top: 18.333,
            width: 183.333,
            height: 183.333,
            child: Image.asset(
              BattlePassAssets.finalVehicle,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.high,
            ),
          ),
          const Positioned(
            left: 34,
            top: 10,
            width: 55,
            height: 50,
            child: _RewardBadgeView(type: _RewardBadge.premium),
          ),
          if (claimed)
            const Positioned(
              right: 12,
              top: 18,
              child: Icon(
                Icons.done_all_rounded,
                size: 48,
                color: BattlePassDesign.success,
              ),
            ),
          if (rewardId case final rewardId?)
            Positioned(
              left: 22,
              bottom: 10,
              width: 198,
              height: 60,
              child: _ClaimRewardButton(
                onPressed: () {
                  BattlePassCubit.i(context).claimReward(rewardId);
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _PremiumRewardsLabel extends StatelessWidget {
  const _PremiumRewardsLabel();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x4DE29432),
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [
          BoxShadow(color: Color(0x22FF5C00), blurRadius: 14.4),
        ],
      ),
      child: Center(
        child: Text(
          'Получи все сразу!',
          style: BattlePassDesign.medium30(BattlePassDesign.gold),
        ),
      ),
    );
  }
}

class _RewardProgressLine extends StatelessWidget {
  const _RewardProgressLine({required this.filledWidth});

  final double filledWidth;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: filledWidth, end: filledWidth),
      duration: BattlePassMotion.smartDuration(context),
      curve: Curves.easeOut,
      builder: (context, animatedWidth, child) {
        return Stack(
          children: [
            const Positioned.fill(
              child: ColoredBox(color: BattlePassDesign.background),
            ),
            Positioned(
              left: 0,
              width: animatedWidth,
              height: 10,
              child: child!,
            ),
          ],
        );
      },
      child: const ColoredBox(color: BattlePassDesign.progress),
    );
  }
}

class _PagedRailContent extends StatelessWidget {
  const _PagedRailContent({required this.page, required this.child});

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

class _RailControls extends StatelessWidget {
  const _RailControls({required this.page});

  final int page;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (page > 0)
          Positioned(
            left: 0,
            top: 138,
            width: 84,
            height: 84,
            child: BattlePassPressable(
              semanticLabel: 'Предыдущие награды',
              borderRadius: BorderRadius.circular(100),
              onPressed: BattlePassCubit.i(context).previousRewardPage,
              child: const Image(
                image: AssetImage(BattlePassAssets.carouselLeft),
                fit: BoxFit.fill,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),
        if (page < 1)
          Positioned(
            left: 1555,
            top: 138,
            width: 84,
            height: 84,
            child: BattlePassPressable(
              semanticLabel: 'Следующие награды',
              borderRadius: BorderRadius.circular(100),
              onPressed: BattlePassCubit.i(context).nextRewardPage,
              child: const Image(
                image: AssetImage(BattlePassAssets.carouselRight),
                fit: BoxFit.fill,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),
      ],
    );
  }
}

class _LevelMarkerEntry {
  const _LevelMarkerEntry({
    required this.left,
    required this.level,
    this.active = false,
  });

  final double left;
  final int level;
  final bool active;
}

class _LevelMarkers extends StatelessWidget {
  const _LevelMarkers({required this.entries});

  final List<_LevelMarkerEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        for (final entry in entries)
          Positioned(
            left: entry.left,
            top: 300,
            width: 60,
            height: 60,
            child: _LevelMarker(level: '${entry.level}', active: entry.active),
          ),
      ],
    );
  }
}

class _LevelMarker extends StatelessWidget {
  const _LevelMarker({
    required this.level,
    this.active = false,
    this.maximum = false,
  });

  final String level;
  final bool active;
  final bool maximum;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Transform.rotate(
          angle: math.pi / 4,
          child: AnimatedContainer(
            duration: BattlePassMotion.smartDuration(context),
            curve: Curves.easeOut,
            decoration: BoxDecoration(
              color: maximum
                  ? const Color(0xFFBF1DE5)
                  : active
                  ? BattlePassDesign.progress
                  : BattlePassDesign.background,
              borderRadius: BorderRadius.circular(8),
            ),
            width: 42.43,
            height: 42.43,
          ),
        ),
        Text(level, style: BattlePassDesign.medium22()),
      ],
    );
  }
}

final class _RailArrowPainter extends CustomPainter {
  const _RailArrowPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, size.height / 2)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_RailArrowPainter oldDelegate) =>
      oldDelegate.color != color;
}
