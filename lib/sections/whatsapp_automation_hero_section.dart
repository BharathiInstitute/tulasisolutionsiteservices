import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/green_chat_bubbles_painter.dart';

class WhatsAppAutomationHeroSection extends StatelessWidget {
  const WhatsAppAutomationHeroSection({super.key});

  static const _headlineColor = Colors.white;
  static const _bodyColor = Colors.white;
  static const _cta = Color(0xFF25D366);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w >= 900;

    final left = _LeftText(isDesktop: isDesktop);
    final right = const _FlowMockups();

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
  Container(color: Colors.black.withValues(alpha: 0.12)), // subtle overlay for contrast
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
                color: Colors.white.withValues(alpha: 0.18),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.85)),
              ),
              alignment: Alignment.center,
              child: const Text('💬', style: TextStyle(fontSize: 20, color: Colors.white)),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                'Conversations That Run 24/7',
                style: GoogleFonts.josefinSans(
                  color: WhatsAppAutomationHeroSection._headlineColor,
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
          'Build automated WhatsApp flows to engage customers without manual effort.',
          style: GoogleFonts.poppins(
            color: WhatsAppAutomationHeroSection._bodyColor.withValues(alpha: 0.95),
            fontSize: isDesktop ? 16 : 14,
            height: 1.6,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
        const _Feature(text: 'Opt-in capture + template approvals'),
        const _Feature(text: 'Flows: welcome, cart recovery, delivery, feedback'),
        const _Feature(text: 'Event-based triggers from CRM/Inventory'),
        const SizedBox(height: 16),
        const _PrimaryCta(label: 'Set Up WhatsApp Automation'),
        const SizedBox(height: 16),
        Row(
          children: const [
            Icon(Icons.chat_bubble_outline_rounded, size: 32, color: Colors.white70),
            SizedBox(width: 12),
            Icon(Icons.bolt, size: 32, color: Colors.white70),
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
              color: Colors.white.withValues(alpha: 0.18),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.85)),
            ),
            alignment: Alignment.center,
            child: const Icon(Icons.check_rounded, size: 18, color: Colors.white),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(fontSize: 14, height: 1.45, color: Colors.white.withValues(alpha: 0.98)),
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
    final bg = _hover ? const Color(0xFF1FB257) : WhatsAppAutomationHeroSection._cta;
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

class _FlowMockups extends StatelessWidget {
  const _FlowMockups();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 420,
      child: Stack(
        clipBehavior: Clip.none,
        children: const [
          Positioned(left: 0, top: 30, child: _FlowNode(title: 'Welcome', icon: Icons.waving_hand_rounded, color: Color(0xFF34D399))),
          Positioned(right: 40, top: 120, child: _FlowNode(title: 'Order Update', icon: Icons.local_shipping_rounded, color: Color(0xFF60A5FA))),
          Positioned(left: 80, bottom: 30, child: _FlowNode(title: 'Feedback', icon: Icons.reviews_rounded, color: Color(0xFFF59E0B))),
          // connectors
          Positioned.fill(child: _Connectors()),
        ],
      ),
    );
  }
}

class _FlowNode extends StatelessWidget {
  const _FlowNode({required this.title, required this.icon, required this.color});
  final String title;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: 0.02,
      child: Container(
        width: 240,
        height: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 24, offset: Offset(0, 12))],
        ),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(width: 26, height: 26, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                const SizedBox(width: 8),
                Text(title, style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
              ],
            ),
            const SizedBox(height: 10),
            Container(height: 10, width: 160, decoration: BoxDecoration(color: const Color(0xFF334155), borderRadius: BorderRadius.circular(4))),
            const SizedBox(height: 6),
            Container(height: 8, width: 130, decoration: BoxDecoration(color: const Color(0xFF94A3B8), borderRadius: BorderRadius.circular(4))),
          ],
        ),
      ),
    );
  }
}

class _Connectors extends StatelessWidget {
  const _Connectors();
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ConnectorPainter(),
    );
  }
}

class _ConnectorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
  ..color = Colors.white.withValues(alpha: 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    // simple bezier connections between approximate node centers
    final welcome = Offset(120, 90);
    final order = Offset(size.width - 160, 180);
    final feedback = Offset(200, size.height - 70);

    _curve(canvas, p, welcome, order);
    _curve(canvas, p, order, feedback);

    // arrowheads
    _arrow(canvas, order, feedback);
    _arrow(canvas, welcome, order);
  }

  void _curve(Canvas canvas, Paint p, Offset a, Offset b) {
    final c1 = Offset((a.dx + b.dx) / 2, a.dy);
    final c2 = Offset((a.dx + b.dx) / 2, b.dy);
    final path = Path()
      ..moveTo(a.dx, a.dy)
      ..cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, b.dx, b.dy);
    canvas.drawPath(path, p);
  }

  void _arrow(Canvas canvas, Offset from, Offset to) {
    final dir = (to - from);
    final len = dir.distance;
    if (len == 0) return;
    final unit = dir / len;
    final tip = to;
    final left = Offset(-unit.dy, unit.dx);
    final path = Path()
      ..moveTo(tip.dx, tip.dy)
      ..lineTo(tip.dx - unit.dx * 14 + left.dx * 6, tip.dy - unit.dy * 14 + left.dy * 6)
      ..moveTo(tip.dx, tip.dy)
      ..lineTo(tip.dx - unit.dx * 14 - left.dx * 6, tip.dy - unit.dy * 14 - left.dy * 6);
    canvas.drawPath(path, Paint()
  ..color = Colors.white.withValues(alpha: 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Previous background painter removed in favor of shared GreenChatBubblesPainter
