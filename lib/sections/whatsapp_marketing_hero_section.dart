import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/green_chat_bubbles_painter.dart';

class WhatsAppMarketingHeroSection extends StatelessWidget {
  const WhatsAppMarketingHeroSection({super.key});

  static const _headline = Colors.white;
  static const _body = Colors.white;
  static const _cta = Color(0xFF25D366); // WhatsApp green

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w >= 900;

    final left = _LeftText(isDesktop: isDesktop);
    final right = const _PhoneMockup();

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
                color: Colors.white.withValues(alpha: 0.18),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.85)),
              ),
              alignment: Alignment.center,
              child: Text('💬', style: TextStyle(fontSize: 20, color: Colors.white.withValues(alpha: 0.95))),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                'Conversations That Convert',
                style: GoogleFonts.josefinSans(
                  color: WhatsAppMarketingHeroSection._headline,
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
          'Use WhatsApp for compliant, high-intent outreach.',
          style: GoogleFonts.poppins(
            color: WhatsAppMarketingHeroSection._body.withValues(alpha: 0.95),
            fontSize: isDesktop ? 16 : 14,
            height: 1.6,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
        const _Feature(text: 'Official API setup (opt-in compliant)'),
        const _Feature(text: 'Template flows (welcome, offers, COD, feedback)'),
        const _Feature(text: 'Broadcast segmentation + metrics dashboard'),
        const SizedBox(height: 16),
        const _PrimaryCta(label: 'Start WhatsApp Campaign'),
        const SizedBox(height: 12),
        const _BottomIconsRow(items: [
          (Icons.hub_outlined, 'API'),
          (Icons.message, 'Templates'),
          (Icons.segment, 'Segments'),
          (Icons.query_stats, 'Metrics'),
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
    final bg = _hover ? const Color(0xFF1FB65B) : WhatsAppMarketingHeroSection._cta;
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

class _PhoneMockup extends StatelessWidget {
  const _PhoneMockup();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 420,
      child: Stack(
        children: const [
          Positioned(left: 80, bottom: 0, child: _PhoneFrame()),
        ],
      ),
    );
  }
}

class _PhoneFrame extends StatelessWidget {
  const _PhoneFrame();
  @override
  Widget build(BuildContext context) {
    const width = 240.0;
    const height = 480.0;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A0A),
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [BoxShadow(color: Color(0x66000000), blurRadius: 26, offset: Offset(0, 16))],
        border: Border.all(color: const Color(0xFF1F2937), width: 2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: const [
            Positioned.fill(child: _ChatScreen()),
          ],
        ),
      ),
    );
  }
}

class _ChatScreen extends StatelessWidget {
  const _ChatScreen();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0B141A),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // header bar
          Container(
            height: 46,
            color: const Color(0xFF202C33),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Container(width: 28, height: 28, decoration: const BoxDecoration(color: Color(0xFF25D366), shape: BoxShape.circle)),
                const SizedBox(width: 8),
                Container(width: 140, height: 12, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(4))),
              ],
            ),
          ),
          // chat area
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _msgLeft('Welcome! Tap below to browse today\'s offers.'),
                  const SizedBox(height: 6),
                  _buttonsRow(['Shop Now', 'COD Info']),
                  const SizedBox(height: 10),
                  _msgRight('Interested in your summer collection.'),
                  const SizedBox(height: 10),
                  _msgLeft('Great choice! Use code SUMMER15 for 15% off.'),
                  const SizedBox(height: 10),
                  _msgRight('Thanks! Also, how long is delivery?'),
                  const SizedBox(height: 10),
                  _msgLeft('2–4 business days. Want me to notify you on shipping?'),
                ],
              ),
            ),
          ),
          // input bar
          Container(
            height: 44,
            color: const Color(0xFF202C33),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Expanded(child: Container(height: 28, decoration: BoxDecoration(color: const Color(0xFF2A3942), borderRadius: BorderRadius.circular(20)))),
                const SizedBox(width: 8),
                Container(width: 24, height: 24, decoration: const BoxDecoration(color: Color(0xFF25D366), shape: BoxShape.circle)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _msgLeft(String t) => Align(
        alignment: Alignment.centerLeft,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(color: const Color(0xFF202C33), borderRadius: BorderRadius.circular(10)),
          child: Text(t, style: GoogleFonts.poppins(color: Colors.white.withValues(alpha: 0.95), fontSize: 12)),
        ),
      );

  Widget _msgRight(String t) => Align(
        alignment: Alignment.centerRight,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(color: const Color(0xFF005C4B), borderRadius: BorderRadius.circular(10)),
          child: Text(t, style: GoogleFonts.poppins(color: Colors.white.withValues(alpha: 0.95), fontSize: 12)),
        ),
      );

  Widget _buttonsRow(List<String> labels) => Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          for (final l in labels)
            Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(color: const Color(0xFF1F2C34), border: Border.all(color: Colors.white24), borderRadius: BorderRadius.circular(20)),
              child: Text(l, style: GoogleFonts.poppins(color: Colors.white.withValues(alpha: 0.9), fontSize: 11, fontWeight: FontWeight.w600)),
            ),
        ],
      );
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
