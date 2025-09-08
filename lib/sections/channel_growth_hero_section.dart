import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/bubbled_box.dart';
import '../widgets/green_chat_bubbles_painter.dart';

class ChannelGrowthHeroSection extends StatelessWidget {
  const ChannelGrowthHeroSection({super.key});

  static const _headline = Colors.white;
  static const _body = Colors.white;
  static const _cta = Color(0xFF0B63FF); // brand accent

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w >= 900;

    final left = _LeftText(isDesktop: isDesktop);
    final right = const _DashboardMockup();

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
  Positioned.fill(child: Container(color: Colors.black.withValues(alpha: 0.10))),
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
        // Logo cluster + headline
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const _LogoCluster(),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Channel-Wise Growth Strategy',
                style: GoogleFonts.josefinSans(
                  color: ChannelGrowthHeroSection._headline,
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
          'Manage multiple platforms with structured content and community engagement.',
          style: GoogleFonts.poppins(
            color: ChannelGrowthHeroSection._body.withValues(alpha: 0.95),
            fontSize: isDesktop ? 16 : 14,
            height: 1.6,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
        const _Feature(text: 'Monthly content calendar'),
        const _Feature(text: 'Creatives + copy + scheduling'),
        const _Feature(text: 'Community management SOP'),
        const _Feature(text: 'Monthly analytics & next steps'),
        const SizedBox(height: 16),
        const _PrimaryCta(label: 'Get Multi-Platform Plan'),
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
    final bg = _hover ? const Color(0xFF094FCC) : ChannelGrowthHeroSection._cta;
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

class _LogoCluster extends StatelessWidget {
  const _LogoCluster();
  @override
  Widget build(BuildContext context) {
    Widget chip(String label, Color c) => Container(
          width: 28,
          height: 28,
          margin: const EdgeInsets.only(right: 6),
          decoration: BoxDecoration(color: c.withValues(alpha: 0.9), shape: BoxShape.circle, boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 6, offset: Offset(0, 2))]),
          alignment: Alignment.center,
          child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
        );
    return Row(children: [
      chip('f', const Color(0xFF1877F2)), // FB
      chip('IG', const Color(0xFFE1306C)), // Instagram
      chip('▶', const Color(0xFFFF0000)), // YouTube
      chip('X', const Color(0xFF111111)), // X
      chip('in', const Color(0xFF0A66C2)), // LinkedIn
    ]);
  }
}

class _DashboardMockup extends StatelessWidget {
  const _DashboardMockup();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 420,
      child: Stack(
        clipBehavior: Clip.none,
        children: const [
          Positioned(left: 0, top: 30, child: _AnalyticsCard(angle: -0.02)),
          Positioned(right: 20, bottom: 0, child: _CalendarCard(angle: 0.03)),
        ],
      ),
    );
  }
}

class _AnalyticsCard extends StatelessWidget {
  const _AnalyticsCard({required this.angle});
  final double angle;
  @override
  Widget build(BuildContext context) {
    final card = BubbledBox(
      borderRadius: 16,
      boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 24, offset: Offset(0, 12))],
      borderColor: const Color(0x66FFFFFF),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 10, height: 10, decoration: const BoxDecoration(color: Color(0xFF0B63FF), shape: BoxShape.circle)),
              const SizedBox(width: 6),
              Container(width: 120, height: 10, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.7), borderRadius: BorderRadius.circular(4))),
            ],
          ),
          const SizedBox(height: 16),
          // bar chart
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final h in [30.0, 60.0, 45.0, 90.0, 70.0, 110.0, 80.0])
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Container(
                        height: h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          gradient: const LinearGradient(colors: [Color(0xFF0B63FF), Color(0xFFAA5EFF)], begin: Alignment.bottomCenter, end: Alignment.topCenter),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text('Engagement by week', style: GoogleFonts.poppins(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
    return Transform.rotate(angle: angle, child: card);
  }
}

class _CalendarCard extends StatelessWidget {
  const _CalendarCard({required this.angle});
  final double angle;
  @override
  Widget build(BuildContext context) {
    final grid = BubbledBox(
      borderRadius: 16,
      boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 24, offset: Offset(0, 12))],
      borderColor: const Color(0x66FFFFFF),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(width: 100, height: 10, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.7), borderRadius: BorderRadius.circular(4))),
              Container(width: 60, height: 10, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.55), borderRadius: BorderRadius.circular(4))),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.builder(
              itemCount: 14,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                crossAxisSpacing: 6,
                mainAxisSpacing: 6,
              ),
              itemBuilder: (context, i) => Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: i % 3 == 0 ? const Color(0xFFFFFFFF).withValues(alpha: 0.10) : const Color(0xFFFFFFFF).withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontSize: 11)),
              ),
            ),
          ),
        ],
      ),
    );
    return Transform.rotate(angle: angle, child: grid);
  }
}

// Previous per-section painter removed in favor of shared GreenChatBubblesPainter
