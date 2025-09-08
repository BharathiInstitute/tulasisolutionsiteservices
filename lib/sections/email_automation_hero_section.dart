import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/green_chat_bubbles_painter.dart';

class EmailAutomationHeroSection extends StatelessWidget {
  const EmailAutomationHeroSection({super.key});

  static const _headlineDark = Colors.white;
  static const _bodyDark = Colors.white70;
  static const _cta = Color(0xFF1A73E8); // Google blue-ish

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w >= 900;

    final left = _LeftText(isDesktop: isDesktop);
    final right = const _WorkflowMockups();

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
              child: const Text('📧', style: TextStyle(fontSize: 20)),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                'Emails That Nurture & Convert',
                style: GoogleFonts.josefinSans(
                  color: EmailAutomationHeroSection._headlineDark,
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
          'From welcome sequences to re-engagement campaigns — always on autopilot.',
          style: GoogleFonts.poppins(
            color: EmailAutomationHeroSection._bodyDark,
            fontSize: isDesktop ? 16 : 14,
            height: 1.6,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
        const _Feature(text: 'Welcome, nurture, promo, re-engagement flows'),
        const _Feature(text: 'Lead scoring + segmentation'),
        const _Feature(text: 'Deliverability & domain setup'),
        const SizedBox(height: 16),
        const _PrimaryCta(label: 'Set Up Email Automation'),
        const SizedBox(height: 16),
        Row(
          children: const [
            Icon(Icons.mark_email_unread_rounded, size: 32, color: Colors.white70),
            SizedBox(width: 12),
            Icon(Icons.timeline_rounded, size: 32, color: Colors.white70),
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
              style: GoogleFonts.poppins(fontSize: 14, height: 1.45, color: EmailAutomationHeroSection._bodyDark),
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
    final bg = _hover ? const Color(0xFF145DB8) : EmailAutomationHeroSection._cta;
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

class _WorkflowMockups extends StatelessWidget {
  const _WorkflowMockups();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 420,
      child: Stack(
        clipBehavior: Clip.none,
        children: const [
          // workflow nodes
          Positioned(left: 0, top: 30, child: _FlowNode(title: 'Signup', icon: Icons.person_add_rounded, color: Color(0xFF60A5FA))),
          Positioned(right: 40, top: 110, child: _FlowNode(title: 'Welcome', icon: Icons.mark_email_unread_rounded, color: Color(0xFF34D399))),
          Positioned(left: 90, bottom: 130, child: _FlowNode(title: 'Nurture', icon: Icons.timeline_rounded, color: Color(0xFFF59E0B))),
          Positioned(right: 20, bottom: 160, child: _FlowNode(title: 'Promo', icon: Icons.local_offer_rounded, color: Color(0xFF818CF8))),
          Positioned(left: 40, bottom: 20, child: _FlowNode(title: 'Re-engage', icon: Icons.refresh_rounded, color: Color(0xFF22D3EE))),
          // connectors
          Positioned.fill(child: _Connectors()),
          // small template preview device
          Positioned(right: 0, top: 0, child: _TemplatePreview()),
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
      angle: -0.02,
      child: Container(
        width: 220,
        height: 110,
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
                Container(width: 24, height: 24, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                const SizedBox(width: 8),
                Text(title, style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
              ],
            ),
            const SizedBox(height: 10),
            Container(height: 10, width: 150, decoration: BoxDecoration(color: const Color(0xFF334155), borderRadius: BorderRadius.circular(4))),
            const SizedBox(height: 6),
            Container(height: 8, width: 120, decoration: BoxDecoration(color: const Color(0xFF94A3B8), borderRadius: BorderRadius.circular(4))),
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
  ..color = const Color(0xFF1E293B).withValues(alpha: 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final signup = const Offset(110, 85);
    final welcome = Offset(size.width - 170, 165);
    final nurture = const Offset(200, 320);
    final promo = Offset(size.width - 120, 300);
    final reengage = const Offset(120, 400);

    _curve(canvas, p, signup, welcome);
    _curve(canvas, p, welcome, nurture);
    _curve(canvas, p, nurture, promo);
    _curve(canvas, p, promo, reengage);
    _arrow(canvas, signup, welcome);
    _arrow(canvas, welcome, nurture);
    _arrow(canvas, nurture, promo);
    _arrow(canvas, promo, reengage);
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
      ..lineTo(tip.dx - unit.dx * 12 + left.dx * 5, tip.dy - unit.dy * 12 + left.dy * 5)
      ..moveTo(tip.dx, tip.dy)
      ..lineTo(tip.dx - unit.dx * 12 - left.dx * 5, tip.dy - unit.dy * 12 - left.dy * 5);
    canvas.drawPath(path, Paint()
  ..color = const Color(0xFF1E293B).withValues(alpha: 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TemplatePreview extends StatelessWidget {
  const _TemplatePreview();
  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: 0.03,
      child: Container(
        width: 160,
        height: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 18, offset: Offset(0, 10))],
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 36, decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF1A73E8), Color(0xFF22D3EE)]), borderRadius: BorderRadius.circular(8))),
            const SizedBox(height: 8),
            Container(height: 8, width: 120, decoration: BoxDecoration(color: const Color(0xFF334155), borderRadius: BorderRadius.circular(4))),
            const SizedBox(height: 6),
            Container(height: 8, width: 90, decoration: BoxDecoration(color: const Color(0xFF94A3B8), borderRadius: BorderRadius.circular(4))),
          ],
        ),
      ),
    );
  }
}

// Previous background painter removed in favor of shared GreenChatBubblesPainter
