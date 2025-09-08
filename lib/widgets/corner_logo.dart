import 'package:flutter/material.dart';

class CornerLogo extends StatelessWidget {
  const CornerLogo({super.key, required this.icon, this.diameter = 36});

  final IconData icon;
  final double diameter;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withValues(alpha: 0.85)),
        boxShadow: const [
          BoxShadow(color: Color(0x33000000), blurRadius: 10, offset: Offset(0, 6)),
        ],
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: diameter * 0.55, color: Colors.white),
    );
  }
}
