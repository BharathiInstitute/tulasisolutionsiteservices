import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DealClosingsSection extends StatelessWidget {
  const DealClosingsSection({super.key, this.maxWidth = 1200, this.primaryColor = const Color(0xFF1f6feb)});

  final double maxWidth;
  final Color primaryColor;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 900;
        final content = _SectionContent(isDesktop: isDesktop, primary: primaryColor, maxWidth: maxWidth);
        // Section entrance fade + slide-up
        return TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeOutCubic,
          tween: Tween(begin: 30, end: 0),
          builder: (context, dy, child) => Opacity(
            opacity: (30 - dy) / 30,
            child: Transform.translate(offset: Offset(0, dy), child: child),
          ),
          child: _BackgroundWrapper(maxWidth: maxWidth, child: content),
        );
      },
    );
  }
}

class _BackgroundWrapper extends StatelessWidget {
  const _BackgroundWrapper({required this.child, required this.maxWidth});
  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 28),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(0),
        child: Stack(
          children: [
            // Background meeting photo
            Positioned.fill(
              child: Image.asset(
                'assets/images/deal_closing_bg.jpg',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: const Color(0xFF0F172A)),
              ),
            ),
            // Dark overlay for readability
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [const Color(0xFF0F172A).withValues(alpha: 0.85), const Color(0xFF0F172A).withValues(alpha: 0.75)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
            Center(child: ConstrainedBox(constraints: BoxConstraints(maxWidth: maxWidth), child: child)),
          ],
        ),
      ),
    );
  }
}

class _SectionContent extends StatelessWidget {
  const _SectionContent({required this.isDesktop, required this.primary, required this.maxWidth});
  final bool isDesktop;
  final Color primary;
  final double maxWidth;
  @override
  Widget build(BuildContext context) {
    final left = DealClosingsTextColumn(primary: primary, isDesktop: isDesktop);
    final right = DealFlowVisual(primary: primary);
    return DefaultTextStyle(
      style: const TextStyle(color: Colors.white),
      child: IconTheme(
        data: const IconThemeData(color: Colors.white70),
        child: isDesktop
            ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: left), const SizedBox(width: 28), Expanded(child: right)])
            : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [left, const SizedBox(height: 20), right]),
      ),
    );
  }
}

class DealClosingsTextColumn extends StatelessWidget {
  const DealClosingsTextColumn({super.key, required this.primary, required this.isDesktop});
  final Color primary;
  final bool isDesktop;
  @override
  Widget build(BuildContext context) {
    final headlineSize = isDesktop ? 34.0 : 28.0;
    final sub = const TextStyle(fontSize: 16, color: Color(0xFFD1D5DB));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.handshake, color: Colors.white70),
            const SizedBox(width: 8),
            Text('Win More Deals, Faster', style: TextStyle(fontSize: headlineSize, fontWeight: FontWeight.w800, color: Colors.white)),
          ],
        ),
        const SizedBox(height: 10),
        Text('Equip your team with closing tactics and ready-to-use templates.', style: sub),
        const SizedBox(height: 18),
        _FeatureList(primary: primary),
        const SizedBox(height: 18),
        _PrimaryCta(
          label: 'Start Closing Faster →',
          color: primary,
          onPressed: () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                backgroundColor: const Color(0xFF0F172A),
                title: const Text('Coming soon', style: TextStyle(color: Colors.white)),
                content: const Text('We\'ll help you close faster. Booking flow coming soon.', style: TextStyle(color: Color(0xFFD1D5DB))),
                actions: [
                  TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close')),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _FeatureList extends StatelessWidget {
  const _FeatureList({required this.primary});
  final Color primary;
  @override
  Widget build(BuildContext context) {
    final items = const [
      (svg: 'assets/icons/urgency.svg', fallback: Icons.timer_outlined, title: 'Offer framing + urgency tactics', detail: 'Boost conversions with structured closing methods.', alt: 'Urgency tactics icon'),
      (svg: 'assets/icons/templates.svg', fallback: Icons.description_outlined, title: 'Proposal/estimate templates', detail: 'Ready-to-use, professional templates for faster turnaround.', alt: 'Templates icon'),
      (svg: 'assets/icons/invoice.svg', fallback: Icons.request_quote_outlined, title: 'Sign-off, invoice & handover flow', detail: 'From agreement to delivery, simplified.', alt: 'Invoice and handover icon'),
    ];

    return Column(
      children: [
        for (final it in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _FeatureCard(
              primary: primary,
              svg: it.svg,
              fallback: it.fallback,
              title: it.title,
              detail: it.detail,
              semanticsLabel: it.alt,
            ),
          ),
      ],
    );
  }
}

class _FeatureCard extends StatefulWidget {
  const _FeatureCard({required this.primary, required this.svg, required this.fallback, required this.title, required this.detail, required this.semanticsLabel});
  final Color primary;
  final String svg;
  final IconData fallback;
  final String title;
  final String detail;
  final String semanticsLabel;
  @override
  State<_FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<_FeatureCard> {
  bool _hover = false;
  bool _expanded = false;
  void _toggle() => setState(() => _expanded = !_expanded);

  @override
  Widget build(BuildContext context) {
    final base = Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
        boxShadow: [if (_hover) BoxShadow(color: widget.primary.withValues(alpha: 0.25), blurRadius: 18, spreadRadius: 1)],
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _IconOrSvg(path: widget.svg, fallback: widget.fallback, color: widget.primary, semanticsLabel: widget.semanticsLabel),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(widget.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
              AnimatedCrossFade(
                firstChild: const SizedBox(height: 0),
                secondChild: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(widget.detail, style: const TextStyle(fontSize: 14, color: Color(0xFFD1D5DB))),
                ),
                crossFadeState: _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                duration: const Duration(milliseconds: 220),
              ),
            ]),
          ),
          Icon(_expanded ? Icons.expand_less : Icons.expand_more, color: Colors.white70),
        ],
      ),
    );

    final lifted = AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      transform: Matrix4.identity()..scale(_hover ? 1.03 : 1.0),
      child: base,
    );

    return Semantics(
      label: widget.title,
      button: true,
      child: FocusableActionDetector(
        onShowHoverHighlight: (v) => setState(() => _hover = v),
        shortcuts: <LogicalKeySet, Intent>{
          LogicalKeySet(LogicalKeyboardKey.enter): ActivateIntent(),
          LogicalKeySet(LogicalKeyboardKey.space): ActivateIntent(),
        },
        actions: <Type, Action<Intent>>{
          ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (i) { _toggle(); return null; }),
        },
        child: MouseRegion(cursor: SystemMouseCursors.click, child: InkWell(onTap: _toggle, borderRadius: BorderRadius.circular(12), child: lifted)),
      ),
    );
  }
}

class DealFlowVisual extends StatefulWidget {
  const DealFlowVisual({super.key, required this.primary});
  final Color primary;
  @override
  State<DealFlowVisual> createState() => _DealFlowVisualState();
}

class _DealFlowVisualState extends State<DealFlowVisual> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600))..forward();
  }
  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final stages = [
      _Stage(svg: 'assets/icons/contract.svg', fallback: Icons.description_outlined, label: 'Contract signed'),
      _Stage(svg: 'assets/icons/invoice.svg', fallback: Icons.request_quote_outlined, label: 'Invoice issued'),
      _Stage(svg: 'assets/icons/payment.svg', fallback: Icons.payments_outlined, label: 'Payment received'),
      _Stage(svg: 'assets/icons/handover.svg', fallback: Icons.inventory_2_outlined, label: 'Handover complete'),
    ];

    return Semantics(
      label: 'Deal closing flow from contract to handover',
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
        ),
        child: AnimatedBuilder(
          animation: _ctrl,
          builder: (context, _) {
            return LayoutBuilder(
              builder: (context, c) {
                final isWide = c.maxWidth > 520;
                final children = <Widget>[];
                for (int i = 0; i < stages.length; i++) {
                  final t = _interval(_ctrl.value, i);
                  children.add(_PulseStep(stage: stages[i], color: widget.primary, t: t));
                  if (i != stages.length - 1) {
                    children.add(_FlowArrow(t: t, color: widget.primary, horizontal: isWide));
                  }
                }
                return isWide
                    ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: children)
                    : Column(mainAxisSize: MainAxisSize.min, children: children);
              },
            );
          },
        ),
      ),
    );
  }

  double _interval(double v, int i) {
    final start = (i * 0.18).clamp(0.0, 1.0);
    final end = (start + 0.45).clamp(0.0, 1.0);
    if (v <= start) return 0;
    if (v >= end) return 1;
    return (v - start) / (end - start);
  }
}

class _FlowArrow extends StatelessWidget {
  const _FlowArrow({required this.t, required this.color, required this.horizontal});
  final double t;
  final Color color;
  final bool horizontal;
  @override
  Widget build(BuildContext context) {
    final len = 120.0;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontal ? 8 : 0, vertical: horizontal ? 0 : 8),
      child: SizedBox(
        width: horizontal ? len : 16,
        height: horizontal ? 16 : len,
        child: Stack(
          children: [
            // Track
            Align(
              alignment: Alignment.center,
              child: Container(
                width: horizontal ? double.infinity : 4,
                height: horizontal ? 4 : double.infinity,
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(999)),
              ),
            ),
            // Progress
            Align(
              alignment: Alignment.centerLeft,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 120),
                curve: Curves.easeOut,
                width: horizontal ? len * t : 4,
                height: horizontal ? 4 : len * t,
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(999)),
              ),
            ),
            // Arrow head
            Positioned(
              left: horizontal ? (len * t) - 8 : null,
              top: horizontal ? 0 : (len * t) - 8,
              right: horizontal ? null : 0,
              child: Transform.rotate(
                angle: horizontal ? 0 : math.pi / 2,
                child: Icon(Icons.arrow_right_alt, color: color, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PulseStep extends StatelessWidget {
  const _PulseStep({required this.stage, required this.color, required this.t});
  final _Stage stage;
  final Color color;
  final double t;
  @override
  Widget build(BuildContext context) {
    final pulse = 1.0 + 0.05 * math.sin(t * math.pi);
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 180),
      opacity: t.clamp(0.0, 1.0),
      child: AnimatedScale(
        scale: pulse,
        duration: const Duration(milliseconds: 180),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(16), border: Border.all(color: color.withValues(alpha: 0.35)), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 14, offset: const Offset(0, 6))]),
              alignment: Alignment.center,
              child: _IconOrSvg(path: stage.svg, fallback: stage.fallback, color: Colors.white, semanticsLabel: '${stage.label} icon'),
            ),
            const SizedBox(height: 8),
            SizedBox(width: 120, child: Text(stage.label, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700))),
          ],
        ),
      ),
    );
  }
}

class _Stage {
  _Stage({required this.svg, required this.fallback, required this.label});
  final String svg;
  final IconData fallback;
  final String label;
}

class _IconOrSvg extends StatelessWidget {
  const _IconOrSvg({required this.path, required this.fallback, required this.color, required this.semanticsLabel});
  final String path;
  final IconData fallback;
  final Color color;
  final String semanticsLabel;
  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel,
      image: true,
      child: SvgPicture.asset(
        path,
        width: 24,
        height: 24,
        fit: BoxFit.contain,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        placeholderBuilder: (_) => Icon(fallback, color: color),
      ),
    );
  }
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
          ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (i) { widget.onPressed?.call(); return null; }),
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
                decoration: BoxDecoration(color: widget.color, borderRadius: BorderRadius.circular(12), boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 12, offset: Offset(0, 6))]),
                child: const Text('Start Closing Faster →', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
// End of file
