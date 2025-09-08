import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import '../../widgets/green_chat_bubbles_painter.dart';

class PainPointsSection extends StatelessWidget {
  const PainPointsSection({super.key});

  static const _gold = Color(0xFFD4AF37);
  static const _headline = Color(0xFF443F3F);
  static const _body = Color(0xFFF78CA2);
  static const _sublabel = Color(0xFF7D5B4C);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 800;

  return Stack(
      children: [
    Positioned.fill(child: CustomPaint(painter: GreenChatBubblesPainter())),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16 : 32,
            vertical: isMobile ? 28 : 56,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Headline with icons accent
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _iconBadge(const Icon(FeatherIcons.alertTriangle, size: 20, color: _headline)),
                  const SizedBox(width: 10),
                  _iconBadge(const Icon(FeatherIcons.gitMerge, size: 20, color: _headline)),
                  const SizedBox(width: 12),
                  Flexible(
                    child: Text(
                      "Find What's Blocking Growth",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.josefinSans(
                        fontSize: isMobile ? 28 : 40,
                        fontWeight: FontWeight.w700,
                        color: _headline,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 920),
                child: Text(
                  'We pinpoint root causes with measurable before/after results.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 14 : 16,
                    color: _body,
                    height: 1.6,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 28),

              // Included card
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: _IncludedCard(isMobile: isMobile),
                ),
              ),

              const SizedBox(height: 24),
              _CtaButton(isMobile: isMobile),
            ],
          ),
        ),
      ],
    );
  }

  static Widget _iconBadge(Widget icon) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
  color: _gold.withValues(alpha: 0.12),
  border: Border.all(color: _gold.withValues(alpha: 0.6)),
      ),
      child: Center(child: icon),
    );
  }
}

class _IncludedCard extends StatelessWidget {
  const _IncludedCard({required this.isMobile});
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final items = const [
      (FeatherIcons.clipboard, 'Interviews & data review'),
      (FeatherIcons.alertTriangle, 'List of issues, severity, impact'),
      (FeatherIcons.trendingUp, 'Fix plans with effort vs ROI'),
      (FeatherIcons.barChart2, 'Measurement plan'),
    ];

    final cross = isMobile ? 1 : 2;
    final spacing = isMobile ? 12.0 : 16.0;

    return MouseRegion(
      cursor: SystemMouseCursors.basic,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: PainPointsSection._gold.withValues(alpha: 0.5), width: 1),
          boxShadow: const [
            BoxShadow(color: Color(0x14000000), blurRadius: 18, offset: Offset(0, 10)),
          ],
        ),
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 22, vertical: isMobile ? 16 : 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'What\'s Included',
              style: GoogleFonts.josefinSans(
                fontSize: isMobile ? 18 : 22,
                fontWeight: FontWeight.w700,
                color: PainPointsSection._sublabel,
              ),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cross,
                mainAxisSpacing: spacing,
                crossAxisSpacing: spacing,
                childAspectRatio: isMobile ? 4 : 4.5,
              ),
              itemBuilder: (context, i) {
                final it = items[i];
                return _FeatureRow(icon: it.$1, text: it.$2, vertical: isMobile);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureRow extends StatefulWidget {
  const _FeatureRow({required this.icon, required this.text, required this.vertical});
  final IconData icon;
  final String text;
  final bool vertical;

  @override
  State<_FeatureRow> createState() => _FeatureRowState();
}

class _FeatureRowState extends State<_FeatureRow> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final circle = AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
  color: PainPointsSection._gold.withValues(alpha: _hover ? 0.18 : 0.12),
        border: Border.all(color: PainPointsSection._gold, width: 1),
      ),
      child: Icon(widget.icon, color: PainPointsSection._headline, size: 20),
    );

    final textWidget = Text(
      widget.text,
      style: GoogleFonts.poppins(
        fontSize: 14,
        color: PainPointsSection._sublabel,
        height: 1.6,
      ),
    );

    final content = widget.vertical
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              circle,
              const SizedBox(height: 8),
              textWidget,
            ],
          )
        : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              circle,
              const SizedBox(width: 12),
              Expanded(child: textWidget),
            ],
          );

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _hover ? const Color(0xFFFDF7E3) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: _hover
              ? Border.all(color: PainPointsSection._gold.withValues(alpha: 0.6))
              : Border.all(color: Colors.transparent),
        ),
        child: content,
      ),
    );
  }
}

class _CtaButton extends StatefulWidget {
  const _CtaButton({required this.isMobile});
  final bool isMobile;

  @override
  State<_CtaButton> createState() => _CtaButtonState();
}

class _CtaButtonState extends State<_CtaButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final bg = _hover ? const Color(0xFFB8921D) : PainPointsSection._gold;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: EdgeInsets.symmetric(horizontal: widget.isMobile ? 18 : 24, vertical: 14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 16, offset: Offset(0, 8))],
        ),
        child: Text(
          'Fix My Bottlenecks',
          style: GoogleFonts.josefinSans(
            fontSize: widget.isMobile ? 16 : 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}

// Previous background painter removed in favor of shared GreenChatBubblesPainter