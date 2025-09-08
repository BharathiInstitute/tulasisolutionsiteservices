import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/green_chat_bubbles_painter.dart';

class CustomerJourneyHeroSection extends StatelessWidget {
  const CustomerJourneyHeroSection({super.key});

  static const _headlineDark = Colors.white;
  static const _bodyDark = Colors.white70;
  static const _cta = Color(0xFF0B63FF);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w >= 900;

    final left = _LeftText(isDesktop: isDesktop);
    final right = const _JourneyDiagram();

    final content = isDesktop
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: left),
              const SizedBox(width: 28),
              Expanded(child: right),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              right,
              const SizedBox(height: 20),
              left,
            ],
          );

  return Stack(
      children: [
    Positioned.fill(child: CustomPaint(painter: GreenChatBubblesPainter())),
  Container(color: Colors.black.withValues(alpha: 0.10)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: isDesktop ? 24 : 16, vertical: isDesktop ? 54 : 30),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: content,
            ),
          ),
        ),
      ],
    );
  }
}

class _LeftText extends StatelessWidget {
  const _LeftText({required this.isDesktop});
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFE2E8F0),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF94A3B8)),
              ),
              alignment: Alignment.center,
              child: const Text('🛤', style: TextStyle(fontSize: 20)),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                'Map the Full Buyer Journey',
                style: GoogleFonts.josefinSans(
                  color: CustomerJourneyHeroSection._headlineDark,
                  fontSize: isDesktop ? 40 : 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          'Every customer touchpoint in one flow — awareness to repeat purchase.',
          style: GoogleFonts.poppins(
            color: CustomerJourneyHeroSection._bodyDark,
            fontSize: isDesktop ? 16 : 14,
            height: 1.6,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
        const _Feature(text: 'Journey maps (awareness → repeat)'),
        const _Feature(text: 'Trigger-action matrices'),
        const _Feature(text: 'Unified dashboard of touchpoints & KPIs'),
        const SizedBox(height: 16),
        const _PrimaryCta(label: 'Set Up Journey Map'),
        const SizedBox(height: 16),
        Row(
          children: const [
            Icon(Icons.route_rounded, size: 32, color: Colors.white70),
            SizedBox(width: 12),
            Icon(Icons.insights_rounded, size: 32, color: Colors.white70),
          ],
        ),
      ],
    );
  }
}

class _Feature extends StatelessWidget {
  const _Feature({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFFE2E8F0),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF94A3B8)),
            ),
            alignment: Alignment.center,
            child: const Icon(Icons.check_rounded, size: 18, color: Colors.white),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(fontSize: 14, height: 1.45, color: CustomerJourneyHeroSection._bodyDark),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrimaryCta extends StatefulWidget {
  const _PrimaryCta({required this.label});
  final String label;
  @override
  State<_PrimaryCta> createState() => _PrimaryCtaState();
}

class _PrimaryCtaState extends State<_PrimaryCta> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    final bg = _hover ? const Color(0xFF0A56DB) : CustomerJourneyHeroSection._cta;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: () {},
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 12, offset: Offset(0, 6))],
          ),
          child: Text(
            widget.label,
            style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14),
          ),
        ),
      ),
    );
  }
}

class _JourneyDiagram extends StatelessWidget {
  const _JourneyDiagram();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 420,
      child: Stack(
        clipBehavior: Clip.none,
        children: const [
          Positioned(left: 0, top: 20, child: _StageNode(label: 'Awareness', color: Color(0xFF93C5FD))),
          Positioned(left: 180, top: 20, child: _StageNode(label: 'Consideration', color: Color(0xFFA7F3D0))),
          Positioned(right: 40, top: 120, child: _StageNode(label: 'Purchase', color: Color(0xFFFDE68A))),
          Positioned(left: 160, bottom: 110, child: _StageNode(label: 'Retention', color: Color(0xFFFBCFE8))),
          Positioned(left: 0, bottom: 10, child: _StageNode(label: 'Repeat', color: Color(0xFFBFDBFE))),
          Positioned.fill(child: _JourneyConnectors()),
          // trigger chips
          Positioned(left: 120, top: 90, child: _TriggerChip(icon: Icons.email_rounded, color: Color(0xFF1A73E8))),
          Positioned(right: 120, top: 200, child: _TriggerChip(icon: Icons.chat_bubble_rounded, color: Color(0xFF25D366))),
          Positioned(left: 120, bottom: 70, child: _TriggerChip(icon: Icons.sms_rounded, color: Color(0xFF34B7F1))),
        ],
      ),
    );
  }
}

class _StageNode extends StatelessWidget {
  const _StageNode({required this.label, required this.color});
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: 0.01,
      child: Container(
        width: 170,
        height: 90,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 20, offset: Offset(0, 10))],
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(width: 16, height: 16, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                const SizedBox(width: 8),
                Text(label, style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
              ],
            ),
            const SizedBox(height: 8),
            Container(height: 8, width: 120, decoration: BoxDecoration(color: const Color(0xFF334155), borderRadius: BorderRadius.circular(4))),
            const SizedBox(height: 6),
            Container(height: 6, width: 90, decoration: BoxDecoration(color: const Color(0xFF94A3B8), borderRadius: BorderRadius.circular(4))),
          ],
        ),
      ),
    );
  }
}

class _TriggerChip extends StatelessWidget {
  const _TriggerChip({required this.icon, required this.color});
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle, boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 12, offset: Offset(0, 6))]),
      alignment: Alignment.center,
      child: const Icon(Icons.bolt, color: Colors.white, size: 18),
    );
  }
}

class _JourneyConnectors extends StatelessWidget {
  const _JourneyConnectors();
  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _JourneyConnectorPainter());
  }
}

class _JourneyConnectorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
  ..color = const Color(0xFF1E293B).withValues(alpha: 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final a = const Offset(85, 65);
    final c = const Offset(265, 65);
    final pch = Offset(size.width - 125, 165);
    final r = const Offset(245, 335);
    final rep = const Offset(85, 55 + 320);

    _curve(canvas, p, a, c);
    _curve(canvas, p, c, pch);
    _curve(canvas, p, pch, r);
    _curve(canvas, p, r, rep);

    // arrows
    _arrow(canvas, a, c, p.color);
    _arrow(canvas, c, pch, p.color);
    _arrow(canvas, pch, r, p.color);
    _arrow(canvas, r, rep, p.color);
  }

  void _curve(Canvas canvas, Paint p, Offset a, Offset b) {
    final c1 = Offset((a.dx + b.dx) / 2, a.dy);
    final c2 = Offset((a.dx + b.dx) / 2, b.dy);
    final path = Path()
      ..moveTo(a.dx, a.dy)
      ..cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, b.dx, b.dy);
    canvas.drawPath(path, p);
  }

  void _arrow(Canvas canvas, Offset from, Offset to, Color color) {
    final dir = (to - from);
    final len = dir.distance;
    if (len == 0) return;
    final unit = dir / len;
    final tip = to;
    final left = Offset(-unit.dy, unit.dx);
    final path = Path()
      ..moveTo(tip.dx, tip.dy)
      ..lineTo(tip.dx - unit.dx * 12 + left.dx * 5, tip.dy - unit.dy * 12 + left.dy * 5)
      ..moveTo(tip.dx, tip.dy)
      ..lineTo(tip.dx - unit.dx * 12 - left.dx * 5, tip.dy - unit.dy * 12 - left.dy * 5);
    canvas.drawPath(path, Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Previous background painter removed in favor of shared GreenChatBubblesPainter
