import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';

class LogoDesignSection extends StatelessWidget {
  const LogoDesignSection({super.key});

  static const _headlineColor = Color(0xFF443F3F);
  static const _bodyColor = Color(0xFFF78CA2);
  static const _subLabelColor = Color(0xFF7D5B4C);
  static const _gold = Color(0xFFD4AF37);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 900;

    return Stack(
      children: [
        // Background: abstract geometric shapes in brand tones
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFFFBF5), Color(0xFFFFF1F5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
  Positioned(top: -70, left: -60, child: _GeoBlob(size: 220, color: _gold.withValues(alpha: 0.18))),
  Positioned(top: 100, right: -50, child: _GeoBlob(size: 160, color: _bodyColor.withValues(alpha: 0.16))),
  Positioned(bottom: -60, left: 80, child: _GeoBlob(size: 280, color: _subLabelColor.withValues(alpha: 0.08))),

        // Content
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 48),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
          Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
            _badge(Icon(FeatherIcons.droplet, size: 20, color: _headlineColor)),
                      const SizedBox(width: 10),
            _badge(Icon(FeatherIcons.edit3, size: 20, color: _headlineColor)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'A Memorable, Scalable Identity',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.josefinSans(
                      color: _headlineColor,
                      fontSize: isDesktop ? 44 : 32,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Your logo is the face of your brand — we design it to be timeless, versatile, and industry-ready.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: _bodyColor,
                      fontSize: isDesktop ? 18 : 16,
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Features card (mockups moved below CTA per request)
                  Align(
                    alignment: Alignment.center,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1000),
                      child: _FeaturesCard(isDesktop: isDesktop),
                    ),
                  ),

                  const SizedBox(height: 24),
                  _GoldCtaButton(
                    label: 'Design My Logo',
                    onPressed: () {},
                  ),

                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.center,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1100),
                      child: _MockupsGallery(isDesktop: isDesktop),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  static Widget _badge(Widget icon) {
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

class _FeaturesCard extends StatelessWidget {
  const _FeaturesCard({required this.isDesktop});
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final items = const [
      (FeatherIcons.droplet, '3–5 concept routes'),
      (FeatherIcons.edit3, '2 refinement rounds'),
      (FeatherIcons.type, 'Color, typography, icon system'),
      (FeatherIcons.fileText, 'Final files (AI/SVG/PNG/JPG), favicon, app icon'),
      (FeatherIcons.bookOpen, 'Mini brand guidelines'),
    ];

    final cross = isDesktop ? 1 : 1; // vertically stacked inside card for readability

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
  border: Border.all(color: LogoDesignSection._gold.withValues(alpha: 0.5), width: 1),
        boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 18, offset: Offset(0, 10))],
      ),
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 22 : 16, vertical: isDesktop ? 22 : 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "What's Included",
            style: GoogleFonts.josefinSans(
              fontSize: isDesktop ? 22 : 18,
              fontWeight: FontWeight.w700,
              color: LogoDesignSection._subLabelColor,
            ),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: cross,
              mainAxisSpacing: 4,
              crossAxisSpacing: 8,
              childAspectRatio: isDesktop ? 18 : 12,
            ),
            itemBuilder: (context, i) {
              final it = items[i];
              return _FeatureRow(icon: it.$1, label: it.$2);
            },
          ),
        ],
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
      width: 32,
      height: 32,
          decoration: BoxDecoration(
            color: LogoDesignSection._gold.withValues(alpha: 0.12),
            shape: BoxShape.circle,
            border: Border.all(color: LogoDesignSection._gold, width: 1),
          ),
      child: Icon(icon, size: 16, color: LogoDesignSection._headlineColor),
        ),
    const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.poppins(
      fontSize: 14,
              color: LogoDesignSection._subLabelColor,
      height: 1.35,
            ),
          ),
        ),
      ],
    );
  }
}

class _MockupsGallery extends StatelessWidget {
  const _MockupsGallery({required this.isDesktop});
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final items = const [
      _Mock('Business Card', Icons.credit_card),
      _Mock('App Icon', Icons.apps),
      _Mock('Signage', Icons.storefront),
      _Mock('Social Post', Icons.image),
    ];

    if (isDesktop) {
      return Wrap(
        spacing: 12,
        runSpacing: 12,
        children: items.map((m) => _MockTile(item: m, width: 260, height: 160)).toList(),
      );
    }

    return SizedBox(
      height: 180,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) => _MockTile(item: items[i], width: 250, height: 150),
      ),
    );
  }
}

class _Mock {
  final String title;
  final IconData icon;
  const _Mock(this.title, this.icon);
}

class _MockTile extends StatefulWidget {
  const _MockTile({required this.item, required this.width, required this.height});
  final _Mock item;
  final double width;
  final double height;

  @override
  State<_MockTile> createState() => _MockTileState();
}

class _MockTileState extends State<_MockTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        width: widget.width,
        height: widget.height,
  padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _hover ? LogoDesignSection._gold : const Color(0xFFE5E7EB), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: _hover ? 0.12 : 0.06),
              blurRadius: _hover ? 18 : 10,
              offset: Offset(0, _hover ? 10 : 6),
            ),
          ],
          gradient: const LinearGradient(
            colors: [Color(0xFFFFFBF2), Color(0xFFFFF1F5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(widget.item.icon, size: 36, color: LogoDesignSection._gold),
            const SizedBox(height: 10),
            Text(
              widget.item.title,
              style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600, color: LogoDesignSection._subLabelColor),
            ),
          ],
        ),
      ),
    );
  }
}

class _GoldCtaButton extends StatefulWidget {
  const _GoldCtaButton({required this.label, required this.onPressed});
  final String label;
  final VoidCallback onPressed;

  @override
  State<_GoldCtaButton> createState() => _GoldCtaButtonState();
}

class _GoldCtaButtonState extends State<_GoldCtaButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final bg = _hover ? const Color(0xFFB8921D) : LogoDesignSection._gold;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 16, offset: Offset(0, 8))],
        ),
        child: Text(
          widget.label,
          style: GoogleFonts.josefinSans(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}

class _GeoBlob extends StatelessWidget {
  const _GeoBlob({required this.size, required this.color});
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: 0.2,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(size * 0.22),
        ),
      ),
    );
  }
}
