import 'package:flutter/material.dart';

final class BattlePassRailArrowPainter extends CustomPainter {
  const BattlePassRailArrowPainter(this.color);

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
  bool shouldRepaint(BattlePassRailArrowPainter oldDelegate) =>
      oldDelegate.color != color;
}
