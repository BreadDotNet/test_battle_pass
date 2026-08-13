import 'package:flutter/widgets.dart';

abstract final class BattlePassMotion {
  static const stateDissolve = Duration(milliseconds: 500);
  static const smartAnimate = Duration(milliseconds: 800);
  static const primaryActionDelay = Duration(milliseconds: 400);
  static const claimGlowSequence = Duration(milliseconds: 1400);

  static bool isEnabled(BuildContext context) {
    return !MediaQuery.disableAnimationsOf(context) &&
        TickerMode.valuesOf(context).enabled;
  }

  static Duration transitionDuration(BuildContext context) {
    return MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : stateDissolve;
  }

  static Duration smartDuration(BuildContext context) {
    return MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : smartAnimate;
  }
}
