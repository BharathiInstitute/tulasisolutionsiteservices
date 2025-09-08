import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// StrategyPlanningSection
/// Quarterly planning and vision section with text/features and a roadmap visual.
class StrategyPlanningSection extends StatelessWidget {
  const StrategyPlanningSection({super.key, this.maxWidth = 1200, this.primaryColor = const Color(0xFF1f6feb)});

  final double maxWidth;
  final Color primaryColor;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final isDesktop = constraints.maxWidth >= 900;
      return TweenAnimationBuilder<double>(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOut,
        tween: Tween(begin: 28, end: 0),
        builder: (context, dy, child) => Opacity(
          opacity: (28 - dy) / 28,
          child: Transform.translate(offset: Offset(0, dy), child: child),
        ),
        child: _BackgroundWrapper(
          maxWidth: maxWidth,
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
                          Expanded(child: StrategyPlanningTextColumn(primary: primaryColor, isDesktop: isDesktop)),
                          const SizedBox(width: 28),
                          Expanded(child: RoadmapVisual(primary: primaryColor)),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          StrategyPlanningTextColumn(primary: primaryColor, isDesktop: isDesktop),
                          const SizedBox(height: 20),
                          RoadmapVisual(primary: primaryColor),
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

class _BackgroundWrapper extends StatelessWidget {
  const _BackgroundWrapper({required this.child, required this.maxWidth});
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
                // Background roadmap illustration
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/roadmap_bg.png',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(color: const Color(0xFFF8FAFC)),
                  ),
                ),
                // Soft white overlay + blur for readability
                Positioned.fill(child: Container(color: Colors.white.withValues(alpha: 0.85))),
                Positioned.fill(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                    child: const SizedBox.expand(),
                  ),
                ),
                // Faint diagonal motif
                Positioned.fill(child: CustomPaint(painter: _DiagonalMotifPainter())),
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DiagonalMotifPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF0f172a).withValues(alpha: 0.035)
      ..strokeWidth = 1.0;
    for (double d = -size.height; d < size.width + size.height; d += 36) {
      final p1 = Offset(d, 0);
      final p2 = Offset(d - size.height, size.height);
      canvas.drawLine(p1, p2, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class StrategyPlanningTextColumn extends StatelessWidget {
  const StrategyPlanningTextColumn({super.key, required this.primary, required this.isDesktop});
  final Color primary;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final headlineSize = isDesktop ? 34.0 : 28.0;
    const subStyle = TextStyle(fontSize: 16, color: Color(0xFF475569));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          const Icon(Icons.explore, color: Color(0xFF0f172a)),
          const SizedBox(width: 8),
          Text('Quarterly Clarity, Long-Term Vision', style: TextStyle(fontSize: headlineSize, fontWeight: FontWeight.w800, color: Color(0xFF0f172a))),
        ]),
        const SizedBox(height: 8),
        const Text('We align positioning, budgets, and priorities every quarter.', style: subStyle),
        const SizedBox(height: 16),

        // Features
        Column(children: const [
          FeatureItemCard(
            iconPath: 'assets/icons/target.svg',
            fallback: Icons.my_location_outlined,
            title: 'Positioning & product mix',
            details: 'Define where your brand wins and what to lead with.',
          ),
          SizedBox(height: 10),
          FeatureItemCard(
            iconPath: 'assets/icons/budget.svg',
            fallback: Icons.account_balance_wallet_outlined,
            title: 'Channel priorities & budget split',
            details: 'Focus resources where they matter most.',
          ),
          SizedBox(height: 10),
          FeatureItemCard(
            iconPath: 'assets/icons/experiment.svg',
            fallback: Icons.science_outlined,
            title: 'Experiments backlog',
            details: 'Document ideas and test systematically.',
          ),
        ]),

        const SizedBox(height: 18),
        _PrimaryCta(
          label: 'Plan My Next Quarter →',
          color: primary,
          onPressed: () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('Quarterly Planning'),
                content: const Text('We\'ll help you plan the next quarter. Booking flow coming soon.'),
                actions: [TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close'))],
              ),
            );
          },
        ),
      ],
    );
  }
}

class FeatureItemCard extends StatefulWidget {
  const FeatureItemCard({super.key, required this.iconPath, required this.fallback, required this.title, required this.details});
  final String iconPath;
  final IconData fallback;
  final String title;
  final String details;

  @override
  State<FeatureItemCard> createState() => _FeatureItemCardState();
}

class _FeatureItemCardState extends State<FeatureItemCard> {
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
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(widget.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF0f172a))),
            const SizedBox(height: 4),
            Text(widget.details, style: const TextStyle(fontSize: 14, color: Color(0xFF475569))),
          ]),
        ),
      ]),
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
      child: MouseRegion(cursor: SystemMouseCursors.click, child: InkWell(borderRadius: BorderRadius.circular(12), onTap: _toggle, child: lifted)),
    );
  }
}

class RoadmapVisual extends StatefulWidget {
  const RoadmapVisual({super.key, required this.primary});
  final Color primary;
  @override
  State<RoadmapVisual> createState() => _RoadmapVisualState();
}

class _RoadmapVisualState extends State<RoadmapVisual> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final milestones = const [
      _Milestone(label: 'Q1', iconPath: 'assets/icons/milestone.svg', fallback: Icons.flag_outlined, detail: 'Kickoff: positioning & mix'),
      _Milestone(label: 'Q2', iconPath: 'assets/icons/milestone.svg', fallback: Icons.flag_outlined, detail: 'Channels & budget allocation'),
      _Milestone(label: 'Q3', iconPath: 'assets/icons/milestone.svg', fallback: Icons.flag_outlined, detail: 'Experiments & learnings'),
      _Milestone(label: 'Q4', iconPath: 'assets/icons/milestone.svg', fallback: Icons.flag_outlined, detail: 'Scale winners & plan next'),
    ];

    return Semantics(
      label: 'Roadmap from Q1 to Q4 with milestones',
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 16, offset: Offset(0, 8))],
        ),
        padding: const EdgeInsets.all(16),
        child: AnimatedBuilder(
          animation: _ctrl,
          builder: (context, _) {
            final t = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic).value;
            return LayoutBuilder(builder: (context, c) {
              return SizedBox(
                height: math.max(220.0, c.maxWidth * 0.35),
                child: Stack(
                  children: [
                    // Road line
                    Positioned.fill(
                      child: CustomPaint(painter: _RoadLinePainter(color: widget.primary, t: t)),
                    ),
                    // Milestones
                    for (int i = 0; i < milestones.length; i++)
                      _AnimatedMilestone(
                        index: i,
                        total: milestones.length,
                        milestone: milestones[i],
                        color: widget.primary,
                        t: t,
                      ),
                  ],
                ),
              );
            });
          },
        ),
      ),
    );
  }
}

class _RoadLinePainter extends CustomPainter {
  _RoadLinePainter({required this.color, required this.t});
  final Color color;
  final double t; // 0..1 progress for drawing the path

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    final h = size.height;
    final w = size.width;
    // A smooth cubic curve from left to right with gentle ups/downs
    path.moveTo(16, h * 0.7);
    path.cubicTo(w * 0.25, h * 0.45, w * 0.50, h * 0.90, w * 0.75, h * 0.40);
    path.cubicTo(w * 0.85, h * 0.20, w * 0.95, h * 0.60, w - 16, h * 0.55);

    // Compute the metric and extract partial path based on t to animate drawing
    final metric = path.computeMetrics().first;
    final extractLen = metric.length * t.clamp(0.0, 1.0);
    final partial = metric.extractPath(0, extractLen);

    final linePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3.0;
    canvas.drawPath(partial, linePaint);
  }

  @override
  bool shouldRepaint(covariant _RoadLinePainter oldDelegate) => oldDelegate.t != t || oldDelegate.color != color;
}

class _AnimatedMilestone extends StatelessWidget {
  const _AnimatedMilestone({required this.index, required this.total, required this.milestone, required this.color, required this.t});
  final int index;
  final int total;
  final _Milestone milestone;
  final Color color;
  final double t;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: LayoutBuilder(builder: (context, c) {
        final w = c.maxWidth;
        final h = c.maxHeight;
        final frac = (index + 1) / (total + 1); // spread across the width
        final x = lerpDouble(32, w - 32, frac)!;
        // A gentle vertical variation to mimic sticky notes along the curve
        final yBase = h * (0.55 + 0.15 * math.sin(frac * math.pi * 1.5));
        // Pop-in delay per milestone
        final localT = (t - index * 0.12).clamp(0.0, 1.0);
        final scale = 0.9 + 0.1 * Curves.easeOut.transform(localT);

        return Transform.translate(
          offset: Offset(x - 60, yBase - 60),
          child: Transform.scale(
            scale: scale,
            child: _MilestoneNote(milestone: milestone, color: color),
          ),
        );
      }),
    );
  }
}

class _MilestoneNote extends StatefulWidget {
  const _MilestoneNote({required this.milestone, required this.color});
  final _Milestone milestone;
  final Color color;
  @override
  State<_MilestoneNote> createState() => _MilestoneNoteState();
}

class _MilestoneNoteState extends State<_MilestoneNote> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: 120,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _hover ? widget.color : const Color(0xFFE2E8F0)),
        boxShadow: [if (_hover) BoxShadow(color: widget.color.withValues(alpha: 0.25), blurRadius: 16, offset: const Offset(0, 6))],
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Semantics(
              label: '${widget.milestone.label} milestone icon',
              image: true,
              child: SvgPicture.asset(
                widget.milestone.iconPath,
                width: 16,
                height: 16,
                colorFilter: ColorFilter.mode(widget.color, BlendMode.srcIn),
                placeholderBuilder: (_) => Icon(widget.milestone.fallback, size: 16, color: widget.color),
              ),
            ),
            const SizedBox(width: 6),
            Text(widget.milestone.label, style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF0f172a))),
          ]),
          const Spacer(),
          Text(widget.milestone.detail, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: Color(0xFF475569))),
        ],
      ),
    );

    return FocusableActionDetector(
      onShowHoverHighlight: (v) => setState(() => _hover = v),
      shortcuts: <LogicalKeySet, Intent>{
        LogicalKeySet(LogicalKeyboardKey.enter): ActivateIntent(),
        LogicalKeySet(LogicalKeyboardKey.space): ActivateIntent(),
      },
      actions: <Type, Action<Intent>>{
        ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (i) {
          final text = '${widget.milestone.label}: ${widget.milestone.detail}';
          ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(content: Text(text)));
          return null;
        }),
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Tooltip(message: '${widget.milestone.label}: ${widget.milestone.detail}', child: card),
      ),
    );
  }
}

class _Milestone {
  const _Milestone({required this.label, required this.iconPath, required this.fallback, required this.detail});
  final String label;
  final String iconPath;
  final IconData fallback;
  final String detail;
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
