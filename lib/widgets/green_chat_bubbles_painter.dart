import 'package:flutter/material.dart';

class GreenChatBubblesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Dark green gradient
    final gradient = const LinearGradient(
      colors: [Color(0xFF073B2E), Color(0xFF0B5C44), Color(0xFF107E56)],
      stops: [0.0, 0.6, 1.0],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, Paint()..shader = gradient);

  // Light bubbles over dark background (slightly brighter for clarity)
  final bubblePaint1 = Paint()..color = const Color(0x44FFFFFF);
  final bubblePaint2 = Paint()..color = const Color(0x5AFFFFFF);

    void drawBubble(double x, double y, double w, double h, Paint p) {
      final rrect = RRect.fromRectAndRadius(Rect.fromLTWH(x, y, w, h), const Radius.circular(14));
      canvas.drawRRect(rrect, p);
      final tail = Path()
        ..moveTo(x + w * 0.18, y + h)
        ..quadraticBezierTo(x + w * 0.22, y + h + 8, x + w * 0.3, y + h)
        ..close();
      canvas.drawPath(tail, p);
    }

    final bubbles = <(double, double, double, double, Paint)>[
      (size.width * 0.06, size.height * 0.12, 160, 50, bubblePaint1),
      (size.width * 0.28, size.height * 0.20, 200, 56, bubblePaint2),
      (size.width * 0.58, size.height * 0.16, 180, 52, bubblePaint1),
      (size.width * 0.12, size.height * 0.56, 200, 56, bubblePaint1),
      (size.width * 0.66, size.height * 0.62, 180, 52, bubblePaint2),
      (size.width * 0.32, size.height * 0.78, 220, 60, bubblePaint1),
    ];
    for (final b in bubbles) {
      drawBubble(b.$1, b.$2, b.$3, b.$4, b.$5);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
