import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/bubbled_box.dart';
import '../widgets/green_chat_bubbles_painter.dart';

class HrManagementHeroSection extends StatelessWidget {
  const HrManagementHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width >= 900;

    return Stack(
      children: [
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
        const Text('👥', style: TextStyle(fontSize: 28)),
        const SizedBox(height: 12),
        Text('Simplify People Operations', style: titleStyle),
        const SizedBox(height: 12),
        Text(
          'From attendance to payroll, streamline your HR in one place.',
          style: bodyStyle,
        ),
        const SizedBox(height: 16),
        const _FeaturePoint(text: 'Attendance & leave flows (geo, face, OTP options)'),
        const _FeaturePoint(text: 'Payroll with approvals'),
        const _FeaturePoint(text: 'Onboarding checklists & policies'),
        const _FeaturePoint(text: 'Monthly HR dashboards'),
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
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Let\'s streamline your HR!')),
              );
            },
            child: const Text('Streamline HR', style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ),
        const SizedBox(height: 12),
        const _BottomIconsRow(items: [
          (Icons.groups, 'Attendance'),
          (Icons.payments, 'Payroll'),
          (Icons.folder_shared, 'Onboarding'),
          (Icons.insights, 'Dashboards'),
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

class _RightMockup extends StatelessWidget {
  const _RightMockup();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = math.min(420.0, constraints.maxWidth * 0.7);
        return Align(
          alignment: Alignment.centerRight,
          child: Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(-0.02),
            alignment: Alignment.center,
            child: BubbledBox(
              borderRadius: 16,
              boxShadow: const [BoxShadow(color: Color(0x1A000000), blurRadius: 24, offset: Offset(0, 8))],
              borderColor: const Color(0xFFE5E7EB),
              child: SizedBox(height: height, child: const _HrPortalMock()),
            ),
          ),
        );
      },
    );
  }
}

class _HrPortalMock extends StatelessWidget {
  const _HrPortalMock();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(flex: 3, child: _AttendanceCalendar()),
        SizedBox(width: 12),
        Expanded(flex: 2, child: _RightStack()),
      ],
    );
  }
}

class _AttendanceCalendar extends StatelessWidget {
  const _AttendanceCalendar();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.calendar_today, size: 16, color: Colors.white),
            SizedBox(width: 6),
            Text('Attendance Calendar', style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
          ],
        ),
        const SizedBox(height: 8),
        Expanded(
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 35,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemBuilder: (context, i) {
              final present = i % 5 != 0;
              return Container(
                decoration: BoxDecoration(
                  color: present ? const Color(0xFFECFDF5) : const Color(0xFFFFF1F2),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _RightStack extends StatelessWidget {
  const _RightStack();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        _PayrollSummary(),
        SizedBox(height: 12),
        Expanded(child: _OnboardingChecklist()),
      ],
    );
  }
}

class _PayrollSummary extends StatelessWidget {
  const _PayrollSummary();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          const Icon(Icons.payments, color: Color(0xFF1D4ED8)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text('Payroll Summary', style: TextStyle(fontWeight: FontWeight.w700)),
                SizedBox(height: 4),
                Text('Approvals pending: 3', style: TextStyle(color: Color(0xFF334155), fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 14, color: Color(0xFF64748B)),
        ],
      ),
    );
  }
}

class _OnboardingChecklist extends StatelessWidget {
  const _OnboardingChecklist();
  @override
  Widget build(BuildContext context) {
    final items = const [
      ('Collect documents', true),
      ('IT access provisioned', false),
      ('Policy acknowledgement', true),
      ('Buddy assigned', false),
    ];
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.checklist, size: 16, color: Color(0xFF0F172A)),
              SizedBox(width: 6),
              Text('Onboarding Checklist', style: TextStyle(fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              itemCount: items.length,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (_, __) => const Divider(height: 12),
              itemBuilder: (context, i) {
                final (label, done) = items[i];
                return Row(
                  children: [
                    Icon(done ? Icons.check_circle : Icons.radio_button_unchecked,
                        color: done ? const Color(0xFF10B981) : const Color(0xFF94A3B8), size: 18),
                    const SizedBox(width: 8),
                    Expanded(child: Text(label, style: const TextStyle(color: Color(0xFF334155)))),
                  ],
                );
              },
            ),
          ),
        ],
      ),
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
