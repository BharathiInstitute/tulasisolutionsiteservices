import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import '../widgets/green_chat_bubbles_painter.dart';

class SocialTemplatesHeroSection extends StatelessWidget {
  const SocialTemplatesHeroSection({super.key});

  static const _headline = Colors.white;
  static const _body = Colors.white70;
  static const _gold = Color(0xFFD4AF37);
  static const _brandPrimary = Color(0xFF0B63FF);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w >= 900;

    final left = _LeftText(isDesktop: isDesktop);
    final right = const _SocialMockups();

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
                color: SocialTemplatesHeroSection._gold.withValues(alpha: 0.12),
                shape: BoxShape.circle,
                border: Border.all(color: SocialTemplatesHeroSection._gold.withValues(alpha: 0.7)),
              ),
              child: const Icon(FeatherIcons.smartphone, size: 20, color: SocialTemplatesHeroSection._headline),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                'Consistent, On-Brand Social Presence',
                style: GoogleFonts.josefinSans(
                  color: SocialTemplatesHeroSection._headline,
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
          'Editable templates for posts, stories, and reels — so your brand always looks polished online.',
          style: GoogleFonts.poppins(
            color: SocialTemplatesHeroSection._body,
            fontSize: isDesktop ? 16 : 14,
            height: 1.6,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
        _Feature(icon: FeatherIcons.grid, text: 'Templates for feed, stories, highlights, reels covers'),
        _Feature(icon: FeatherIcons.fileText, text: 'Editable files (AI/PSD/Canva)'),
        _Feature(icon: FeatherIcons.hash, text: 'Posting style guide (captions/hashtags)'),
        const SizedBox(height: 16),
        _PrimaryCta(label: 'Get My Social Pack', onTap: () {}),
        const SizedBox(height: 12),
        const _BottomIconsRow(items: [
          (Icons.grid_view_rounded, 'Feed'),
          (Icons.auto_awesome_motion, 'Stories'),
          (Icons.video_collection_outlined, 'Reels'),
          (Icons.bookmark_border, 'Highlights'),
        ]),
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
              color: SocialTemplatesHeroSection._gold.withValues(alpha: 0.12),
              shape: BoxShape.circle,
              border: Border.all(color: SocialTemplatesHeroSection._gold),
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
    final bg = _hover ? const Color(0xFF094FCC) : SocialTemplatesHeroSection._brandPrimary;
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

class _SocialMockups extends StatelessWidget {
  const _SocialMockups();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: const [
        _SquarePost(),
        _StoryPost(),
        _ReelThumb(),
        _HighlightsRow(),
      ],
    );
  }
}

class _SquarePost extends StatelessWidget {
  const _SquarePost();
  @override
  Widget build(BuildContext context) {
    return _MockTile(width: 220, height: 220, child: _MockBody(title: 'Instagram Post', ratio: '1:1'));
  }
}

class _StoryPost extends StatelessWidget {
  const _StoryPost();
  @override
  Widget build(BuildContext context) {
    return _MockTile(width: 160, height: 280, child: _MockBody(title: 'Story', ratio: '9:16'));
  }
}

class _ReelThumb extends StatelessWidget {
  const _ReelThumb();
  @override
  Widget build(BuildContext context) {
    return _MockTile(width: 220, height: 140, child: _MockBody(title: 'Reel Cover', ratio: '16:9'));
  }
}

class _HighlightsRow extends StatelessWidget {
  const _HighlightsRow();
  @override
  Widget build(BuildContext context) {
    return _MockTile(
      width: 220,
      height: 100,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          _HighlightDot(label: 'Tips'),
          _HighlightDot(label: 'Work'),
          _HighlightDot(label: 'FAQs'),
          _HighlightDot(label: 'Team'),
        ],
      ),
    );
  }
}

class _HighlightDot extends StatelessWidget {
  const _HighlightDot({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: SocialTemplatesHeroSection._gold.withValues(alpha: 0.2),
            shape: BoxShape.circle,
            border: Border.all(color: SocialTemplatesHeroSection._gold),
          ),
        ),
        const SizedBox(height: 6),
  Text(label, style: GoogleFonts.poppins(fontSize: 11, color: Colors.white70)),
      ],
    );
  }
}

class _MockBody extends StatelessWidget {
  const _MockBody({required this.title, required this.ratio});
  final String title;
  final String ratio;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
  Text(title, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
        const SizedBox(height: 8),
        Text(ratio, style: GoogleFonts.poppins(fontSize: 11, color: const Color(0xFF94A3B8))),
      ],
    );
  }
}

class _MockTile extends StatelessWidget {
  const _MockTile({required this.width, required this.height, required this.child});
  final double width;
  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
  border: Border.all(color: SocialTemplatesHeroSection._gold.withValues(alpha: 0.6), width: 1),
        boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 16, offset: Offset(0, 8))],
        gradient: const LinearGradient(
          colors: [Color(0xFFFFFBF2), Color(0xFFF8FAFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(child: child),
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
