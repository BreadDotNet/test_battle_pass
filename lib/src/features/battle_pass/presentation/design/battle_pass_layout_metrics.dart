import 'dart:math' as math;

import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_layout_profile.dart';
import 'package:flutter/widgets.dart';

final class BattlePassLayoutMetrics {
  const BattlePassLayoutMetrics({
    required this.profile,
    required this.viewportScale,
    required this.logicalWidth,
    required this.navigationWidth,
    required this.topLeftInset,
    required this.topRightInset,
    required this.leftRegionWidth,
    required this.heroPanelGap,
    required this.premiumRegionWidth,
    required this.rewardsLeftInset,
    required this.rewardsRightInset,
  });

  factory BattlePassLayoutMetrics.fromViewport({
    required Size viewportSize,
    required EdgeInsets viewPadding,
  }) {
    final viewportScale = viewportSize.height / BattlePassDesign.canvasHeight;
    final logicalWidth = viewportSize.width / viewportScale;
    final logicalSafeLeft = viewPadding.left / viewportScale;
    final logicalSafeRight = viewPadding.right / viewportScale;

    if (logicalWidth >= BattlePassDesign.canvasWidth) {
      return BattlePassLayoutMetrics(
        profile: BattlePassLayoutProfile.wide,
        viewportScale: viewportScale,
        logicalWidth: logicalWidth,
        navigationWidth: math.max(295, logicalSafeLeft + 160).toDouble(),
        topLeftInset: 51,
        topRightInset: logicalSafeRight,
        leftRegionWidth: 576,
        heroPanelGap: 35,
        premiumRegionWidth: 605,
        rewardsLeftInset: 51,
        rewardsRightInset: math.max(80, logicalSafeRight).toDouble(),
      );
    }

    if (logicalWidth >= 1800) {
      final factor = ((logicalWidth - 1800) / 520).clamp(0.0, 1.0);
      final compactNavigationWidth = math
          .max(160, logicalSafeLeft + 160)
          .toDouble();

      return BattlePassLayoutMetrics(
        profile: BattlePassLayoutProfile.regular,
        viewportScale: viewportScale,
        logicalWidth: logicalWidth,
        navigationWidth: _lerp(compactNavigationWidth, 295, factor),
        topLeftInset: _lerp(32, 51, factor),
        topRightInset: math
            .max(_lerp(20, 0, factor), logicalSafeRight)
            .toDouble(),
        leftRegionWidth: _lerp(420, 576, factor),
        heroPanelGap: _lerp(20, 35, factor),
        premiumRegionWidth: _lerp(500, 605, factor),
        rewardsLeftInset: _lerp(32, 51, factor),
        rewardsRightInset: math
            .max(_lerp(32, 80, factor), logicalSafeRight)
            .toDouble(),
      );
    }

    final navigationWidth = math.max(160, logicalSafeLeft + 160).toDouble();
    const topLeftInset = 24.0;
    final topRightInset = math.max(24, logicalSafeRight).toDouble();
    const heroPanelGap = 12.0;
    final availableWidth = math
        .max(
          800,
          logicalWidth -
              navigationWidth -
              topLeftInset -
              topRightInset -
              heroPanelGap,
        )
        .toDouble();

    return BattlePassLayoutMetrics(
      profile: BattlePassLayoutProfile.compact,
      viewportScale: viewportScale,
      logicalWidth: logicalWidth,
      navigationWidth: navigationWidth,
      topLeftInset: topLeftInset,
      topRightInset: topRightInset,
      leftRegionWidth: (availableWidth * 0.29).clamp(260, 400).toDouble(),
      heroPanelGap: heroPanelGap,
      premiumRegionWidth: (availableWidth * 0.35).clamp(320, 480).toDouble(),
      rewardsLeftInset: 24,
      rewardsRightInset: topRightInset,
    );
  }

  final BattlePassLayoutProfile profile;
  final double viewportScale;
  final double logicalWidth;
  final double navigationWidth;
  final double topLeftInset;
  final double topRightInset;
  final double leftRegionWidth;
  final double heroPanelGap;
  final double premiumRegionWidth;
  final double rewardsLeftInset;
  final double rewardsRightInset;

  bool get preservesReferenceGeometry =>
      profile == BattlePassLayoutProfile.wide;

  static double _lerp(double start, double end, double factor) {
    return start + ((end - start) * factor);
  }
}
