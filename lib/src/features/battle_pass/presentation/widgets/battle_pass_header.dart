import 'dart:math' as math;

import 'package:battle_pass/src/features/battle_pass/presentation/design/battle_pass_design.dart';
import 'package:flutter/material.dart';

class BattlePassHeader extends StatelessWidget {
  const BattlePassHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 606,
      height: 130,
      child: Row(
        children: [
          SizedBox(
            width: 130,
            height: 130,
            child: Stack(
              children: [
                const Positioned(
                  left: 15,
                  top: 0,
                  width: 100,
                  height: 100,
                  child: CustomPaint(painter: _LevelProgressPainter()),
                ),
                Positioned(
                  left: 24,
                  top: 27,
                  width: 83,
                  height: 55,
                  child: Center(
                    child: Text('22', style: BattlePassDesign.semibold42()),
                  ),
                ),
                Positioned(
                  left: 7,
                  top: 103,
                  width: 116,
                  height: 27,
                  child: Text(
                    '500 / 1600',
                    style: BattlePassDesign.medium22(
                      BattlePassDesign.primaryText.withValues(alpha: 0.6),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 37),
          SizedBox(
            width: 439,
            height: 130,
            child: Padding(
              padding: const EdgeInsets.only(top: 19.5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 32,
                    child: Row(
                      children: [
                        Icon(
                          Icons.schedule_rounded,
                          size: 32,
                          color: BattlePassDesign.primaryText.withValues(
                            alpha: 0.4,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Text(
                          '15д 12ч 42м',
                          style: BattlePassDesign.medium26(
                            BattlePassDesign.primaryText.withValues(alpha: 0.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 45,
                    width: 439,
                    child: ShaderMask(
                      blendMode: BlendMode.srcIn,
                      shaderCallback: (bounds) => const LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [Color(0xFFD63A26), Color(0xFFEF6429)],
                      ).createShader(bounds),
                      child: Text(
                        'Дай пять!',
                        style: BattlePassDesign.semibold48(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

final class _LevelProgressPainter extends CustomPainter {
  const _LevelProgressPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 8.0;
    final rect = Offset.zero & size;
    final ringRect = rect.deflate(strokeWidth / 2);
    final backgroundPaint = Paint()
      ..color = BattlePassDesign.primaryText.withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    final progressPaint = Paint()
      ..color = BattlePassDesign.primaryText.withValues(alpha: 0.78)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    canvas.drawArc(ringRect, 0, math.pi * 2, false, backgroundPaint);
    canvas.drawArc(
      ringRect,
      -math.pi / 2,
      math.pi * 2 * 0.72,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_LevelProgressPainter oldDelegate) => false;
}
