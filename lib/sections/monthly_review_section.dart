import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
export 'growth/monthly_review_section.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// MonthlyReviewSection
/// Shows a monthly progress tracking and review process with text/features on the left
/// and an animated before/after KPI chart on the right. Responsive for desktop/mobile.
class MonthlyReviewSection extends StatelessWidget {
  const MonthlyReviewSection({super.key, this.maxWidth = 1200, this.primaryColor = const Color(0xFF1f6feb)});

  final double maxWidth;
  final Color primaryColor;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final isDesktop = constraints.maxWidth >= 900;

      // Section entrance: fade + slide-up
      return TweenAnimationBuilder<double>(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
        tween: Tween(begin: 24, end: 0),
        builder: (context, dy, child) => Opacity(
          opacity: (24 - dy) / 24,
          child: Transform.translate(offset: Offset(0, dy), child: child),
        ),
        child: _BackgroundCard(
          maxWidth: maxWidth,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isDesktop ? 24 : 16, vertical: isDesktop ? 28 : 20),
            child: DefaultTextStyle(
              style: const TextStyle(color: Color(0xFF0f172a)), // dark navy text
              child: IconTheme(
                data: const IconThemeData(color: Color(0xFF0f172a)),
                child: isDesktop
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: MonthlyReviewTextColumn(primary: primaryColor, isDesktop: isDesktop)),
                          const SizedBox(width: 28),
                          Expanded(child: KpiChartVisual(primary: primaryColor)),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          MonthlyReviewTextColumn(primary: primaryColor, isDesktop: isDesktop),
                          const SizedBox(height: 20),
                          KpiChartVisual(primary: primaryColor),
                        ],
                      ),
              ),
            ),
          ),
        ),
      );
    });
  }
}

class _BackgroundCard extends StatelessWidget {
  const _BackgroundCard({required this.child, required this.maxWidth});
  final Widget child;
  final double maxWidth;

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
                // Background analytics screenshot
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/analytics_bg.png',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(color: const Color(0xFFF8FAFC)),
                  ),
                ),
                // Soft white overlay + blur for readability
                Positioned.fill(
                  child: Container(color: Colors.white.withValues(alpha: 0.82)),
                ),
                Positioned.fill(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                    child: const SizedBox.expand(),
                  ),
                ),
                // Subtle gridlines
                Positioned.fill(child: CustomPaint(painter: _GridlinesPainter())),
                // Content
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GridlinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF0f172a).withValues(alpha: 0.04)
      ..strokeWidth = 1;
    const gap = 32.0;
    for (double x = 0; x < size.width; x += gap) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += gap) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class MonthlyReviewTextColumn extends StatelessWidget {
  const MonthlyReviewTextColumn({super.key, required this.primary, required this.isDesktop});
  final Color primary;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final headlineSize = isDesktop ? 34.0 : 28.0;
    const subStyle = TextStyle(fontSize: 16, color: Color(0xFF475569));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.bar_chart, color: Color(0xFF0f172a)),
            const SizedBox(width: 8),
            Text('Progress You Can See', style: TextStyle(fontSize: headlineSize, fontWeight: FontWeight.w800, color: Color(0xFF0f172a))),
          ],
        ),
        const SizedBox(height: 8),
        const Text('Every month, we track results and refine your strategy.', style: subStyle),
        const SizedBox(height: 16),

        // Features
        Column(
          children: const [
            FeatureCard(
              iconPath: 'assets/icons/dashboard.svg',
              fallback: Icons.insights_outlined,
              title: 'KPI dashboard — Traffic, leads, sales, CAC/LTV',
              details: 'A single view of the metrics that matter most to your growth.',
            ),
            SizedBox(height: 10),
            FeatureCard(
              iconPath: 'assets/icons/plan.svg',
              fallback: Icons.event_note_outlined,
              title: 'Wins, issues, next-month plan',
              details: 'Clear summary of progress and planned adjustments.',
            ),
            SizedBox(height: 10),
            FeatureCard(
              iconPath: 'assets/icons/budget.svg',
              fallback: Icons.attach_money_outlined,
              title: 'Budget vs performance',
              details: 'See where resources are driving the biggest results.',
            ),
          ],
        ),

        const SizedBox(height: 18),
        _PrimaryCta(
          label: 'See My Progress Report →',
          color: primary,
          onPressed: () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('Progress Report'),
                content: const Text('A sample progress report will be available here.'),
                actions: [TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close'))],
              ),
            );
          },
        ),
      ],
    );
  }
}

class FeatureCard extends StatefulWidget {
  const FeatureCard({super.key, required this.iconPath, required this.fallback, required this.title, required this.details});
  final String iconPath;
  final IconData fallback;
  final String title;
  final String details;

  @override
  State<FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<FeatureCard> {
  bool _hover = false;
  bool _expanded = false;

  void _toggle() {
    setState(() => _expanded = !_expanded);
    if (_expanded) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(widget.title),
          content: Text(widget.details),
          actions: [TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close'))],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final card = Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [if (_hover) const BoxShadow(color: Color(0x1A000000), blurRadius: 16, offset: Offset(0, 6))],
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            label: '${widget.title} icon',
            image: true,
            child: SvgPicture.asset(
              widget.iconPath,
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(Color(0xFF0f172a), BlendMode.srcIn),
              placeholderBuilder: (_) => Icon(widget.fallback, color: const Color(0xFF0f172a)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF0f172a))),
                const SizedBox(height: 4),
                Text(widget.details, style: const TextStyle(fontSize: 14, color: Color(0xFF475569))),
              ],
            ),
          ),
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

class KpiChartVisual extends StatefulWidget {
  const KpiChartVisual({super.key, required this.primary});
  final Color primary;

  @override
  State<KpiChartVisual> createState() => _KpiChartVisualState();
}

class _KpiChartVisualState extends State<KpiChartVisual> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _a1;
  late final Animation<double> _a2;
  late final Animation<double> _a3;
  // Before/After demo values
  final _data = const [
    _Kpi(label: 'Leads', before: 120, after: 220),
    _Kpi(label: 'Sales', before: 40, after: 75),
    _Kpi(label: 'Traffic', before: 800, after: 1300),
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..forward();
    _a1 = CurvedAnimation(parent: _ctrl, curve: const Interval(0.00, 0.60, curve: Curves.easeOut));
    _a2 = CurvedAnimation(parent: _ctrl, curve: const Interval(0.20, 0.80, curve: Curves.easeOut));
    _a3 = CurvedAnimation(parent: _ctrl, curve: const Interval(0.40, 1.00, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final maxAfter = _data.map((e) => e.after.toDouble()).reduce(math.max);
    final barColorAfter = widget.primary;
    final barColorBefore = const Color(0xFF94A3B8); // slate-400

    return Semantics(
      label: 'KPI chart showing increases in key metrics like leads and sales',
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 16, offset: Offset(0, 8))],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 18, color: Color(0xFF0f172a)),
                const SizedBox(width: 8),
                const Text('Monthly KPI Review', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF0f172a))),
                const Spacer(),
                _LegendDot(color: barColorBefore, label: 'Before'),
                const SizedBox(width: 12),
                _LegendDot(color: barColorAfter, label: 'After'),
              ],
            ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, c) {
                final height = math.max(180.0, c.maxWidth * 0.35);
                return SizedBox(
                  height: height,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _BarGroup(
                        kpi: _data[0],
                        max: maxAfter,
                        t: _a1.value,
                        beforeColor: barColorBefore,
                        afterColor: barColorAfter,
                      ),
                      _BarGroup(
                        kpi: _data[1],
                        max: maxAfter,
                        t: _a2.value,
                        beforeColor: barColorBefore,
                        afterColor: barColorAfter,
                      ),
                      _BarGroup(
                        kpi: _data[2],
                        max: maxAfter,
                        t: _a3.value,
                        beforeColor: barColorBefore,
                        afterColor: barColorAfter,
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            const Text(
              'KPI chart showing increases, e.g., leads from 120 to 220 and sales from 40 to 75',
              style: TextStyle(fontSize: 12, color: Color(0xFF475569)),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});
  final Color color;
  final String label;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF475569))),
      ],
    );
  }
}

class _BarGroup extends StatelessWidget {
  const _BarGroup({required this.kpi, required this.max, required this.t, required this.beforeColor, required this.afterColor});
  final _Kpi kpi;
  final double max;
  final double t; // 0..1 animation progress for this group
  final Color beforeColor;
  final Color afterColor;

  @override
  Widget build(BuildContext context) {
    final beforeH = (kpi.before / max) * 1.0;
    final afterH = (kpi.after / max) * 1.0;
    final barWidth = 22.0;
    final radius = BorderRadius.circular(6);

    return Expanded(
      child: LayoutBuilder(
        builder: (context, c) {
          final h = c.maxHeight - 28; // leave space for label
          return Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SizedBox(
                height: h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Tooltip(
                      message: '${kpi.label} before: ${kpi.before}',
                      child: Container(
                        width: barWidth,
                        height: h * (beforeH * t).clamp(0.0, 1.0),
                        decoration: BoxDecoration(color: beforeColor, borderRadius: radius),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Tooltip(
                      message: '${kpi.label} after: ${kpi.after}',
                      child: Container(
                        width: barWidth,
                        height: h * (afterH * t).clamp(0.0, 1.0),
                        decoration: BoxDecoration(color: afterColor, borderRadius: radius),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Text(kpi.label, style: const TextStyle(fontSize: 12, color: Color(0xFF0f172a))),
            ],
          );
        },
      ),
    );
  }
}

class _Kpi {
  const _Kpi({required this.label, required this.before, required this.after});
  final String label;
  final num before;
  final num after;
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
