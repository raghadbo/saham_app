import 'package:flutter/material.dart';
import '../../data/models/step_data.dart';

class BubbleArrowPainter extends CustomPainter {
  final Color color;
  final TooltipPosition position;
  final Offset targetCenter;
  final double screenWidth;
  final double bubbleHorizontalPadding;
  final double? forceArrowXOffset;
  final double targetRectLeft;

  BubbleArrowPainter({
    required this.color,
    required this.position,
    required this.targetCenter,
    required this.screenWidth,
    required this.bubbleHorizontalPadding,
    this.forceArrowXOffset,
    this.targetRectLeft = 0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final path = Path();
    double arrowX;

    if (forceArrowXOffset != null) {
      arrowX = (targetRectLeft + forceArrowXOffset!) - bubbleHorizontalPadding;
    } else {
      arrowX = targetCenter.dx - bubbleHorizontalPadding;
    }

    if (arrowX < 20) arrowX = 20;
    if (arrowX > size.width - 20) arrowX = size.width - 20;

    const double arrowHeight = 15;
    const double radius = 16.0;

    if (position == TooltipPosition.top) {
      path.addRRect(RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          const Radius.circular(radius)));
      path.moveTo(arrowX - 10, size.height);
      path.lineTo(arrowX, size.height + arrowHeight);
      path.lineTo(arrowX + 10, size.height);
    } else {
      path.addRRect(RRect.fromRectAndRadius(
          Rect.fromLTWH(0, arrowHeight, size.width, size.height),
          const Radius.circular(radius)));
      path.moveTo(arrowX - 10, arrowHeight);
      path.lineTo(arrowX, 0);
      path.lineTo(arrowX + 10, arrowHeight);
    }
    path.close();
    canvas.drawShadow(path, Colors.black.withOpacity(0.1), 4.0, true);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
