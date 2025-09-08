import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/green_chat_bubbles_painter.dart';

class MainWebsiteHeroSection extends StatelessWidget {
  const MainWebsiteHeroSection({super.key});

  static const _headlineColor = Colors.white;
  static const _bodyColor = Colors.white70;
  static const _cta = Color(0xFF0B63FF);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w >= 900;

    final left = _LeftText(isDesktop: isDesktop);
    final right = const _WebsiteMockups();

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
              child: const Text('🖥', style: TextStyle(fontSize: 20)),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                'Your Digital Headquarters',
                style: GoogleFonts.josefinSans(
                  color: MainWebsiteHeroSection._headlineColor,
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
          'A modern, fast-loading website designed to sell and scale.',
          style: GoogleFonts.poppins(
            color: MainWebsiteHeroSection._bodyColor,
            fontSize: isDesktop ? 16 : 14,
            height: 1.6,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
        const _Feature(text: 'Sitemap, wireframes, UI/UX'),
        const _Feature(text: 'Copywriting (hero, services, about, CTA)'),
        const _Feature(text: 'Performance & SEO best practices'),
        const _Feature(text: 'Analytics + heatmap + GDPR basics'),
        const SizedBox(height: 16),
        const _PrimaryCta(label: 'Build My Website'),
        const SizedBox(height: 12),
        const _BottomIconsRow(items: [
          (Icons.speed, 'Fast'),
          (Icons.search, 'SEO'),
          (Icons.security, 'Secure'),
          (Icons.analytics_outlined, 'Analytics'),
        ]),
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
              style: GoogleFonts.poppins(fontSize: 14, height: 1.45, color: MainWebsiteHeroSection._bodyColor),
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
    final bg = _hover ? const Color(0xFF0A56DB) : MainWebsiteHeroSection._cta;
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

class _WebsiteMockups extends StatelessWidget {
  const _WebsiteMockups();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 420,
      child: Stack(
        clipBehavior: Clip.none,
        children: const [
          Positioned(left: 0, top: 30, child: _WireframeCard(angle: -0.02)),
          Positioned(right: 10, bottom: 0, child: _DesignedSiteCard(angle: 0.03)),
        ],
      ),
    );
  }
}

class _WireframeCard extends StatelessWidget {
  const _WireframeCard({required this.angle});
  final double angle;
  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: 340,
      height: 220,
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 24, offset: Offset(0, 12))],
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // header wireframe
          Container(height: 20, decoration: BoxDecoration(color: const Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(6))),
          const SizedBox(height: 10),
          Row(children: [
            Container(width: 80, height: 12, decoration: BoxDecoration(color: const Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(4))),
            const SizedBox(width: 8),
            Container(width: 60, height: 12, decoration: BoxDecoration(color: const Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(4))),
            const SizedBox(width: 8),
            Container(width: 70, height: 12, decoration: BoxDecoration(color: const Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(4))),
          ]),
          const SizedBox(height: 14),
          // hero placeholder
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFE2E8F0)),
                borderRadius: BorderRadius.circular(10),
              ),
              child: CustomPaint(painter: _DiagonalLinesPainter()),
            ),
          ),
        ],
      ),
    );
    return Transform.rotate(angle: angle, child: card);
  }
}

class _DesignedSiteCard extends StatelessWidget {
  const _DesignedSiteCard({required this.angle});
  final double angle;
  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: 320,
      height: 210,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 24, offset: Offset(0, 12))],
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // top nav
          Row(
            children: [
              Container(width: 20, height: 20, decoration: const BoxDecoration(color: Color(0xFF0B63FF), shape: BoxShape.circle)),
              const SizedBox(width: 8),
              Container(width: 70, height: 10, decoration: BoxDecoration(color: const Color(0xFF334155).withValues(alpha: 0.9), borderRadius: BorderRadius.circular(4))),
              const Spacer(),
              for (int i = 0; i < 3; i++) ...[
                Container(width: 48, height: 8, margin: const EdgeInsets.only(left: 8), decoration: BoxDecoration(color: const Color(0xFF94A3B8), borderRadius: BorderRadius.circular(4))),
              ]
            ],
          ),
          const SizedBox(height: 12),
          // hero banner
          Container(
            height: 64,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: const LinearGradient(colors: [Color(0xFF0B63FF), Color(0xFF9333EA)]),
            ),
          ),
          const SizedBox(height: 10),
          // content blocks
          Row(
            children: [
              Expanded(child: Container(height: 10, decoration: BoxDecoration(color: const Color(0xFF334155), borderRadius: BorderRadius.circular(4)))),
              const SizedBox(width: 8),
              Expanded(child: Container(height: 10, decoration: BoxDecoration(color: const Color(0xFF64748B), borderRadius: BorderRadius.circular(4)))),
            ],
          ),
          const SizedBox(height: 8),
          Container(height: 8, width: 240, decoration: BoxDecoration(color: const Color(0xFFCBD5E1), borderRadius: BorderRadius.circular(4))),
        ],
      ),
    );
    return Transform.rotate(angle: angle, child: card);
  }
}

class _DiagonalLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..strokeWidth = 1.2;
    for (double x = -size.height; x < size.width; x += 16) {
      canvas.drawLine(Offset(x, 0), Offset(x + size.height, size.height), p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _BottomIconsRow extends StatelessWidget {
  const _BottomIconsRow({required this.items});
  final List<(IconData, String)> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: [
        for (final it in items) _IconPill(icon: it.$1, label: it.$2),
      ],
    );
  }
}

class _IconPill extends StatelessWidget {
  const _IconPill({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.white70),
          const SizedBox(width: 6),
          Text(label, style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

// Previous background painter removed in favor of shared GreenChatBubblesPainter
