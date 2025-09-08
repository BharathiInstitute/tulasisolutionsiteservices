import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import '../widgets/green_chat_bubbles_painter.dart';

class BrochureHeroSection extends StatelessWidget {
  const BrochureHeroSection({super.key});

  static const _headline = Colors.white;
  static const _body = Colors.white70; // neutral body on dark
  static const _gold = Color(0xFFD4AF37);
  static const _brandPrimary = Color(0xFF0B63FF);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w >= 900;

    final left = _LeftText(isDesktop: isDesktop);
    final right = const _BrochureMockups();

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
          padding: EdgeInsets.symmetric(horizontal: isDesktop ? 24 : 16, vertical: isDesktop ? 48 : 28),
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
                color: BrochureHeroSection._gold.withValues(alpha: 0.12),
                shape: BoxShape.circle,
                border: Border.all(color: BrochureHeroSection._gold.withValues(alpha: 0.7)),
              ),
              child: const Icon(FeatherIcons.bookOpen, size: 20, color: BrochureHeroSection._headline),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                'Tell Your Story, Make It Stick',
                style: GoogleFonts.josefinSans(
                  color: BrochureHeroSection._headline,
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
          'Well-designed brochures that explain your services/products clearly and attractively.',
          style: GoogleFonts.poppins(
            color: BrochureHeroSection._body,
            fontSize: isDesktop ? 16 : 14,
            height: 1.6,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
        _Feature(icon: FeatherIcons.columns, text: 'A4 tri-fold / multi-page options'),
        _Feature(icon: FeatherIcons.image, text: 'Copywriting, imagery, infographics'),
        _Feature(icon: FeatherIcons.fileText, text: 'Print & shareable PDF versions'),
        const SizedBox(height: 16),
        _PrimaryCta(label: 'Get Brochure Design', onTap: () {}),
        const SizedBox(height: 12),
        _BottomIconsRow(
          items: const [
            (Icons.picture_as_pdf, 'PDF'),
            (Icons.print, 'Print-ready'),
            (Icons.share, 'Shareable'),
          ],
        ),
      ],
    );
  }
}

class _Feature extends StatelessWidget {
  const _Feature({required this.icon, required this.text});
  final IconData icon;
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
              color: BrochureHeroSection._gold.withValues(alpha: 0.12),
              shape: BoxShape.circle,
              border: Border.all(color: BrochureHeroSection._gold),
            ),
            child: Icon(icon, size: 16, color: Colors.white),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(fontSize: 14, height: 1.45, color: Colors.white70),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrimaryCta extends StatefulWidget {
  const _PrimaryCta({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;
  @override
  State<_PrimaryCta> createState() => _PrimaryCtaState();
}

class _PrimaryCtaState extends State<_PrimaryCta> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    final bg = _hover ? const Color(0xFF094FCC) : BrochureHeroSection._brandPrimary;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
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

class _BrochureMockups extends StatelessWidget {
  const _BrochureMockups();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 340,
      child: Stack(
        clipBehavior: Clip.none,
        children: const [
          // open booklet at bottom
          Positioned(left: 10, top: 80, child: _BookletOpen()),
          // tri-fold stacked on top, slightly rotated
          Positioned(right: 10, top: 0, child: _TriFold()),
        ],
      ),
    );
  }
}

class _BookletOpen extends StatelessWidget {
  const _BookletOpen();
  @override
  Widget build(BuildContext context) {
    final base = Container(
      width: 360,
      height: 220,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 20, offset: Offset(0, 12))],
        gradient: const LinearGradient(
          colors: [Color(0xFFFDFDFC), Color(0xFFF8FAFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    );

    return Stack(
      children: [
        Transform.rotate(angle: -0.02, child: base),
        // center fold line
        Positioned(
          left: 180 - 0.5,
          top: 10,
          bottom: 10,
          child: Container(width: 1, color: const Color(0xFFE2E8F0)),
        ),
        // page hints
        Positioned(
          left: 24,
          top: 24,
          child: _PageHint(width: 120),
        ),
        Positioned(
          right: 24,
          top: 24,
          child: _PageHint(width: 120),
        ),
      ],
    );
  }
}

class _TriFold extends StatelessWidget {
  const _TriFold();
  @override
  Widget build(BuildContext context) {
    final base = Container(
      width: 300,
      height: 180,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 20, offset: Offset(0, 12))],
        gradient: const LinearGradient(
          colors: [Color(0xFFFFFBF2), Color(0xFFF8FAFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    );

    return Stack(
      children: [
        Transform.rotate(angle: 0.06, child: base),
        // fold guides (two vertical lines)
        Positioned(left: 100, top: 10, bottom: 10, child: Container(width: 1, color: const Color(0xFFE2E8F0))),
        Positioned(left: 200, top: 10, bottom: 10, child: Container(width: 1, color: const Color(0xFFE2E8F0))),
        // cover block
        const Positioned(left: 18, top: 18, child: _ColorSwatch()),
        const Positioned(left: 50, top: 20, child: _TitleLine(width: 120)),
      ],
    );
  }
}

class _PageHint extends StatelessWidget {
  const _PageHint({required this.width});
  final double width;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _TitleLine(width: 90),
        SizedBox(height: 8),
        _BodyLine(width: 100),
        SizedBox(height: 6),
        _BodyLine(width: 70),
      ],
    );
  }
}

class _TitleLine extends StatelessWidget {
  const _TitleLine({required this.width});
  final double width;
  @override
  Widget build(BuildContext context) {
    return Container(width: width, height: 10, decoration: BoxDecoration(color: const Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(4)));
  }
}

class _BodyLine extends StatelessWidget {
  const _BodyLine({required this.width});
  final double width;
  @override
  Widget build(BuildContext context) {
    return Container(width: width, height: 8, decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(4)));
  }
}

class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(color: BrochureHeroSection._gold, borderRadius: BorderRadius.circular(4)),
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
          const Icon(Icons.check_circle, size: 16, color: Colors.white70),
          const SizedBox(width: 6),
          Text(label, style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

// Previous background painter removed in favor of shared GreenChatBubblesPainter
