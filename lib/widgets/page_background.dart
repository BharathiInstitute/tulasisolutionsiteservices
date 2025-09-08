import 'package:flutter/material.dart';
import 'green_chat_bubbles_painter.dart';

class PageBackground extends StatelessWidget {
  final Widget child;
  const PageBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
  Positioned.fill(child: CustomPaint(painter: GreenChatBubblesPainter())),
  // Dark theme already; keep a subtle dark overlay to unify contrast for light text sections
  Positioned.fill(child: Container(color: Colors.black.withValues(alpha: 0.08))),
        child,
      ],
    );
  }
}
