import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/green_chat_bubbles_painter.dart';

class LandingPagesHeroSection extends StatelessWidget {
  const LandingPagesHeroSection({super.key});

  static const _headlineColor = Colors.white;
  static const _bodyColor = Colors.white70;
  static const _cta = Color(0xFF0B63FF);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w >= 900;

    final left = _LeftText(isDesktop: isDesktop);
    final right = const _LandingMockups();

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
              child: const Text('📄', style: TextStyle(fontSize: 20)),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                'Built to Convert',
                style: GoogleFonts.josefinSans(
                  color: LandingPagesHeroSection._headlineColor,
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
          'Focused landing pages designed for leads, events, and offers.',
          style: GoogleFonts.poppins(
            color: LandingPagesHeroSection._bodyColor,
            fontSize: isDesktop ? 16 : 14,
            height: 1.6,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
        const _Feature(text: 'Offer-specific pages (lead magnet, event, promo)'),
        const _Feature(text: 'Variants for A/B testing'),
        const _Feature(text: 'Speed & mobile optimization'),
        const _Feature(text: 'Conversion tracking & reports'),
        const SizedBox(height: 16),
        const _PrimaryCta(label: 'Create Landing Page'),
        const SizedBox(height: 12),
        const _BottomIconsRow(items: [
          (Icons.track_changes, 'Focused'),
          (Icons.auto_graph, 'A/B Test'),
          (Icons.phone_iphone, 'Mobile-first'),
          (Icons.trending_up, 'Converts'),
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
              style: GoogleFonts.poppins(fontSize: 14, height: 1.45, color: LandingPagesHeroSection._bodyColor),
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
    final bg = _hover ? const Color(0xFF0A56DB) : LandingPagesHeroSection._cta;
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

class _LandingMockups extends StatelessWidget {
  const _LandingMockups();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 420,
      child: Stack(
        clipBehavior: Clip.none,
        children: const [
          Positioned(left: 0, top: 20, child: _DesktopLandingCard(angle: -0.02)),
          Positioned(right: 14, bottom: 0, child: _PhoneLandingCard(angle: 0.04)),
        ],
      ),
    );
  }
}

class _DesktopLandingCard extends StatelessWidget {
  const _DesktopLandingCard({required this.angle});
  final double angle;
  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: 360,
      height: 230,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 24, offset: Offset(0, 12))],
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // hero banner with CTA
          Container(
            height: 70,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: const LinearGradient(colors: [Color(0xFF0B63FF), Color(0xFF22D3EE)]),
            ),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Container(
                margin: const EdgeInsets.all(12),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                child: const Text('Sign Up', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF0B63FF))),
              ),
            ),
          ),
          const SizedBox(height: 10),
          // benefits bullets
          Row(children: [
            Container(width: 90, height: 10, decoration: BoxDecoration(color: const Color(0xFF334155), borderRadius: BorderRadius.circular(4))),
            const SizedBox(width: 8),
            Container(width: 120, height: 8, decoration: BoxDecoration(color: const Color(0xFF94A3B8), borderRadius: BorderRadius.circular(4))),
          ]),
          const SizedBox(height: 8),
          Container(height: 8, width: 260, decoration: BoxDecoration(color: const Color(0xFFCBD5E1), borderRadius: BorderRadius.circular(4))),
          const SizedBox(height: 8),
          // form area
          Container(
            height: 50,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFE2E8F0)),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ],
      ),
    );
    return Transform.rotate(angle: angle, child: card);
  }
}

class _PhoneLandingCard extends StatelessWidget {
  const _PhoneLandingCard({required this.angle});
  final double angle;
  @override
  Widget build(BuildContext context) {
    final bezel = Container(
      width: 160,
      height: 300,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 24, offset: Offset(0, 12))],
        border: Border.all(color: const Color(0xFFE2E8F0), width: 2),
      ),
      padding: const EdgeInsets.all(10),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          color: const Color(0xFFF8FAFC),
          child: Column(
            children: [
              Container(height: 50, decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF0B63FF), Color(0xFF22D3EE)]), borderRadius: BorderRadius.circular(8))),
              const SizedBox(height: 8),
              Container(height: 10, margin: const EdgeInsets.symmetric(horizontal: 8), decoration: BoxDecoration(color: const Color(0xFF334155), borderRadius: BorderRadius.circular(4))),
              const SizedBox(height: 6),
              Container(height: 8, margin: const EdgeInsets.symmetric(horizontal: 12), decoration: BoxDecoration(color: const Color(0xFF94A3B8), borderRadius: BorderRadius.circular(4))),
              const Spacer(),
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(color: const Color(0xFF0B63FF), borderRadius: BorderRadius.circular(8)),
                child: const Text('Register', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      ),
    );
    return Transform.rotate(angle: angle, child: bezel);
  }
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
