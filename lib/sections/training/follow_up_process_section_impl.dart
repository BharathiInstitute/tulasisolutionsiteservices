import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FollowUpProcessSection extends StatelessWidget {
  const FollowUpProcessSection({super.key, this.maxWidth = 1200, this.primaryColor = const Color(0xFF1f6feb)});
  final double maxWidth; final Color primaryColor;
  @override Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final isDesktop = constraints.maxWidth >= 900;
      final content = _SectionContent(isDesktop: isDesktop, primary: primaryColor);
      return TweenAnimationBuilder<double>(
        duration: const Duration(milliseconds: 400), curve: Curves.easeOut, tween: Tween(begin: 24, end: 0),
        builder: (context, dy, child) => Opacity(opacity: (24 - dy) / 24, child: Transform.translate(offset: Offset(0, dy), child: child)),
        child: _Background(child: Center(child: ConstrainedBox(constraints: BoxConstraints(maxWidth: maxWidth), child: content))),
      );
    });
  }
}

class _Background extends StatefulWidget { const _Background({required this.child}); final Widget child; @override State<_Background> createState() => _BackgroundState(); }
class _BackgroundState extends State<_Background> with SingleTickerProviderStateMixin { late final AnimationController _float; @override void initState() { super.initState(); _float = AnimationController(vsync: this, duration: const Duration(seconds: 6))..repeat(); } @override void dispose() { _float.dispose(); super.dispose(); } @override Widget build(BuildContext context) { return AnimatedBuilder(animation: _float, builder: (context, child) { final t = _float.value * 2 * math.pi; final y1 = math.sin(t) * 6; final y2 = math.cos(t) * 8; final y3 = math.sin(t + 1) * 5; return Container(width: double.infinity, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 28), decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF0f172a), Color(0xFF334155)])), child: Stack(children: [ Positioned(left: 24, top: 12 + y1, child: _Bubble(icon: Icons.notifications, size: 48)), Positioned(right: 24, top: 40 + y2, child: _Bubble(icon: Icons.chat_bubble, size: 56)), Positioned(left: 48, bottom: 16 + y3, child: _Bubble(icon: Icons.email, size: 52)), child!, ])); }); } }
class _Bubble extends StatelessWidget { const _Bubble({required this.icon, required this.size}); final IconData icon; final double size; @override Widget build(BuildContext context) => Icon(icon, size: size, color: Colors.white.withValues(alpha: 0.10)); }

class _SectionContent extends StatelessWidget { const _SectionContent({required this.isDesktop, required this.primary}); final bool isDesktop; final Color primary; @override Widget build(BuildContext context) { final left = FollowUpTextColumn(primary: primary, isDesktop: isDesktop); final right = FollowUpFunnelVisual(primary: primary); return DefaultTextStyle(style: const TextStyle(color: Colors.white), child: IconTheme(data: const IconThemeData(color: Colors.white70), child: isDesktop ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: left), const SizedBox(width: 28), Expanded(child: right)]): Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [left, const SizedBox(height: 20), right]))); } }

class FollowUpTextColumn extends StatelessWidget { const FollowUpTextColumn({super.key, required this.primary, required this.isDesktop}); final Color primary; final bool isDesktop; @override Widget build(BuildContext context) { final headlineSize = isDesktop ? 34.0 : 28.0; final sub = const TextStyle(fontSize: 16, color: Color(0xFFD1D5DB));
    // Internal scroll height target – taller on desktop for better balance
    final double listHeight = isDesktop ? 320 : 260;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Systemized Persistence', style: TextStyle(fontSize: headlineSize, fontWeight: FontWeight.w800, color: Colors.white)),
      const SizedBox(height: 10),
      Text('Never lose a lead — we build multi-channel follow-up flows.', style: sub),
      const SizedBox(height: 18),
      // Scrollable feature list area (adds an “inside the page” scrollbar)
      Semantics(
        label: 'Follow-up feature list scroll area',
        container: true,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            height: listHeight,
            child: Scrollbar(
              thumbVisibility: true,
              radius: const Radius.circular(8),
              interactive: true,
              thickness: 8,
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(right: 4, top: 4, bottom: 4),
                child: _FeatureList(primary: primary),
              ),
            ),
          ),
        ),
      ),
      const SizedBox(height: 18),
      _PrimaryCta(label: 'See Follow-up Demo →', color: primary),
      const SizedBox(height: 20),
      _FollowUpKpiStrip(primary: primary)
    ]); } }

class _FeatureList extends StatelessWidget { const _FeatureList({required this.primary}); final Color primary; @override Widget build(BuildContext context) { final items = const [ (icon: 'assets/icons/automation.svg', fallback: Icons.loop, title: 'Multi-channel map — WA, email, call, SMS', detail: 'Coordinate WhatsApp, email, calls and SMS in one flow.', alt: 'Multi-channel map icon'), (icon: 'assets/icons/email.svg', fallback: Icons.description_outlined, title: 'Templates & objection handling', detail: 'Pre-built scripts for faster closes.', alt: 'Templates icon'), (icon: 'assets/icons/phone.svg', fallback: Icons.autorenew, title: '“No reply” automation rules', detail: 'Automatic re-engagement triggers.', alt: 'Automation rules icon'), ]; return Column(children: [ for (final it in items) Padding(padding: const EdgeInsets.only(bottom: 10), child: FeatureItemCard(iconAsset: it.icon, fallbackIcon: it.fallback, title: it.title, detail: it.detail, primary: primary, semanticsLabel: it.alt)), ]); } }

class FeatureItemCard extends StatefulWidget { const FeatureItemCard({super.key, required this.iconAsset, required this.fallbackIcon, required this.title, required this.detail, required this.primary, required this.semanticsLabel}); final String iconAsset; final IconData fallbackIcon; final String title; final String detail; final Color primary; final String semanticsLabel; @override State<FeatureItemCard> createState() => _FeatureItemCardState(); }
class _FeatureItemCardState extends State<FeatureItemCard> {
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
        boxShadow: [
          if (_hover)
            BoxShadow(
              color: widget.primary.withValues(alpha: 0.25),
              blurRadius: 18,
              spreadRadius: 1,
            )
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _IconOrSvg(
            path: widget.iconAsset,
            fallback: widget.fallbackIcon,
            color: widget.primary,
            semanticsLabel: widget.semanticsLabel,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                AnimatedCrossFade(
                  firstChild: const SizedBox(height: 0),
                  secondChild: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      widget.detail,
                      style: const TextStyle(fontSize: 14, color: Color(0xFFD1D5DB)),
                    ),
                  ),
                  crossFadeState:
                      _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 220),
                ),
              ],
            ),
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
          ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (i) {
            _toggle();
            return null;
          }),
        },
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: InkWell(
            onTap: _toggle,
            borderRadius: BorderRadius.circular(12),
            child: lifted,
          ),
        ),
      ),
    );
  }
}

class FollowUpFunnelVisual extends StatefulWidget { const FollowUpFunnelVisual({super.key, required this.primary}); final Color primary; @override State<FollowUpFunnelVisual> createState() => _FollowUpFunnelVisualState(); }
class _FollowUpFunnelVisualState extends State<FollowUpFunnelVisual> with SingleTickerProviderStateMixin { late final AnimationController _ctrl; @override void initState() { super.initState(); _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))..forward(); } @override void dispose() { _ctrl.dispose(); super.dispose(); } @override Widget build(BuildContext context) { final stages = [ _Stage(icon: Icons.notifications, label: 'New Lead'), _Stage(svg: 'assets/icons/whatsapp.svg', fallback: Icons.chat_bubble_outline, label: 'WhatsApp'), _Stage(svg: 'assets/icons/email.svg', fallback: Icons.mail_outline, label: 'Email'), _Stage(svg: 'assets/icons/phone.svg', fallback: Icons.call_outlined, label: 'Call'), _Stage(svg: 'assets/icons/sms.svg', fallback: Icons.sms_outlined, label: 'SMS'), _Stage(icon: Icons.task_alt, label: 'Closed Deal'), ]; return Semantics(label: 'Follow-up funnel visual from new lead to closed deal', child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white.withValues(alpha: 0.15))), child: AnimatedBuilder(animation: _ctrl, builder: (context, _) { return Column(mainAxisSize: MainAxisSize.min, children: [ for (int i = 0; i < stages.length; i++) ...[ _PulseStage(stage: stages[i], primary: widget.primary, t: _interval(_ctrl.value, i, stages.length)), if (i != stages.length - 1) _Arrow(t: _interval(_ctrl.value, i, stages.length), color: widget.primary), ], ]); }))); }
  double _interval(double v, int i, int total) { final start = (i * 0.12).clamp(0.0, 1.0); final end = (start + 0.4).clamp(0.0, 1.0); if (v <= start) return 0; if (v >= end) return 1; return (v - start) / (end - start); }
}

class _Arrow extends StatelessWidget { const _Arrow({required this.t, required this.color}); final double t; final Color color; @override Widget build(BuildContext context) { return Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Align(alignment: Alignment.center, child: SizedBox(height: 16, width: 220, child: Stack(children: [ Container(height: 4, width: double.infinity, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(999))), Align(alignment: Alignment.centerLeft, child: AnimatedContainer(duration: const Duration(milliseconds: 120), curve: Curves.easeOut, height: 4, width: 220 * t, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(999))),), Positioned(left: (220 * t) - 6, top: 3, child: Transform.rotate(angle: 0, child: Icon(Icons.arrow_right_alt, color: color, size: 20))), ])))); } }
class _PulseStage extends StatelessWidget { const _PulseStage({required this.stage, required this.primary, required this.t}); final _Stage stage; final Color primary; final double t; @override Widget build(BuildContext context) { final pulse = 1.0 + 0.04 * math.sin(t * math.pi); return AnimatedOpacity(duration: const Duration(milliseconds: 180), opacity: t.clamp(0.0, 1.0), child: AnimatedScale(scale: pulse, duration: const Duration(milliseconds: 180), child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [ Container(width: 56, height: 56, decoration: BoxDecoration(color: primary.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(999), border: Border.all(color: primary.withValues(alpha: 0.35))), alignment: Alignment.center, child: _IconOrSvg(path: stage.svg, fallback: stage.fallback ?? stage.icon ?? Icons.circle_outlined, color: Colors.white, semanticsLabel: '${stage.label} icon')), const SizedBox(width: 12), SizedBox(width: 160, child: Text(stage.label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700))), ]))); } }
class _Stage { _Stage({this.icon, this.svg, required this.label, this.fallback}); final IconData? icon; final String? svg; final String label; final IconData? fallback; }
class _IconOrSvg extends StatelessWidget { const _IconOrSvg({required this.path, required this.fallback, required this.color, required this.semanticsLabel}); final String? path; final IconData fallback; final Color color; final String semanticsLabel; @override Widget build(BuildContext context) { if (path == null) { return Semantics(label: semanticsLabel, image: true, child: Icon(fallback, color: color)); } return Semantics(label: semanticsLabel, image: true, child: SvgPicture.asset(path!, width: 24, height: 24, fit: BoxFit.contain, colorFilter: ColorFilter.mode(color, BlendMode.srcIn), placeholderBuilder: (_) => Icon(fallback, color: color))); } }

class _PrimaryCta extends StatefulWidget { const _PrimaryCta({required this.label, required this.color}); final String label; final Color color; @override State<_PrimaryCta> createState() => _PrimaryCtaState(); }
class _PrimaryCtaState extends State<_PrimaryCta> {
  bool _down = false;
  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.label,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTapDown: (_) => setState(() => _down = true),
          onTapCancel: () => setState(() => _down = false),
            onTapUp: (_) => setState(() => _down = false),
          onTap: () {},
          child: AnimatedScale(
            scale: _down ? 0.98 : 1,
            duration: const Duration(milliseconds: 100),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              decoration: BoxDecoration(
                color: widget.color,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x33000000),
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: const Text(
                'See Follow-up Demo →',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FollowUpKpiStrip extends StatelessWidget { const _FollowUpKpiStrip({required this.primary}); final Color primary; @override Widget build(BuildContext context) { final isWide = MediaQuery.of(context).size.width >= 700; final items = const [_FollowKpi(label: 'Avg. Touches', value: '6', hint: 'Per lead in 14 days'), _FollowKpi(label: 'Re-Engagement', value: '+42%', hint: 'Responses after automation'), _FollowKpi(label: 'Missed Follow-ups', value: '-73%', hint: 'Reduction after system')]; final children = [for (final k in items) Expanded(child: _FollowUpKpiCard(kpi: k, primary: primary))]; return Semantics(label: 'Follow-up performance KPIs', child: Padding(padding: const EdgeInsets.only(top: 4), child: isWide ? Row(children: [for (int i = 0; i < children.length; i++) ...[children[i], if (i != children.length - 1) const SizedBox(width: 12)]]) : Column(children: [for (int i = 0; i < children.length; i++) ...[children[i], if (i != children.length - 1) const SizedBox(height: 12)]]))); } }
class _FollowKpi { const _FollowKpi({required this.label, required this.value, required this.hint}); final String label; final String value; final String hint; }
class _FollowUpKpiCard extends StatefulWidget { const _FollowUpKpiCard({required this.kpi, required this.primary}); final _FollowKpi kpi; final Color primary; @override State<_FollowUpKpiCard> createState() => _FollowUpKpiCardState(); }
class _FollowUpKpiCardState extends State<_FollowUpKpiCard> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 170),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
          boxShadow: [
            if (_hover)
              BoxShadow(
                color: widget.primary.withValues(alpha: 0.25),
                blurRadius: 20,
                spreadRadius: 1,
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.kpi.label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  widget.kpi.value,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: widget.primary,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    widget.kpi.hint,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFFCBD5E1),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
