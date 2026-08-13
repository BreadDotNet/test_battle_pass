import 'dart:math' as math;

import 'package:battle_pass/src/features/battle_pass/domain/battle_pass.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_assets.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_motion.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/model/battle_pass_view_state.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_final_reward_card.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_level_marker.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_premium_rewards_label.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_rail_control.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_reward_rail_item.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_reward_gradients.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/battle_pass_reward_progress_line.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_reward_badge.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_reward_rail_entry.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/widgets/rewards/model/battle_pass_reward_visual.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class BattlePassRewards extends StatefulWidget {
  const BattlePassRewards({
    required this.season,
    required this.selectedRewardId,
    super.key,
  });

  final BattlePassSeason season;
  final String? selectedRewardId;

  @override
  State<BattlePassRewards> createState() => _BattlePassRewardsState();
}

class _BattlePassRewardsState extends State<BattlePassRewards> {
  static const _viewportWidth = 1894.0;
  static const _viewportHeight = 360.0;
  static const _finalCardTop = 70.0;
  static const _finalCardWidth = 242.0;
  static const _finalCardHeight = 220.0;
  static const _markerTop = 300.0;
  static const _controlTop = 138.0;
  static const _leftControlLeft = 0.0;
  static const _controlSize = 84.0;

  late final ScrollController _scrollController;
  bool _realignScheduled = false;
  bool _scrollDimensionsReady = false;

  bool get _hasScrollDimensions =>
      _scrollController.hasClients &&
      _scrollController.position.hasContentDimensions;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scheduleRealign(jump: true);
  }

  @override
  void didUpdateWidget(BattlePassRewards oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.season != widget.season ||
        oldWidget.selectedRewardId != widget.selectedRewardId) {
      _scheduleRealign(
        jump:
            oldWidget.season.viewState != widget.season.viewState ||
            oldWidget.season.progress.currentLevel !=
                widget.season.progress.currentLevel,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scheduleRealign({required bool jump}) {
    if (_realignScheduled) {
      return;
    }
    _realignScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _realignScheduled = false;
      if (!mounted) {
        return;
      }
      if (!_hasScrollDimensions) {
        _scheduleRealign(jump: jump);
        return;
      }

      if (!_scrollDimensionsReady) {
        _scrollDimensionsReady = true;
        setState(() {});
      }

      final model = _buildRailModel(widget.season, widget.selectedRewardId);
      if (model.entries.isEmpty) {
        return;
      }

      final targetOffset = _targetOffsetForModel(model);
      final disableAnimations = MediaQuery.disableAnimationsOf(context);
      _moveToOffset(targetOffset, animate: !jump && !disableAnimations);
    });
  }

  bool _handleScrollEnd(ScrollEndNotification notification) {
    if (notification.metrics.axis != Axis.horizontal) {
      return false;
    }

    _snapToNearest();
    return false;
  }

  void _moveToOffset(double offset, {required bool animate}) {
    if (!_hasScrollDimensions) {
      return;
    }

    final metrics = _scrollController.position;
    final clampedOffset = offset.clamp(
      metrics.minScrollExtent,
      metrics.maxScrollExtent,
    );
    if ((metrics.pixels - clampedOffset).abs() < 0.5) {
      return;
    }

    if (animate) {
      _scrollController.animateTo(
        clampedOffset,
        duration: BattlePassMotion.smartDuration(context),
        curve: Curves.easeOut,
      );
    } else {
      _scrollController.jumpTo(clampedOffset);
    }
  }

  void _snapToNearest() {
    if (!_hasScrollDimensions) {
      return;
    }

    final model = _buildRailModel(widget.season, widget.selectedRewardId);
    if (model.snapOffsets.isEmpty) {
      return;
    }

    final currentOffset = _scrollController.offset;
    final targetOffset = _nearestOffset(
      currentOffset,
      model.snapOffsets,
      _scrollController.position.maxScrollExtent,
    );
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    _moveToOffset(targetOffset, animate: !disableAnimations);
  }

  void _scrollByStep(int direction) {
    if (!_hasScrollDimensions) {
      return;
    }

    final model = _buildRailModel(widget.season, widget.selectedRewardId);
    if (model.snapOffsets.isEmpty) {
      return;
    }

    final currentOffset = _scrollController.offset;
    final nearestIndex = _nearestIndex(
      currentOffset,
      model.snapOffsets,
      _scrollController.position.maxScrollExtent,
    );
    final targetIndex = (nearestIndex + direction)
        .clamp(0, math.max(model.snapOffsets.length - 1, 0))
        .toInt();
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    _moveToOffset(model.snapOffsets[targetIndex], animate: !disableAnimations);
  }

  double _targetOffsetForModel(_BattlePassRewardRailModel model) {
    if (!_hasScrollDimensions || model.snapOffsets.isEmpty) {
      return 0;
    }

    final targetIndex = _targetIndexForModel(model);
    return model.snapOffsets[targetIndex].clamp(
      0,
      _scrollController.position.maxScrollExtent,
    );
  }

  int _targetIndexForModel(_BattlePassRewardRailModel model) {
    if (!widget.season.premium.isPurchased) {
      return 0;
    }

    final selectedRewardId = widget.selectedRewardId;
    if (selectedRewardId != null) {
      final selectedIndex = model.entries.indexWhere(
        (entry) => entry.visual.selectionRewardId == selectedRewardId,
      );
      if (selectedIndex != -1) {
        return math.max(selectedIndex - 2, 0);
      }
    }

    final firstAvailableIndex = model.entries.indexWhere(
      (entry) => entry.visual.rewardId != null,
    );
    if (firstAvailableIndex != -1) {
      return math.max(firstAvailableIndex - 2, 0);
    }

    if (widget.season.progress.hasReachedMaxLevel) {
      return math.max(model.entries.length - 1, 0);
    }

    final currentLevelIndex = model.entries.indexWhere(
      (entry) => entry.level == widget.season.progress.currentLevel,
    );
    if (currentLevelIndex != -1) {
      return math.max(currentLevelIndex - 2, 0);
    }

    return 0;
  }

  int _nearestIndex(
    double offset,
    List<double> offsets,
    double maxScrollExtent,
  ) {
    var nearestIndex = 0;
    var nearestDistance = double.infinity;
    for (var index = 0; index < offsets.length; index++) {
      final candidate = offsets[index].clamp(0, maxScrollExtent);
      final distance = (offset - candidate).abs();
      if (distance < nearestDistance) {
        nearestDistance = distance;
        nearestIndex = index;
      }
    }
    return nearestIndex;
  }

  double _nearestOffset(
    double offset,
    List<double> offsets,
    double maxScrollExtent,
  ) {
    return offsets[_nearestIndex(offset, offsets, maxScrollExtent)].clamp(
      0,
      maxScrollExtent,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= _viewportWidth) {
          return _buildRail(context, constraints.maxWidth);
        }

        return FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.bottomLeft,
          child: SizedBox(
            width: _viewportWidth,
            height: _viewportHeight,
            child: _buildRail(context, _viewportWidth),
          ),
        );
      },
    );
  }

  Widget _buildRail(BuildContext context, double viewportWidth) {
    final model = _buildRailModel(widget.season, widget.selectedRewardId);
    final scrollViewportWidth = math
        .max(1, viewportWidth - _finalCardWidth)
        .toDouble();
    final finalCardLeft = scrollViewportWidth;
    final finalMarkerLeft = finalCardLeft + 91;
    final rightControlLeft = math.max(0, scrollViewportWidth - 97).toDouble();
    return ClipRect(
      child: SizedBox(
        width: viewportWidth,
        height: _viewportHeight,
        child: Stack(
          children: [
            SizedBox(
              width: scrollViewportWidth,
              height: _viewportHeight,
              child: ClipRect(
                child: Stack(
                  children: [
                    NotificationListener<ScrollEndNotification>(
                      onNotification: _handleScrollEnd,
                      child: ScrollConfiguration(
                        behavior: ScrollConfiguration.of(
                          context,
                        ).copyWith(scrollbars: false, overscroll: false),
                        child: CustomScrollView(
                          controller: _scrollController,
                          scrollDirection: Axis.horizontal,
                          physics: const ClampingScrollPhysics(),
                          scrollCacheExtent: const ScrollCacheExtent.pixels(
                            468,
                          ),
                          slivers: [
                            SliverPadding(
                              padding: EdgeInsets.only(
                                left: model.leadingPadding,
                                right: model.trailingPadding,
                              ),
                              sliver: SliverList.builder(
                                itemCount: model.entries.length,
                                itemBuilder: (context, index) {
                                  return BattlePassRewardRailItem(
                                    entry: model.entries[index],
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: IgnorePointer(
                        child: AnimatedBuilder(
                          animation: _scrollController,
                          builder: (context, child) {
                            final offset = _scrollController.hasClients
                                ? _scrollController.offset
                                : 0.0;
                            return Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Positioned(
                                  left: -offset,
                                  top: 0,
                                  width: model.progressContentWidth,
                                  height: _viewportHeight,
                                  child: child!,
                                ),
                              ],
                            );
                          },
                          child: Stack(
                            children: [
                              Positioned(
                                left: model.progressLeft,
                                top: 325,
                                width: model.progressLineWidth,
                                height: 10,
                                child: BattlePassRewardProgressLine(
                                  filledWidth: model.progressFilledWidth,
                                ),
                              ),
                              for (final marker in model.markers)
                                Positioned(
                                  left: marker.left,
                                  top: 300,
                                  width: 60,
                                  height: 60,
                                  child: BattlePassLevelMarker(
                                    level: '${marker.level}',
                                    active: marker.active,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (!widget.season.premium.isPurchased)
                      const Positioned(
                        left: 6,
                        top: 300,
                        width: 596,
                        height: 60,
                        child: BattlePassPremiumRewardsLabel(),
                      ),
                  ],
                ),
              ),
            ),
            AnimatedBuilder(
              animation: _scrollController,
              builder: (context, child) {
                final canScrollBack =
                    _hasScrollDimensions && _scrollController.offset > 0.5;
                final canScrollForward =
                    _hasScrollDimensions &&
                    _scrollController.offset <
                        _scrollController.position.maxScrollExtent - 0.5;

                return Stack(
                  children: [
                    Positioned(
                      left: _leftControlLeft,
                      top: _controlTop,
                      width: _controlSize,
                      height: _controlSize,
                      child: BattlePassRailControl(
                        asset: BattlePassAssets.carouselLeft,
                        semanticLabel: 'Предыдущие награды',
                        enabled: canScrollBack,
                        onPressed: () => _scrollByStep(-1),
                      ),
                    ),
                    Positioned(
                      left: rightControlLeft,
                      top: _controlTop,
                      width: _controlSize,
                      height: _controlSize,
                      child: BattlePassRailControl(
                        asset: BattlePassAssets.carouselRight,
                        semanticLabel: 'Следующие награды',
                        enabled: canScrollForward,
                        onPressed: () => _scrollByStep(1),
                      ),
                    ),
                  ],
                );
              },
            ),
            Positioned(
              left: finalCardLeft,
              top: _finalCardTop,
              width: _finalCardWidth,
              height: _finalCardHeight,
              child: BattlePassFinalRewardCard(visual: model.finalRewardVisual),
            ),
            Positioned(
              left: finalMarkerLeft,
              top: _markerTop,
              width: 60,
              height: 60,
              child: BattlePassLevelMarker(
                level: '${widget.season.progress.maxLevel}',
                active: widget.season.progress.hasReachedMaxLevel,
                maximum: widget.season.progress.hasReachedMaxLevel,
              ),
            ),
          ],
        ),
      ),
    );
  }

  _BattlePassRewardRailModel _buildRailModel(
    BattlePassSeason season,
    String? selectedRewardId,
  ) {
    const step = 234.0;
    final isPremiumPurchased = season.premium.isPurchased;
    final levels = season.levels
        .where((level) => level.levelNumber < season.progress.maxLevel)
        .toList();

    final entries = <BattlePassRewardRailEntry>[];
    final markers = <_BattlePassRewardMarker>[];
    final snapOffsets = <double>[];
    final leadingPadding = isPremiumPurchased ? 86.0 : 0.0;
    final trailingPadding = isPremiumPurchased ? 156.0 : 140.0;
    var contentOffset = 0.0;

    if (isPremiumPurchased) {
      for (var index = 0; index < levels.length; index++) {
        final level = levels[index];
        final rewardChoice = _chooseEntryReward(
          level,
          season,
          selectedRewardId,
        );
        snapOffsets.add(contentOffset);
        entries.add(
          BattlePassRewardRailEntry(
            level: level.levelNumber,
            width: step,
            visual: _createRewardVisual(
              reward: rewardChoice.reward,
              level: level.levelNumber,
              requiresPremium: rewardChoice.requiresPremium,
              selectedRewardId: selectedRewardId,
              forceLarge: rewardChoice.reward.isClaimable,
            ),
            showsConnector: index < levels.length - 1,
            showsLevelMarker: false,
          ),
        );
        markers.add(
          _BattlePassRewardMarker(
            left: leadingPadding + contentOffset + 20,
            level: level.levelNumber,
            active:
                season.progress.hasReachedMaxLevel ||
                level.levelNumber <= season.progress.currentLevel,
          ),
        );
        contentOffset += step;
      }
    } else {
      var rewardIndex = 0;
      for (final level in levels) {
        for (final rewardChoice in _rewardChoices(level)) {
          final entryWidth = rewardIndex < 2 ? 202.0 : step;
          snapOffsets.add(contentOffset);
          entries.add(
            BattlePassRewardRailEntry(
              level: level.levelNumber,
              width: entryWidth,
              visual: _createRewardVisual(
                reward: rewardChoice.reward,
                level: level.levelNumber,
                requiresPremium: rewardChoice.requiresPremium,
                selectedRewardId: selectedRewardId,
                forceLarge: false,
              ),
              connectorLeft: entryWidth - 2,
              showsConnector: rewardIndex > 1,
              showsLevelMarker: false,
            ),
          );
          contentOffset += entryWidth;
          rewardIndex++;
        }
        markers.add(
          _BattlePassRewardMarker(
            left: 728 + ((level.levelNumber - 1) * 232),
            level: level.levelNumber,
            active: level.levelNumber < season.progress.currentLevel,
          ),
        );
      }
    }

    final finalRewardChoice = _chooseFinalReward(season, selectedRewardId);
    final finalRewardVisual = _createRewardVisual(
      reward: finalRewardChoice.reward,
      level: season.progress.maxLevel,
      requiresPremium: finalRewardChoice.requiresPremium,
      selectedRewardId: selectedRewardId,
      forceLarge: true,
    );

    final progressLeft = isPremiumPurchased ? 240.0 : 761.0;
    const progressLineWidth = 2072.0;
    final completedSteps = (season.progress.currentLevel - 4).clamp(0, 6);
    final progressFilledWidth = !isPremiumPurchased
        ? 353.0
        : season.progress.hasReachedMaxLevel
        ? progressLineWidth
        : 821 + ((progressLineWidth - 821) * (completedSteps / 6));
    final progressContentWidth = math.max(
      leadingPadding + contentOffset + trailingPadding,
      progressLeft + progressLineWidth + 60,
    );

    return _BattlePassRewardRailModel(
      entries: entries,
      markers: markers,
      finalRewardVisual: finalRewardVisual,
      leadingPadding: leadingPadding,
      trailingPadding: trailingPadding,
      progressLeft: progressLeft,
      progressLineWidth: progressLineWidth,
      progressFilledWidth: progressFilledWidth,
      progressContentWidth: progressContentWidth,
      snapOffsets: snapOffsets,
    );
  }

  _BattlePassRewardChoice _chooseEntryReward(
    BattlePassLevel level,
    BattlePassSeason season,
    String? selectedRewardId,
  ) {
    final rewards = _rewardChoices(level);

    _BattlePassRewardChoice? findWhere(
      bool Function(_BattlePassRewardChoice) test,
    ) {
      for (final choice in rewards) {
        if (test(choice)) {
          return choice;
        }
      }
      return null;
    }

    return findWhere((choice) => choice.reward.id == selectedRewardId) ??
        findWhere(
          (choice) => choice.requiresPremium && choice.reward.isClaimable,
        ) ??
        findWhere((choice) => choice.reward.isClaimable) ??
        (!season.premium.isPurchased
            ? findWhere((choice) => choice.requiresPremium)
            : null) ??
        findWhere((choice) => choice.reward.status == RewardStatus.claimed) ??
        (season.premium.isPurchased
            ? findWhere((choice) => choice.requiresPremium)
            : null) ??
        rewards.first;
  }

  List<_BattlePassRewardChoice> _rewardChoices(BattlePassLevel level) {
    return [
      for (final track in level.rewardTracks)
        for (final reward in track.rewards)
          _BattlePassRewardChoice(
            reward: reward,
            requiresPremium: track.requiresPremium,
          ),
    ];
  }

  _BattlePassRewardChoice _chooseFinalReward(
    BattlePassSeason season,
    String? selectedRewardId,
  ) {
    final finalLevel = season.levelByNumber(season.progress.maxLevel);
    if (finalLevel == null) {
      throw StateError('Final level ${season.progress.maxLevel} is missing');
    }

    final rewards = <_BattlePassRewardChoice>[
      for (final track in finalLevel.rewardTracks)
        for (final reward in track.rewards)
          _BattlePassRewardChoice(
            reward: reward,
            requiresPremium: track.requiresPremium,
          ),
    ];

    _BattlePassRewardChoice? findWhere(
      bool Function(_BattlePassRewardChoice) test,
    ) {
      for (final choice in rewards) {
        if (test(choice)) {
          return choice;
        }
      }
      return null;
    }

    return findWhere((choice) => choice.reward.id == selectedRewardId) ??
        findWhere(
          (choice) => choice.requiresPremium && choice.reward.isClaimable,
        ) ??
        findWhere((choice) => choice.reward.isClaimable) ??
        findWhere((choice) => choice.requiresPremium) ??
        rewards.first;
  }

  BattlePassRewardVisual _createRewardVisual({
    required BattlePassReward reward,
    required int level,
    required bool requiresPremium,
    required String? selectedRewardId,
    required bool forceLarge,
  }) {
    return BattlePassRewardVisual(
      level: level,
      asset: _assetForReward(
        reward: reward,
        level: level,
        requiresPremium: requiresPremium,
      ),
      amount: reward.amount,
      badge: requiresPremium
          ? BattlePassRewardBadge.premium
          : BattlePassRewardBadge.gift,
      gradient: _gradientForReward(reward, requiresPremium),
      large: forceLarge,
      selected: reward.id == selectedRewardId,
      dimmed:
          reward.status == RewardStatus.locked ||
          level > widget.season.progress.currentLevel + 3,
      claimed: reward.status == RewardStatus.claimed,
      rewardId: reward.isClaimable ? reward.id : null,
      selectionRewardId: reward.status == RewardStatus.locked
          ? null
          : reward.id,
    );
  }

  Gradient _gradientForReward(BattlePassReward reward, bool requiresPremium) {
    if (reward.kind == RewardKind.currency) {
      return battlePassBlueRewardGradient;
    }
    return requiresPremium
        ? battlePassPremiumRewardGradient
        : battlePassNeutralRewardGradient;
  }

  String _assetForReward({
    required BattlePassReward reward,
    required int level,
    required bool requiresPremium,
  }) {
    if (reward.isClaimable && level == 4) {
      return widget.season.viewState == BattlePassViewState.maximumLevel
          ? BattlePassAssets.rewardWhiteMask
          : BattlePassAssets.rewardHero;
    }

    const iconAssetMap = <String, String>{
      'reward_acc_11192': BattlePassAssets.rewardBlueMask,
      'reward_acc_11193': BattlePassAssets.rewardBag,
      'reward_acc_11199': BattlePassAssets.rewardWhiteMask,
      'reward_acc_11200': BattlePassAssets.rewardRedMask,
      'reward_acc_11211': BattlePassAssets.rewardGrinch,
      'reward_acc_11258': BattlePassAssets.rewardGasMask,
      'reward_acc_11353': 'design/assets/reward_acc_11353.png',
      'reward_acc_14129': BattlePassAssets.rewardBelt,
      'reward_fuel': BattlePassAssets.rewardFuel,
      'reward_lollipop': BattlePassAssets.rewardLollipop,
      'reward_parcel_small': BattlePassAssets.rewardHero,
      'reward_pass': BattlePassAssets.rewardPass,
      'reward_premium': BattlePassAssets.rewardHero,
      'final_vehicle': BattlePassAssets.finalVehicle,
    };

    final directMatch = iconAssetMap[reward.iconAssetKey];
    if (directMatch != null) {
      return directMatch;
    }

    if (reward.kind == RewardKind.currency) {
      return BattlePassAssets.rewardFuel;
    }

    final premiumFallbacks = [
      BattlePassAssets.rewardRedMask,
      BattlePassAssets.rewardGasMask,
      BattlePassAssets.rewardGrinch,
      BattlePassAssets.rewardHero,
      BattlePassAssets.rewardBlueMask,
      BattlePassAssets.rewardBag,
    ];
    final regularFallbacks = [
      BattlePassAssets.rewardPass,
      BattlePassAssets.rewardBelt,
      BattlePassAssets.rewardWhiteMask,
      BattlePassAssets.rewardLollipop,
      BattlePassAssets.rewardFuel,
      BattlePassAssets.rewardBlueMask,
    ];
    final fallbacks = requiresPremium ? premiumFallbacks : regularFallbacks;
    final fallbackIndex =
        (level + reward.amount + reward.kind.index) % fallbacks.length;
    return fallbacks[fallbackIndex];
  }
}

class _BattlePassRewardChoice {
  const _BattlePassRewardChoice({
    required this.reward,
    required this.requiresPremium,
  });

  final BattlePassReward reward;
  final bool requiresPremium;
}

class _BattlePassRewardMarker {
  const _BattlePassRewardMarker({
    required this.left,
    required this.level,
    required this.active,
  });

  final double left;
  final int level;
  final bool active;
}

class _BattlePassRewardRailModel {
  const _BattlePassRewardRailModel({
    required this.entries,
    required this.markers,
    required this.finalRewardVisual,
    required this.leadingPadding,
    required this.trailingPadding,
    required this.progressLeft,
    required this.progressLineWidth,
    required this.progressFilledWidth,
    required this.progressContentWidth,
    required this.snapOffsets,
  });

  final List<BattlePassRewardRailEntry> entries;
  final List<_BattlePassRewardMarker> markers;
  final BattlePassRewardVisual finalRewardVisual;
  final double leadingPadding;
  final double trailingPadding;
  final double progressLeft;
  final double progressLineWidth;
  final double progressFilledWidth;
  final double progressContentWidth;
  final List<double> snapOffsets;
}
