import 'package:flutter/material.dart';
import 'green_chat_bubbles_painter.dart';

class BubbledBox extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final List<BoxShadow>? boxShadow;
  final Color? borderColor;
  final double borderWidth;
  final double overlayOpacity;
  // When true, provides a default light foreground (text/icons/dividers)
  // suitable for the dark card background. Explicit colors in children
  // still take precedence.
  final bool applyLightForeground;

  const BubbledBox({
    super.key,
    required this.child,
    this.borderRadius = 16,
    this.padding = const EdgeInsets.all(16),
    this.boxShadow,
    this.borderColor,
    this.borderWidth = 1,
    this.overlayOpacity = 0.5,
    this.applyLightForeground = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: boxShadow,
        border: borderColor != null
            ? Border.all(color: borderColor!, width: borderWidth)
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Stack(
          children: [
            // Background painter (dark green theme)
            Positioned.fill(child: CustomPaint(painter: GreenChatBubblesPainter())),
            // Soft dark overlay to keep content readable on dark
            Positioned.fill(
              child: Container(color: Colors.black.withValues(alpha: overlayOpacity * 0.35)),
            ),
            // Content with optional light foreground defaults on dark
            Padding(
              padding: padding,
              child: applyLightForeground
                  ? Theme(
                      data: Theme.of(context).copyWith(
                        iconTheme: const IconThemeData(color: Colors.white70),
                        dividerColor: Colors.white10,
                        listTileTheme: const ListTileThemeData(
                          iconColor: Colors.white70,
                          textColor: Colors.white,
                        ),
                      ),
                      child: DefaultTextStyle.merge(
                        style: const TextStyle(color: Colors.white),
                        child: child,
                      ),
                    )
                  : child,
            ),
          ],
        ),
      ),
    );
  }
}

// No local painter here; using the shared GreenChatBubblesPainter for consistency.
