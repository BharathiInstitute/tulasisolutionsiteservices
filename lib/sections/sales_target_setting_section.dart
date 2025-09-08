import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// SalesTargetSettingSection
/// Responsive two-column section with a text column and an animated
/// leaderboard visual. Accessible, keyboard-activatable feature cards
/// and a CTA button.
class SalesTargetSettingSection extends StatelessWidget {
  const SalesTargetSettingSection({super.key, this.maxWidth = 1200, this.primaryColor = const Color(0xFF1f6feb)});

  final double maxWidth;
  final Color primaryColor;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final isDesktop = constraints.maxWidth >= 900;
      return TweenAnimationBuilder<double>(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
        tween: Tween(begin: 24, end: 0),
        builder: (context, dy, child) => Opacity(
          opacity: (24 - dy) / 24,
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
                          Expanded(child: SalesTargetTextColumn(primary: primaryColor, isDesktop: isDesktop)),
                          const SizedBox(width: 28),
                          Expanded(child: LeaderboardVisual(primary: primaryColor)),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SalesTargetTextColumn(primary: primaryColor, isDesktop: isDesktop),
                          const SizedBox(height: 20),
                          LeaderboardVisual(primary: primaryColor),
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
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/team_target_bg.png',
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
                          const Color(0xFF0F172A).withValues(alpha: 0.65),
                          const Color(0xFF0F172A).withValues(alpha: 0.20),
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

class SalesTargetTextColumn extends StatelessWidget {
  const SalesTargetTextColumn({super.key, required this.primary, required this.isDesktop});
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
          const Icon(Icons.ads_click, color: Color(0xFF0f172a)),
          const SizedBox(width: 8),
          Text('Goals That Teams Own', style: TextStyle(fontSize: headlineSize, fontWeight: FontWeight.w800, color: Color(0xFF0f172a))),
        ]),
        const SizedBox(height: 8),
        const Text('Set realistic, trackable sales goals with clear incentives.', style: subStyle),
        const SizedBox(height: 16),
        Column(children: const [
          FeatureItemCard(
            iconPath: 'assets/icons/target.svg',
            fallback: Icons.track_changes,
            title: 'Top-down & bottom-up targets',
            details: 'Balanced goals aligned with leadership and reps.',
          ),
          SizedBox(height: 10),
          FeatureItemCard(
            iconPath: 'assets/icons/incentives.svg',
            fallback: Icons.attach_money_outlined,
            title: 'Team/rep quotas & incentives',
            details: 'Motivate with fair, transparent targets.',
          ),
          SizedBox(height: 10),
          FeatureItemCard(
            iconPath: 'assets/icons/tracking.svg',
            fallback: Icons.stacked_bar_chart_outlined,
            title: 'Tracking sheet + weekly huddles',
            details: 'Consistent progress reviews and updates.',
          ),
        ]),
        const SizedBox(height: 18),
        _PrimaryCta(
          label: 'Set My Sales Targets →',
          color: primary,
          onPressed: () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('Sales Targets'),
                content: const Text("We'll help you set realistic targets. Booking flow coming soon."),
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
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(widget.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF0f172a))),
          const SizedBox(height: 4),
          Text(widget.details, style: const TextStyle(fontSize: 14, color: Color(0xFF475569))),
        ])),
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

class LeaderboardVisual extends StatefulWidget {
  const LeaderboardVisual({super.key, required this.primary});
  final Color primary;
  @override
  State<LeaderboardVisual> createState() => _LeaderboardVisualState();
}

class _LeaderboardVisualState extends State<LeaderboardVisual> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final List<_Rep> _reps;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..forward();
    _reps = const [
      _Rep(name: 'Ava', quota: 100, achieved: 118, top: true),
      _Rep(name: 'Ravi', quota: 100, achieved: 92),
      _Rep(name: 'Mia', quota: 100, achieved: 85),
      _Rep(name: 'Liam', quota: 100, achieved: 76),
      _Rep(name: 'Zoe', quota: 100, achieved: 64),
    ];
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final teamGoal = _reps.fold<num>(0, (s, r) => s + r.quota).toDouble();
    final teamAchieved = _reps.fold<num>(0, (s, r) => s + r.achieved).toDouble();
    final teamPct = (teamAchieved / teamGoal).clamp(0.0, 1.0);

    return Semantics(
      label: 'Sales leaderboard showing rep progress towards quotas',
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
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: const [
                  Icon(Icons.military_tech, size: 18, color: Color(0xFF0f172a)),
                  SizedBox(width: 8),
                  Text('Sales Leaderboard', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF0f172a))),
                ]),
                const SizedBox(height: 12),
                _HeaderRow(),
                const SizedBox(height: 8),
                for (int i = 0; i < _reps.length; i++) _RepRow(rep: _reps[i], i: i, total: _reps.length, ctrl: _ctrl, barColor: widget.primary),
                const SizedBox(height: 16),
                _TeamProgressBar(t: _ctrl.value, pct: teamPct, color: widget.primary),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(children: const [
      SizedBox(width: 28),
      Expanded(flex: 2, child: Text('Rep', style: TextStyle(fontSize: 12, color: Color(0xFF475569)))),
      Expanded(child: Text('Progress', style: TextStyle(fontSize: 12, color: Color(0xFF475569)))),
      SizedBox(width: 60, child: Text('%', textAlign: TextAlign.right, style: TextStyle(fontSize: 12, color: Color(0xFF475569)))),
    ]);
  }
}

class _RepRow extends StatelessWidget {
  const _RepRow({required this.rep, required this.i, required this.total, required this.ctrl, required this.barColor});
  final _Rep rep;
  final int i;
  final int total;
  final AnimationController ctrl;
  final Color barColor;
  @override
  Widget build(BuildContext context) {
    final pct = (rep.achieved / rep.quota).clamp(0.0, 1.2);
    final t = CurvedAnimation(parent: ctrl, curve: Interval(i * 0.10, math.min(1, 0.10 + i * 0.10 + 0.60), curve: Curves.easeOut)).value;
    final fill = (pct * t).clamp(0.0, pct);
    final bg = const Color(0xFFE2E8F0);
    final topIcon = rep.top ? '🥇 ' : '';
    final tooltip = '${rep.name}: ${(pct * 100).toStringAsFixed(0)}% of quota';
    return Tooltip(
      message: tooltip,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(children: [
          SizedBox(width: 28, child: Text(rep.top ? '🏆' : '', textAlign: TextAlign.center)),
          Expanded(flex: 2, child: Text('$topIcon${rep.name}', style: const TextStyle(color: Color(0xFF0f172a)))),
          Expanded(
            child: Container(
              height: 12,
              decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: (fill / 1.2).clamp(0.0, 1.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: barColor,
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: [if (rep.top) BoxShadow(color: barColor.withValues(alpha: 0.35), blurRadius: 10, spreadRadius: 1)],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 60,
            child: Text('${(pct * 100).toStringAsFixed(0)}%', textAlign: TextAlign.right, style: const TextStyle(color: Color(0xFF0f172a))),
          ),
        ]),
      ),
    );
  }
}

class _TeamProgressBar extends StatelessWidget {
  const _TeamProgressBar({required this.t, required this.pct, required this.color});
  final double t;
  final double pct;
  final Color color;
  @override
  Widget build(BuildContext context) {
    final bg = const Color(0xFFE2E8F0);
    final w = (pct * t).clamp(0.0, 1.0);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Team Progress', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF0f172a))),
      const SizedBox(height: 6),
      Container(
        height: 14,
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
        alignment: Alignment.centerLeft,
        child: FractionallySizedBox(
          widthFactor: w,
          child: Container(decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(999))),
        ),
      ),
      const SizedBox(height: 4),
      Text('${(pct * 100).toStringAsFixed(0)}% of team target', style: const TextStyle(fontSize: 12, color: Color(0xFF475569))),
    ]);
  }
}

class _Rep {
  const _Rep({required this.name, required this.quota, required this.achieved, this.top = false});
  final String name;
  final num quota;
  final num achieved;
  final bool top;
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
