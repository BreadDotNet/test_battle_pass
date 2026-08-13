import 'dart:ui';

import 'package:flutter/material.dart';

class BattlePassBlurredGlow extends StatelessWidget {
  const BattlePassBlurredGlow({
    required this.color,
    required this.sigma,
    super.key,
  });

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
