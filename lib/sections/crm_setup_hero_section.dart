import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/bubbled_box.dart';
import '../widgets/green_chat_bubbles_painter.dart';

class CrmSetupHeroSection extends StatelessWidget {
  const CrmSetupHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width >= 900;

    return Stack(
      children: [
  // Shared dark green chat-bubbles background for consistency
  Positioned.fill(child: CustomPaint(painter: GreenChatBubblesPainter())),
  Positioned.fill(child: Container(color: Colors.black.withValues(alpha: 0.10))),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
              child: isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: const [
                        Expanded(flex: 5, child: _LeftContent()),
                        SizedBox(width: 24),
                        Expanded(flex: 6, child: _RightMockup()),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: const [
                        // Mobile: dashboard stacked above text
                        _RightMockup(),
                        SizedBox(height: 24),
                        _LeftContent(),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LeftContent extends StatelessWidget {
  const _LeftContent();

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.w800,
          color: Colors.white,
          height: 1.15,
        );
    final bodyStyle = Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: Colors.white70,
          height: 1.5,
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Icon near headline
        const Text('📊', style: TextStyle(fontSize: 28)),
        const SizedBox(height: 12),
        Text('Track Every Lead to Closure', style: titleStyle),
        const SizedBox(height: 12),
        Text(
          'A full CRM system that keeps your sales pipeline transparent and on track.',
          style: bodyStyle,
        ),
        const SizedBox(height: 16),
        _FeaturePoint(
          text: 'Pipeline stages, deal reasons, tasks & reminders',
        ),
        _FeaturePoint(
          text: 'Role-based access + dashboards',
        ),
        _FeaturePoint(
          text: 'WhatsApp/Email/SMS integrations',
        ),
        _FeaturePoint(
          text: 'Playbooks (follow-up, lost-deal recovery)',
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 48,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0B63FF),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              elevation: 2,
              padding: const EdgeInsets.symmetric(horizontal: 20),
            ),
            onPressed: () {
              // Placeholder: integrate with contact/lead form route later
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('We\'ll help set up your CRM!')),
              );
            },
            child: const Text('Set Up CRM', style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ),
        const SizedBox(height: 12),
        const _BottomIconsRow(items: [
          (Icons.dashboard_customize, 'Pipelines'),
          (Icons.security, 'Roles'),
          (Icons.integration_instructions, 'Integrations'),
          (Icons.rule, 'Playbooks'),
        ]),
      ],
    );
  }
}

class _FeaturePoint extends StatelessWidget {
  final String text;
  const _FeaturePoint({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle, color: Color(0xFF0B63FF), size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Colors.white70, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _RightMockup extends StatefulWidget {
  const _RightMockup();

  @override
  State<_RightMockup> createState() => _RightMockupState();
}

class _RightMockupState extends State<_RightMockup> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 4))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final boardHeight = math.min(420.0, constraints.maxWidth * 0.7);
        return Align(
          alignment: Alignment.centerRight,
          child: BubbledBox(
            borderRadius: 16,
            boxShadow: const [BoxShadow(color: Color(0x1A000000), blurRadius: 24, offset: Offset(0, 8))],
            borderColor: const Color(0xFFE5E7EB),
            child: SizedBox(
              height: boardHeight,
              child: _KanbanBoard(controller: _controller),
            ),
          ),
        );
      },
    );
  }
}

class _KanbanBoard extends StatelessWidget {
  final AnimationController controller;
  const _KanbanBoard({required this.controller});

  @override
  Widget build(BuildContext context) {
    final columns = [
      ('New Lead', Colors.grey.shade200),
      ('Contacted', const Color(0xFFE0F2FE)),
      ('Proposal', const Color(0xFFEFF6FF)),
      ('Negotiation', const Color(0xFFFFF7ED)),
      ('Won Deal', const Color(0xFFECFDF5)),
    ];

    return Row(
      children: [
        for (var i = 0; i < columns.length; i++)
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: i == 0 ? 0 : 8, right: i == columns.length - 1 ? 0 : 8),
              child: _KanbanColumn(
                header: columns[i].$1,
                headerColor: columns[i].$2,
                controller: controller,
                columnIndex: i,
              ),
            ),
          ),
      ],
    );
  }
}

class _KanbanColumn extends StatelessWidget {
  final String header;
  final Color headerColor;
  final AnimationController controller;
  final int columnIndex;
  const _KanbanColumn({
    required this.header,
    required this.headerColor,
    required this.controller,
    required this.columnIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: headerColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            header,
            style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF0F172A)),
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: LayoutBuilder(builder: (context, c) {
            // Few sample cards per column
            final cards = [
              for (int k = 0; k < 3; k++) _DealCard(index: k, columnIndex: columnIndex, controller: controller),
            ];
            return ListView(
              physics: const NeverScrollableScrollPhysics(),
              children: cards,
            );
          }),
        ),
      ],
    );
  }
}

class _DealCard extends StatelessWidget {
  final int index;
  final int columnIndex;
  final AnimationController controller;
  const _DealCard({required this.index, required this.columnIndex, required this.controller});

  @override
  Widget build(BuildContext context) {
    final anim = Tween(begin: -2.0, end: 2.0).animate(
      CurvedAnimation(parent: controller, curve: Interval(0.2 * (index + 1), 1.0, curve: Curves.easeInOut)),
    );
    final hue = (columnIndex * 40 + index * 25) % 360;
    final stripe = HSLColor.fromAHSL(1.0, hue.toDouble(), 0.7, 0.55).toColor();

    return AnimatedBuilder(
      animation: anim,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, anim.value),
          child: Transform.rotate(
            angle: (index == 1) ? 0.0025 : (index == 2 ? -0.003 : 0.0),
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 6)),
                ],
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 6,
                    height: 38,
                    decoration: BoxDecoration(
                      color: stripe,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Deal #${columnIndex + 1}${index + 1}',
                            style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF111827))),
                        const SizedBox(height: 4),
                        Text('Potential: ₹${(index + 1) * (columnIndex + 1)}0,000',
                            style: const TextStyle(color: Color(0xFF6B7280), fontSize: 12)),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      },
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
