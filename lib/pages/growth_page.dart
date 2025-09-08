import 'package:flutter/material.dart';
import '../widgets/page_background.dart';
import '../widgets/responsive_nav_bar.dart';
import 'branding_page.dart';
import 'marketing_page.dart';
import 'websites_page.dart';
import 'software_page.dart';
import 'automation_page.dart';
import 'training_page.dart';
import 'home_page.dart';
import '../sections/growth/monthly_review_section.dart';
import '../sections/growth/strategy_planning_section.dart';
import '../sections/growth/sales_target_setting_section.dart';

class GrowthPage extends StatefulWidget {
  const GrowthPage({super.key});

  @override
  State<GrowthPage> createState() => _GrowthPageState();
}

class _GrowthPageState extends State<GrowthPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
  void _onNavSelect(int index, String label) {
    if (label == 'Business Setup' || index == 0) {
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const HomePage()));
      return;
    }
    if (label == 'Branding' || index == 1) {
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const BrandingPage()));
      return;
    }
    if (label == 'Marketing' || index == 2) {
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const MarketingPage()));
      return;
    }
    if (label == 'Websites' || index == 3) {
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const WebsitesPage()));
      return;
    }
    if (label == 'Software' || index == 4) {
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const SoftwarePage()));
      return;
    }
    if (label == 'Automation' || index == 5) {
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const AutomationPage()));
      return;
    }
    if (label == 'Training' || index == 6) {
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const TrainingPage()));
      return;
    }
    if (label == 'Growth' || index == 7) {
      // already here
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: PageBackground(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ResponsiveNavBar(title: 'Tulasi Site Services', onItemSelected: _onNavSelect),
              Expanded(
                child: Scrollbar(
                  controller: _scrollController,
                  interactive: true,
                  thumbVisibility: true,
                  trackVisibility: true,
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: LayoutBuilder(
                      builder: (ctx, c) => ConstrainedBox(
                        constraints: BoxConstraints(minHeight: c.maxHeight + 1),
                        child: DefaultTextStyle.merge(
                          style: const TextStyle(color: Colors.white),
                          child: IconTheme(
                            data: const IconThemeData(color: Colors.white70),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 24),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    // Before Change card
                                    Container(
                                      padding: const EdgeInsets.all(16),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.06),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: const [
                                          Text(
                                            'Before Change',
                                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white),
                                          ),
                                          SizedBox(height: 8),
                                          Text(
                                            'Current baseline: manual processes, inconsistent tracking, and ad-hoc follow-ups. Use this area to list pre-improvement metrics or notes.',
                                            style: TextStyle(fontSize: 14, color: Colors.white70),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // After Change (Back Changes) card
                                    Container(
                                      padding: const EdgeInsets.all(16),
                                      margin: const EdgeInsets.only(bottom: 18),
                                      decoration: BoxDecoration(
                                        color: Colors.green.withValues(alpha: 0.10),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: Colors.green.withValues(alpha: 0.18)),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: const [
                                          Text(
                                            'After Change',
                                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.green),
                                          ),
                                          SizedBox(height: 8),
                                          Text(
                                            'Improvements: automated tracking, regular reviews, and streamlined follow-ups. Use this area to highlight post-change results and new metrics.',
                                            style: TextStyle(fontSize: 14, color: Colors.green),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Embedded Monthly Review dashboard preview
                                    const _MonthlyPreviewDashboard(),
                                    const SizedBox(height: 18),
                                    Scrollbar(
                                      thumbVisibility: true,
                                      trackVisibility: true,
                                      interactive: true,
                                      child: MonthlyReviewSection(),
                                    ),
                                    const SizedBox(height: 24),
                                    Scrollbar(
                                      thumbVisibility: true,
                                      trackVisibility: true,
                                      interactive: true,
                                      child: StrategyPlanningSection(),
                                    ),
                                    const SizedBox(height: 24),
                                    Scrollbar(
                                      thumbVisibility: true,
                                      trackVisibility: true,
                                      interactive: true,
                                      child: SalesTargetSettingSection(),
                                    ),
                                  ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MonthlyPreviewDashboard extends StatelessWidget {
  const _MonthlyPreviewDashboard();

  @override
  Widget build(BuildContext context) {
    const brand = Color(0xFF2563EB); // Accent
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0B1220), Color(0xFF141B2D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.25), blurRadius: 18, offset: const Offset(0, 10)),
          BoxShadow(color: brand.withValues(alpha: 0.06), blurRadius: 30, spreadRadius: 1),
        ],
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Stack(
        children: [
          // Subtle gridlines background
          Positioned.fill(child: CustomPaint(painter: _GridBackground())),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              _PreviewHeader(),
              SizedBox(height: 16),
              _PreviewKpis(),
              SizedBox(height: 20),
              _PreviewMonthlySummary(),
              SizedBox(height: 20),
              _PreviewBudgetVsActual(),
              SizedBox(height: 20),
              _PreviewBeforeAfterKpi(),
            ],
          ),
        ],
      ),
    );
  }
}

class _PreviewHeader extends StatelessWidget {
  const _PreviewHeader();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.calendar_today, color: Colors.white70, size: 18),
            SizedBox(width: 8),
            Text('Monthly Review', style: TextStyle(color: Colors.white70, fontSize: 13)),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Progress You Can See',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 12),
        Text(
          'Every month, we track results and refine your strategy.',
          style: TextStyle(fontSize: 16, color: Colors.white.withValues(alpha: 0.8), fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}

class _PreviewKpis extends StatelessWidget {
  const _PreviewKpis();
  @override
  Widget build(BuildContext context) {
    final kpis = [
      {
        'icon': Icons.show_chart,
        'name': 'Traffic',
        'value': '13.2k',
        'trend': '+15%',
        'data': [8.0, 12.0, 10.0, 14.0, 18.0, 16.0, 20.0]
      },
      {
        'icon': Icons.people_alt,
        'name': 'Leads',
        'value': '220',
        'trend': '+8%',
        'data': [4.0, 6.0, 7.0, 9.0, 11.0, 10.0, 12.0]
      },
      {
        'icon': Icons.shopping_cart,
        'name': 'Sales',
        'value': '75',
        'trend': '+12%',
        'data': [2.0, 3.0, 5.0, 6.0, 7.0, 9.0, 10.0]
      },
      {
        'icon': Icons.pie_chart,
        'name': 'CAC/LTV',
        'value': '3.2',
        'trend': '-5%',
        'data': [6.0, 5.5, 5.2, 5.0, 4.8, 4.6, 4.5]
      },
    ];
    return SizedBox(
      height: 150,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: kpis.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (context, i) {
          final k = kpis[i];
          return _AnimatedIn(
            child: _KpiCardMini(
              icon: k['icon'] as IconData,
              name: k['name'] as String,
              value: k['value'] as String,
              trend: k['trend'] as String,
              data: (k['data'] as List<double>),
            ),
          );
        },
      ),
    );
  }
}

class _KpiCardMini extends StatelessWidget {
  const _KpiCardMini({
    required this.icon,
    required this.name,
    required this.value,
    required this.trend,
    required this.data,
  });

  final IconData icon;
  final String name;
  final String value;
  final String trend;
  final List<double> data;

  @override
  Widget build(BuildContext context) {
    final positive = trend.startsWith('+');
    final trendColor = positive ? Colors.greenAccent : Colors.redAccent;
    return Container(
      width: 180,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blueGrey.shade900, Colors.blueGrey.shade700],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 14, offset: const Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white, size: 22),
              const SizedBox(width: 6),
              Flexible(child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
            ],
          ),
          const Spacer(),
          _TinySparkBars(data: data, color: positive ? Colors.greenAccent : Colors.redAccent),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(width: 6),
              Icon(positive ? Icons.arrow_upward : Icons.arrow_downward, size: 16, color: trendColor),
              Text(trend.replaceAll('-', ''), style: TextStyle(color: trendColor, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }
}

class _TinySparkBars extends StatelessWidget {
  const _TinySparkBars({required this.data, required this.color});
  final List<double> data;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final maxVal = data.reduce((a, b) => a > b ? a : b);
    return SizedBox(
      height: 36,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (int i = 0; i < data.length; i++) ...[
            _AnimatedBar(height: 30 * (data[i] / maxVal), color: color.withValues(alpha: i == data.length - 1 ? 1.0 : 0.6)),
            if (i != data.length - 1) const SizedBox(width: 3),
          ]
        ],
      ),
    );
  }
}

class _AnimatedBar extends StatelessWidget {
  const _AnimatedBar({required this.height, required this.color});
  final double height;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: height),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, h, _) => Container(
        width: 8,
        height: h,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(3),
          boxShadow: [BoxShadow(color: color.withValues(alpha: 0.25), blurRadius: 4, offset: const Offset(0, 2))],
        ),
      ),
    );
  }
}

class _PreviewMonthlySummary extends StatelessWidget {
  const _PreviewMonthlySummary();
  @override
  Widget build(BuildContext context) {
    final items = [
      {'icon': Icons.check_circle, 'color': Colors.green, 'text': 'Win: Record traffic growth'},
      {'icon': Icons.warning, 'color': Colors.orange, 'text': 'Issue: Conversion dipped'},
      {'icon': Icons.edit_note, 'color': Colors.blue, 'text': 'Plan: Launch new campaign'},
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Monthly Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
        const SizedBox(height: 12),
        ...items.map((it) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(children: [
                Icon(it['icon'] as IconData, color: it['color'] as Color, size: 18),
                const SizedBox(width: 8),
                Flexible(child: Text(it['text'] as String, style: const TextStyle(color: Colors.white70))),
              ]),
            )),
      ],
    );
  }
}

class _PreviewBudgetVsActual extends StatelessWidget {
  const _PreviewBudgetVsActual();
  @override
  Widget build(BuildContext context) {
    const budget = 80.0;
    const actual = 110.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Budget vs Actual', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
        const SizedBox(height: 12),
        Row(
          children: const [
            _MiniBar(label: 'Budget', value: budget, color: Colors.grey),
            SizedBox(width: 16),
            _MiniBar(label: 'Actual', value: actual, color: Colors.blueAccent),
          ],
        ),
      ],
    );
  }
}

class _MiniBar extends StatelessWidget {
  final String label;
  final double value;
  final Color color;
  const _MiniBar({required this.label, required this.value, required this.color});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: value),
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeOutCubic,
          builder: (context, h, _) => Container(
            width: 32,
            height: h,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(6),
              boxShadow: [BoxShadow(color: color.withValues(alpha: 0.25), blurRadius: 6, offset: const Offset(0, 4))],
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}

class _PreviewBeforeAfterKpi extends StatelessWidget {
  const _PreviewBeforeAfterKpi();
  @override
  Widget build(BuildContext context) {
    const before = 90.0;
    const after = 120.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text('KPI Improvement (Before/After)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
        SizedBox(height: 12),
        Row(
          children: [
            _MiniBar(label: 'Before', value: before, color: Colors.redAccent),
            SizedBox(width: 16),
            _MiniBar(label: 'After', value: after, color: Colors.greenAccent),
          ],
        ),
      ],
    );
  }
}

class _AnimatedIn extends StatelessWidget {
  const _AnimatedIn({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
  const dy = 12.0;
  return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
      builder: (context, t, _) {
        return Opacity(
          opacity: t,
          child: Transform.translate(offset: Offset(0, (1 - t) * dy), child: child),
        );
      },
    );
  }
}

class _GridBackground extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.04)
      ..strokeWidth = 1;
    const step = 24.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
