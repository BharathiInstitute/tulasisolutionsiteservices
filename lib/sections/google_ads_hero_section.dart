import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/green_chat_bubbles_painter.dart';

class GoogleAdsHeroSection extends StatelessWidget {
  const GoogleAdsHeroSection({super.key});

  static const _headline = Colors.white;
  static const _body = Colors.white;
  static const _cta = Color(0xFF4285F4); // Google blue

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w >= 900;

    final left = _LeftText(isDesktop: isDesktop);
    final right = const _AdsMockups();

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
              child: Text('🔎', style: TextStyle(fontSize: 20, color: Colors.white.withValues(alpha: 0.95))),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                'Leads On Demand',
                style: GoogleFonts.josefinSans(
                  color: GoogleAdsHeroSection._headline,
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
          'Run high-performing ad campaigns with clear ROI tracking.',
          style: GoogleFonts.poppins(
            color: GoogleAdsHeroSection._body.withValues(alpha: 0.95),
            fontSize: isDesktop ? 16 : 14,
            height: 1.6,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
        const _Feature(text: 'Keyword research, ad groups, extensions'),
        const _Feature(text: 'Landing page alignment + A/B tests'),
        const _Feature(text: 'Conversion tracking & ROAS optimization'),
        const SizedBox(height: 16),
        const _PrimaryCta(label: 'Start Google Ads Campaign'),
        const SizedBox(height: 12),
        const _BottomIconsRow(items: [
          (Icons.campaign, 'Search'),
          (Icons.image, 'Display'),
          (Icons.play_circle_outline, 'Video'),
          (Icons.shopping_bag_outlined, 'Shopping'),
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
    final bg = _hover ? const Color(0xFF2F6ADF) : GoogleAdsHeroSection._cta;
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

class _AdsMockups extends StatelessWidget {
  const _AdsMockups();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 420,
      child: Stack(
        clipBehavior: Clip.none,
        children: const [
          Positioned(left: 0, top: 30, child: _DashboardCard(angle: -0.02)),
          Positioned(right: 10, bottom: 0, child: _SearchResultsCard(angle: 0.03)),
        ],
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  const _DashboardCard({required this.angle});
  final double angle;
  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: 340,
      height: 220,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 24, offset: Offset(0, 12))],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(children: [
                Container(width: 10, height: 10, decoration: const BoxDecoration(color: Color(0xFF34A853), shape: BoxShape.circle)),
                const SizedBox(width: 6),
                Container(width: 100, height: 10, decoration: BoxDecoration(color: const Color(0xFF334155).withValues(alpha: 0.7), borderRadius: BorderRadius.circular(4))),
              ]),
              Container(width: 60, height: 10, decoration: BoxDecoration(color: const Color(0xFF94A3B8), borderRadius: BorderRadius.circular(4))),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final h in [50.0, 70.0, 40.0, 100.0, 80.0, 120.0, 60.0])
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Container(
                        height: h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          gradient: const LinearGradient(colors: [Color(0xFF4285F4), Color(0xFF34A853)], begin: Alignment.bottomCenter, end: Alignment.topCenter),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
    return Transform.rotate(angle: angle, child: card);
  }
}

class _SearchResultsCard extends StatelessWidget {
  const _SearchResultsCard({required this.angle});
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
          // search bar mock
          Container(
            height: 28,
            decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(14)),
          ),
          const SizedBox(height: 10),
          // ad preview blocks
          _adPreview(color: const Color(0xFF4285F4)),
          const SizedBox(height: 8),
          _adPreview(color: const Color(0xFFDB4437)),
        ],
      ),
    );
    return Transform.rotate(angle: angle, child: card);
  }

  Widget _adPreview({required Color color}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(width: 18, height: 18, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4))),
            const SizedBox(width: 6),
            Container(width: 150, height: 12, decoration: BoxDecoration(color: const Color(0xFF334155), borderRadius: BorderRadius.circular(4))),
          ],
        ),
        const SizedBox(height: 4),
        Container(width: 260, height: 8, decoration: BoxDecoration(color: const Color(0xFF94A3B8), borderRadius: BorderRadius.circular(4))),
        const SizedBox(height: 3),
        Container(width: 220, height: 8, decoration: BoxDecoration(color: const Color(0xFFCBD5E1), borderRadius: BorderRadius.circular(4))),
      ],
    );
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
