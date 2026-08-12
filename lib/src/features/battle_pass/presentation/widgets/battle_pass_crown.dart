import 'package:flutter/material.dart';

class BattlePassCrown extends StatelessWidget {
  const BattlePassCrown({required this.color, this.size = 30, super.key});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size.square(size), painter: _CrownPainter(color));
  }
}

final class _CrownPainter extends CustomPainter {
  const _CrownPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path()
      ..moveTo(size.width * 0.12, size.height * 0.72)
      ..lineTo(size.width * 0.03, size.height * 0.25)
      ..lineTo(size.width * 0.34, size.height * 0.48)
      ..lineTo(size.width * 0.50, size.height * 0.13)
      ..lineTo(size.width * 0.68, size.height * 0.48)
      ..lineTo(size.width * 0.97, size.height * 0.25)
      ..lineTo(size.width * 0.88, size.height * 0.72)
      ..close();

    canvas.drawPath(path, paint);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.12,
          size.height * 0.76,
          size.width * 0.76,
          size.height * 0.12,
        ),
        Radius.circular(size.width * 0.03),
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(_CrownPainter oldDelegate) => oldDelegate.color != color;
}
