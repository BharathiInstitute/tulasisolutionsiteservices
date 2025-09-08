import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/bubbled_box.dart';
import '../widgets/green_chat_bubbles_painter.dart';

class CustomerServiceToolsHeroSection extends StatelessWidget {
  const CustomerServiceToolsHeroSection({super.key});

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
        const Text('🎧', style: TextStyle(fontSize: 28)),
        const SizedBox(height: 12),
        Text('Faster Responses, Happier Customers', style: titleStyle),
        const SizedBox(height: 12),
        Text('Omnichannel support with SLAs, feedback, and analytics.', style: bodyStyle),
        const SizedBox(height: 16),
        const _FeaturePoint(text: 'Ticketing with SLAs & canned replies'),
        const _FeaturePoint(text: 'Omnichannel inbox (email/WhatsApp/social)'),
        const _FeaturePoint(text: 'Feedback & NPS collection'),
        const _FeaturePoint(text: 'Service KPIs & reports'),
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
                const SnackBar(content: Text('We\'ll optimize your customer support!')),
              );
            },
            child: const Text('Optimize Customer Support', style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ),
        const SizedBox(height: 12),
        const _BottomIconsRow(items: [
          (Icons.support_agent, 'Tickets'),
          (Icons.forum, 'Inbox'),
          (Icons.thumb_up_alt_outlined, 'Feedback'),
          (Icons.query_stats, 'KPIs'),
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
        final height = math.min(440.0, constraints.maxWidth * 0.75);
        return Align(
          alignment: Alignment.centerRight,
          child: BubbledBox(
            borderRadius: 16,
            boxShadow: const [BoxShadow(color: Color(0x1A000000), blurRadius: 24, offset: Offset(0, 8))],
            borderColor: const Color(0xFFE5E7EB),
            child: SizedBox(
              height: height,
              child: Row(
                children: const [
                  Expanded(flex: 3, child: _TicketInbox()),
                  SizedBox(width: 12),
                  Expanded(flex: 2, child: _ChatPanel()),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _TicketInbox extends StatelessWidget {
  const _TicketInbox();
  @override
  Widget build(BuildContext context) {
    final tickets = const [
      ('Payment not reflecting', 'High', 28),
      ('Cannot login', 'Medium', 52),
      ('Order delay', 'Low', 78),
      ('Refund request', 'High', 12),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.support_agent, size: 16, color: Colors.white),
            SizedBox(width: 6),
            Text('Active Tickets', style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
          ],
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ListView.separated(
            itemCount: tickets.length,
            separatorBuilder: (_, __) => const Divider(height: 12),
            itemBuilder: (context, i) {
              final (title, priority, sla) = tickets[i];
              final color = priority == 'High'
                  ? const Color(0xFFEF4444)
                  : priority == 'Medium'
                      ? const Color(0xFFF59E0B)
                      : const Color(0xFF10B981);
              return Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: color.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(priority, style: TextStyle(color: color, fontSize: 12)),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.timer, size: 14, color: Colors.white70),
                            const SizedBox(width: 4),
                            Text('SLA ${sla}m', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 90,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: sla / 100,
                        minHeight: 8,
                        color: color,
                        backgroundColor: const Color(0xFFE5E7EB),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ChatPanel extends StatelessWidget {
  const _ChatPanel();
  @override
  Widget build(BuildContext context) {
    final chats = const [
      ('WhatsApp', 'Order #123 shipped yet?', true),
      ('Email', 'I forgot my password.', false),
      ('Twitter', 'DM sent about return.', true),
    ];
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.forum, size: 16, color: Colors.white),
              SizedBox(width: 6),
              Text('Omnichannel Inbox', style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              itemCount: chats.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, i) {
                final (channel, message, incoming) = chats[i];
                final bubbleColor = incoming ? Colors.white : const Color(0xFFEFF6FF);
                final align = incoming ? Alignment.centerLeft : Alignment.centerRight;
        final icon = channel == 'WhatsApp'
          ? Icons.chat_bubble
                    : channel == 'Email'
                        ? Icons.email
                        : Icons.alternate_email;
                return Align(
                  alignment: align,
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 260),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: bubbleColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                      boxShadow: const [
                        BoxShadow(color: Color(0x0F000000), blurRadius: 10, offset: Offset(0, 4)),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icon, size: 14, color: const Color(0xFF64748B)),
                        const SizedBox(width: 6),
                        Flexible(child: Text(message, style: const TextStyle(color: Color(0xFF334155)))),
                      ],
                    ),
                  ),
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
