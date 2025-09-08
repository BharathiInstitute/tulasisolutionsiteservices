import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Reusable, responsive section that showcases industry-specific problems,
/// solutions, and tailored growth strategies.
class IndustryTrackSection extends StatelessWidget {
  const IndustryTrackSection({
    super.key,
    required this.industryName,
    required this.headline,
    required this.subtext,
    required this.features,
    required this.backgroundAsset,
    this.visualAsset,
    this.industryIconPath,
    this.growthIconPath,
    this.accentColor = const Color(0xFF1f6feb),
    this.maxWidth = 1200,
  });

  final String industryName;
  final String headline;
  final String subtext;
  final List<IndustryFeature> features;
  final String backgroundAsset;
  final String? visualAsset;
  final String? industryIconPath;
  final String? growthIconPath;
  final Color accentColor;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 900;
        return TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeOut,
          tween: Tween(begin: 24, end: 0),
          builder: (context, dy, child) => Opacity(
            opacity: (24 - dy) / 24,
            child: Transform.translate(offset: Offset(0, dy), child: child),
          ),
          child: _BackgroundWrapper(
            maxWidth: maxWidth,
            backgroundAsset: backgroundAsset,
            child: Semantics(
              container: true,
              label: 'Solutions for $industryName Industry',
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: isDesktop ? 24 : 16, vertical: isDesktop ? 28 : 20),
                child: DefaultTextStyle(
                  style: const TextStyle(color: Color(0xFF0f172a)),
                  child: IconTheme(
                    data: const IconThemeData(color: Color(0xFF0f172a)),
                    child: isDesktop
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: IndustryTextColumn(
                                  industryName: industryName,
                                  headline: headline,
                                  subtext: subtext,
                                  features: features,
                                  industryIconPath: industryIconPath,
                                  growthIconPath: growthIconPath,
                                  accentColor: accentColor,
                                ),
                              ),
                              const SizedBox(width: 28),
                              Expanded(
                                child: IndustryVisual(
                                  industryName: industryName,
                                  accentColor: accentColor,
                                  visualAsset: visualAsset,
                                ),
                              ),
                            ],
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              IndustryTextColumn(
                                industryName: industryName,
                                headline: headline,
                                subtext: subtext,
                                features: features,
                                industryIconPath: industryIconPath,
                                growthIconPath: growthIconPath,
                                accentColor: accentColor,
                              ),
                              const SizedBox(height: 20),
                              IndustryVisual(
                                industryName: industryName,
                                accentColor: accentColor,
                                visualAsset: visualAsset,
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _BackgroundWrapper extends StatelessWidget {
  const _BackgroundWrapper({required this.child, required this.maxWidth, required this.backgroundAsset});
  final Widget child;
  final double maxWidth;
  final String backgroundAsset;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    backgroundAsset,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(color: const Color(0xFFF8FAFC)),
                  ),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          const Color(0xFF0F172A).withValues(alpha: 0.60),
                          const Color(0xFF0F172A).withValues(alpha: 0.15),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                    child: const SizedBox.expand(),
                  ),
                ),
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class IndustryTextColumn extends StatelessWidget {
  const IndustryTextColumn({
    super.key,
    required this.industryName,
    required this.headline,
    required this.subtext,
    required this.features,
    required this.accentColor,
    this.industryIconPath,
    this.growthIconPath,
  });

  final String industryName;
  final String headline;
  final String subtext;
  final List<IndustryFeature> features;
  final Color accentColor;
  final String? industryIconPath;
  final String? growthIconPath;

  @override
  Widget build(BuildContext context) {
    const subStyle = TextStyle(fontSize: 16, color: Color(0xFF475569), height: 1.5);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          if (industryIconPath != null)
            SvgPicture.asset(
              industryIconPath!,
              width: 28,
              height: 28,
              colorFilter: ColorFilter.mode(accentColor, BlendMode.srcIn),
              placeholderBuilder: (_) => Icon(Icons.layers, color: accentColor),
            )
          else
            Icon(Icons.layers, color: accentColor),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              headline,
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: Color(0xFF0f172a)),
            ),
          ),
        ]),
        const SizedBox(height: 8),
        Text(subtext, style: subStyle),
        const SizedBox(height: 16),
        Column(
          children: [
            for (final f in features) ...[
              _FeatureCard(feature: f, accent: accentColor),
              const SizedBox(height: 10),
            ],
          ],
        ),
        const SizedBox(height: 18),
        _PrimaryCta(
          label: 'Explore $industryName Solutions →',
          color: accentColor,
          onPressed: () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: Text('$industryName Solutions'),
                content: const Text('We\'ll guide you through our tailored playbook. Booking flow coming soon.'),
                actions: [TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close'))],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _FeatureCard extends StatefulWidget {
  const _FeatureCard({required this.feature, required this.accent});
  final IndustryFeature feature;
  final Color accent;
  @override
  State<_FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<_FeatureCard> {
  bool _hover = false;
  bool _expanded = false;

  void _toggle() => setState(() => _expanded = !_expanded);

  @override
  Widget build(BuildContext context) {
    final icon = widget.feature.iconPath;
    final card = Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [if (_hover) const BoxShadow(color: Color(0x1A000000), blurRadius: 16, offset: Offset(0, 6))],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Semantics(
              label: '${widget.feature.title} icon',
              image: true,
              child: icon != null
                  ? SvgPicture.asset(
                      icon,
                      width: 22,
                      height: 22,
                      colorFilter: ColorFilter.mode(widget.accent, BlendMode.srcIn),
                      placeholderBuilder: (_) => Icon(widget.feature.fallbackIcon ?? Icons.check_circle, color: widget.accent),
                    )
                  : Icon(widget.feature.fallbackIcon ?? Icons.check_circle, color: widget.accent),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(widget.feature.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF0f172a))),
                AnimatedCrossFade(
                  crossFadeState: _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 150),
                  firstChild: const SizedBox.shrink(),
                  secondChild: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(widget.feature.detail, style: const TextStyle(fontSize: 14, color: Color(0xFF475569))),
                  ),
                ),
              ]),
            ),
            const SizedBox(width: 8),
            AnimatedScale(
              scale: _expanded ? 1.05 : 1,
              duration: const Duration(milliseconds: 120),
              child: Icon(_expanded ? Icons.expand_less : Icons.expand_more, color: const Color(0xFF64748B)),
            ),
          ]),
        ],
      ),
    );

    final lifted = AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      transform: Matrix4.identity()..scale(_hover ? 1.02 : 1.0),
      child: card,
    );

    return FocusableActionDetector(
      onShowHoverHighlight: (v) => setState(() => _hover = v),
      shortcuts: <LogicalKeySet, Intent>{
        LogicalKeySet(LogicalKeyboardKey.enter): ActivateIntent(),
        LogicalKeySet(LogicalKeyboardKey.space): ActivateIntent(),
      },
      actions: <Type, Action<Intent>>{
        ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (i) {
          _toggle();
          return null;
        }),
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: InkWell(borderRadius: BorderRadius.circular(12), onTap: _toggle, child: lifted),
      ),
    );
  }
}

class IndustryVisual extends StatefulWidget {
  const IndustryVisual({super.key, required this.industryName, required this.accentColor, this.visualAsset});
  final String industryName;
  final Color accentColor;
  final String? visualAsset;
  @override
  State<IndustryVisual> createState() => _IndustryVisualState();
}

class _IndustryVisualState extends State<IndustryVisual> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final List<_Pin> _pins;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..forward();
    _pins = _generatePins(widget.industryName);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  List<_Pin> _generatePins(String seedStr) {
    final seed = seedStr.hashCode & 0x7fffffff;
    final r = math.Random(seed);
    final labels = _defaultPinLabels(seedStr);
    final n = 6;
    return List.generate(n, (i) {
      final dx = 0.1 + r.nextDouble() * 0.8; // keep away from edges
      final dy = 0.12 + r.nextDouble() * 0.7;
      return _Pin(relX: dx, relY: dy, label: labels[i % labels.length]);
    });
  }

  List<String> _defaultPinLabels(String industry) {
    final lower = industry.toLowerCase();
    if (lower.contains('retail')) {
      return [
        'New store launched in Bangalore',
        'Inventory synced in Hyderabad',
        'POS upgrade in Chennai',
        'Loyalty program in Pune',
      ];
    }
    if (lower.contains('estate')) {
      return [
        'Listing added in Mumbai',
        'Open house in Jaipur',
        'Sold in Kochi',
        'Leads boosted in Delhi',
      ];
    }
    if (lower.contains('health')) {
      return [
        'Clinic onboarded in Surat',
        'Patient flow optimized',
        'Lab integration live',
        'Telehealth enabled',
      ];
    }
    if (lower.contains('edtech') || lower.contains('education')) {
      return [
        'Cohort launched',
        'New course published',
        'Video lessons trending',
        'Campus partner onboarded',
      ];
    }
    if (lower.contains('manufact')) {
      return [
        'Assembly line optimized',
        'Supplier added',
        'Quality milestone hit',
        'Throughput increased',
      ];
    }
    return ['Expansion milestone', 'Growth win', 'New region live', 'Lead flow scaled'];
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Industry visual for ${widget.industryName}',
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 16, offset: Offset(0, 8))],
        ),
        clipBehavior: Clip.antiAlias,
        child: AspectRatio(
          aspectRatio: 16 / 10,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (widget.visualAsset != null)
                Positioned.fill(
                  child: (widget.visualAsset!.endsWith('.svg'))
                      ? SvgPicture.asset(
                          widget.visualAsset!,
                          fit: BoxFit.cover,
                          placeholderBuilder: (_) => Container(color: const Color(0xFFF8FAFC)),
                        )
                      : Image.asset(
                          widget.visualAsset!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(color: const Color(0xFFF8FAFC)),
                        ),
                )
              else
                Positioned.fill(child: _FunnelBackdrop(color: widget.accentColor)),

              // Animated pins
              AnimatedBuilder(
                animation: _ctrl,
                builder: (context, _) {
                  return Stack(children: [
                    for (int i = 0; i < _pins.length; i++)
                      _AnimatedPin(
                        pin: _pins[i],
                        index: i,
                        total: _pins.length,
                        t: _ctrl.value,
                        color: widget.accentColor,
                      ),
                  ]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FunnelBackdrop extends StatelessWidget {
  const _FunnelBackdrop({required this.color});
  final Color color;
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _FunnelPainter(color.withValues(alpha: 0.15), color.withValues(alpha: 0.05)),
    );
  }
}

class _FunnelPainter extends CustomPainter {
  _FunnelPainter(this.primary, this.secondary);
  final Color primary;
  final Color secondary;
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final p = Paint()..isAntiAlias = true;

    // Background gradient
    final rect = Rect.fromLTWH(0, 0, w, h);
    final lg = LinearGradient(colors: [Colors.white, Colors.white], begin: Alignment.topLeft, end: Alignment.bottomRight);
    canvas.drawRect(rect, Paint()..shader = lg.createShader(rect));

    // Funnel shape
    Path funnel = Path();
    funnel.moveTo(w * 0.15, h * 0.15);
    funnel.lineTo(w * 0.85, h * 0.15);
    funnel.lineTo(w * 0.65, h * 0.55);
    funnel.lineTo(w * 0.35, h * 0.55);
    funnel.close();
    p.color = primary;
    canvas.drawPath(funnel, p);

    // Output bar
    final outRect = RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.43, h * 0.58, w * 0.14, h * 0.10), const Radius.circular(10));
    p.color = secondary;
    canvas.drawRRect(outRect, p);

    // Decorative circles
    p.color = primary.withValues(alpha: 0.25);
    canvas.drawCircle(Offset(w * 0.25, h * 0.8), 22, p);
    canvas.drawCircle(Offset(w * 0.80, h * 0.72), 16, p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _AnimatedPin extends StatelessWidget {
  const _AnimatedPin({required this.pin, required this.index, required this.total, required this.t, required this.color});
  final _Pin pin;
  final int index;
  final int total;
  final double t;
  final Color color;
  @override
  Widget build(BuildContext context) {
    final start = index * (0.6 / total);
    final end = math.min(1.0, start + 0.6);
    final it = ((t - start) / (end - start)).clamp(0.0, 1.0);
    final drop = CurvedAnimation(parent: AlwaysStoppedAnimation(it), curve: Curves.easeOutCubic).value;
    final scale = CurvedAnimation(parent: AlwaysStoppedAnimation(it), curve: Curves.elasticOut).value;
    return Positioned(
      left: pin.relX * MediaQuery.of(context).size.width * 0.0, // placeholder to use rel container later
      top: pin.relY * MediaQuery.of(context).size.height * 0.0, // will be overridden by FractionalTranslation
      child: FractionalTranslation(
        translation: Offset(pin.relX - 0.5, (pin.relY - 0.5) * (1 - drop)),
        child: Transform.scale(
          scale: 0.5 + 0.5 * scale,
          child: Tooltip(
            message: pin.label,
            child: _PinDot(color: color),
          ),
        ),
      ),
    );
  }
}

class _PinDot extends StatelessWidget {
  const _PinDot({required this.color});
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
        boxShadow: [BoxShadow(color: color.withValues(alpha: 0.4), blurRadius: 10, spreadRadius: 1)],
      ),
    );
  }
}

class _Pin {
  const _Pin({required this.relX, required this.relY, required this.label});
  final double relX;
  final double relY;
  final String label;
}

class _PrimaryCta extends StatefulWidget {
  const _PrimaryCta({required this.label, required this.color, this.onPressed});
  final String label;
  final Color color;
  final VoidCallback? onPressed;
  @override
  State<_PrimaryCta> createState() => _PrimaryCtaState();
}

class _PrimaryCtaState extends State<_PrimaryCta> {
  bool _down = false;
  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.label,
      child: FocusableActionDetector(
        shortcuts: <LogicalKeySet, Intent>{
          LogicalKeySet(LogicalKeyboardKey.enter): ActivateIntent(),
          LogicalKeySet(LogicalKeyboardKey.space): ActivateIntent(),
        },
        actions: <Type, Action<Intent>>{
          ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (i) {
            widget.onPressed?.call();
            return null;
          }),
        },
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTapDown: (_) => setState(() => _down = true),
            onTapCancel: () => setState(() => _down = false),
            onTapUp: (_) => setState(() => _down = false),
            onTap: widget.onPressed,
            child: AnimatedScale(
              scale: _down ? 0.98 : 1,
              duration: const Duration(milliseconds: 100),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                decoration: BoxDecoration(
                  color: widget.color,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 12, offset: Offset(0, 6))],
                ),
                child: Text(widget.label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Data model for features
class IndustryFeature {
  const IndustryFeature({required this.title, required this.detail, this.iconPath, this.fallbackIcon});
  final String title;
  final String detail;
  final String? iconPath;
  final IconData? fallbackIcon;
}

// Example specializations -----------------------------------------------------

class RetailIndustrySection extends StatelessWidget {
  const RetailIndustrySection({super.key});
  @override
  Widget build(BuildContext context) {
    return IndustryTrackSection(
      industryName: 'Retail',
      headline: 'Tailored Growth for Retail',
      subtext: 'We solve inventory, POS, and multi-location growth with a proven retail playbook.',
      features: const [
        IndustryFeature(title: 'Unified inventory sync', detail: 'Real-time stock across channels and stores.', iconPath: 'assets/icons/retail_icon.svg', fallbackIcon: Icons.shopping_bag_outlined),
        IndustryFeature(title: 'Smart promotions', detail: 'Automated offers based on demand patterns.', fallbackIcon: Icons.local_offer_outlined),
        IndustryFeature(title: 'Loyalty & CRM', detail: 'Delight repeat customers with rewards and reminders.', fallbackIcon: Icons.card_giftcard),
      ],
      backgroundAsset: 'assets/images/retail_bg.png',
      visualAsset: null, // uses funnel backdrop + pins
      industryIconPath: 'assets/icons/retail_icon.svg',
      growthIconPath: null,
      accentColor: const Color(0xFFFB8C00), // orange
    );
  }
}

class RealEstateIndustrySection extends StatelessWidget {
  const RealEstateIndustrySection({super.key});
  @override
  Widget build(BuildContext context) {
    return IndustryTrackSection(
      industryName: 'Real Estate',
      headline: 'Tailored Growth for Real Estate',
      subtext: 'Attract high-intent buyers, route leads to agents, and close faster with clean pipelines.',
      features: const [
        IndustryFeature(title: 'Geo-targeted campaigns', detail: 'Neighborhood-level ads with smart routing.', fallbackIcon: Icons.place_outlined),
        IndustryFeature(title: 'Listing automation', detail: 'Auto sync from portals and website.', fallbackIcon: Icons.home_work_outlined),
        IndustryFeature(title: 'Follow-ups that close', detail: 'Sequenced outreach to maximize showings.', fallbackIcon: Icons.schedule_send_outlined),
      ],
      backgroundAsset: 'assets/images/real_estate_bg.png',
      visualAsset: null,
      industryIconPath: 'assets/icons/real_estate_icon.svg',
      accentColor: const Color(0xFF10B981), // green
    );
  }
}

class HealthcareIndustrySection extends StatelessWidget {
  const HealthcareIndustrySection({super.key});
  @override
  Widget build(BuildContext context) {
    return IndustryTrackSection(
      industryName: 'Healthcare',
      headline: 'Tailored Growth for Healthcare',
      subtext: 'Manage patient flow, automate reminders, and keep schedules full across clinics.',
      features: const [
        IndustryFeature(title: 'Patient intake & triage', detail: 'Reduce wait times with digital queues.', fallbackIcon: Icons.local_hospital_outlined),
        IndustryFeature(title: 'No-show prevention', detail: 'Smart reminders and reschedule flows.', fallbackIcon: Icons.medication_outlined),
        IndustryFeature(title: 'Multi-clinic reporting', detail: 'Clear views of providers, slots, and outcomes.', fallbackIcon: Icons.monitor_heart_outlined),
      ],
      backgroundAsset: 'assets/images/healthcare_bg.png',
      visualAsset: null,
      industryIconPath: 'assets/icons/healthcare_icon.svg',
      accentColor: const Color(0xFFEF4444), // red
    );
  }
}
