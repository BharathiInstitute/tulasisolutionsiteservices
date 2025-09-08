import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/bubbled_box.dart';
import '../widgets/green_chat_bubbles_painter.dart';

class InventorySystemHeroSection extends StatelessWidget {
  const InventorySystemHeroSection({super.key});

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
                        Expanded(flex: 6, child: _RightMockups()),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: const [
                        _RightMockups(),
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
        const Text('📦', style: TextStyle(fontSize: 28)),
        const SizedBox(height: 12),
        Text('Right Stock, Right Time', style: titleStyle),
        const SizedBox(height: 12),
        Text('Stay in control of your inventory from purchase to sales.', style: bodyStyle),
        const SizedBox(height: 16),
        const _FeaturePoint(text: 'Product master, variants, barcodes'),
        const _FeaturePoint(text: 'Purchase → GRN → Stock → Sales flows'),
        const _FeaturePoint(text: 'Low-stock alerts + expiry/batch (if needed)'),
        const _FeaturePoint(text: 'POS link & reports'),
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
                const SnackBar(content: Text('Inventory management coming right up!')),
              );
            },
            child: const Text('Manage Inventory', style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ),
        const SizedBox(height: 12),
        const _BottomIconsRow(items: [
          (Icons.qr_code_scanner, 'Barcodes'),
          (Icons.local_shipping, 'GRN'),
          (Icons.warning_amber_rounded, 'Low stock'),
          (Icons.point_of_sale, 'POS'),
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

class _RightMockups extends StatelessWidget {
  const _RightMockups();
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = math.min(440.0, constraints.maxWidth * 0.75);
        return Align(
          alignment: Alignment.centerRight,
          child: SizedBox(
            height: height,
            child: Row(
              children: const [
                Expanded(child: _InventoryDashboardCard()),
                SizedBox(width: 12),
                Expanded(child: _PosDeviceCard()),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _InventoryDashboardCard extends StatelessWidget {
  const _InventoryDashboardCard();
  @override
  Widget build(BuildContext context) {
    return Transform(
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.001)
        ..rotateY(-0.02),
      alignment: Alignment.center,
      child: BubbledBox(
        borderRadius: 16,
        boxShadow: const [BoxShadow(color: Color(0x1A000000), blurRadius: 24, offset: Offset(0, 8))],
        borderColor: const Color(0xFFE5E7EB),
        child: SizedBox(
          height: 440,
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.dashboard, size: 16, color: Colors.white),
                SizedBox(width: 6),
                Text('Inventory Dashboard', style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Row(
                children: const [
                  Expanded(flex: 3, child: _StockLevelsCard()),
                  SizedBox(width: 12),
                  Expanded(flex: 2, child: _LowStockAlertCard()),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const _SkuListCard(),
          ],
          ),
        ),
      ),
    );
  }
}

class _StockLevelsCard extends StatelessWidget {
  const _StockLevelsCard();
  @override
  Widget build(BuildContext context) {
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
          const Text('Stock by Category', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Expanded(
            child: CustomPaint(
              painter: _BarChartPainter(),
            ),
          ),
        ],
      ),
    );
  }
}

class _BarChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()..color = const Color(0xFFF8FAFC);
    canvas.drawRect(Offset.zero & size, bg);
    final bars = [60.0, 40.0, 80.0, 30.0, 55.0];
    final colors = [
      const Color(0xFF1D4ED8),
      const Color(0xFF10B981),
      const Color(0xFFF59E0B),
      const Color(0xFFEF4444),
      const Color(0xFF6366F1),
    ];
    final barWidth = size.width / (bars.length * 2);
    for (int i = 0; i < bars.length; i++) {
      final h = (bars[i] / 100.0) * size.height;
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(i * (barWidth * 2) + barWidth * 0.5, size.height - h, barWidth, h),
        const Radius.circular(6),
      );
      canvas.drawRRect(rect, Paint()..color = colors[i % colors.length]);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LowStockAlertCard extends StatelessWidget {
  const _LowStockAlertCard();
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7ED),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text('Low Stock Alerts', style: TextStyle(fontWeight: FontWeight.w600)),
          SizedBox(height: 8),
          _AlertRow(label: 'SKU-RED-XL', qty: 3),
          _AlertRow(label: 'SKU-GRN-S', qty: 5),
          _AlertRow(label: 'SKU-BLU-M', qty: 2),
        ],
      ),
    );
  }
}

class _AlertRow extends StatelessWidget {
  final String label;
  final int qty;
  const _AlertRow({required this.label, required this.qty});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: Color(0xFFF59E0B), size: 16),
          const SizedBox(width: 6),
          Expanded(child: Text(label, style: const TextStyle(color: Color(0xFF334155)))),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFFFFEDD5),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text('Qty $qty', style: const TextStyle(fontSize: 12, color: Color(0xFF9A3412))),
          ),
        ],
      ),
    );
  }
}

class _SkuListCard extends StatelessWidget {
  const _SkuListCard();
  @override
  Widget build(BuildContext context) {
    final rows = const [
      ('SKU-RED-XL', 'Red Tee XL', 24),
      ('SKU-GRN-S', 'Green Tee S', 8),
      ('SKU-BLU-M', 'Blue Tee M', 15),
    ];
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      padding: const EdgeInsets.all(12),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: rows.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final (sku, name, qty) = rows[i];
          return Container(
            width: 220,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFFAFAFA),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(sku, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(name, style: const TextStyle(color: Color(0xFF64748B), fontSize: 12)),
                const Spacer(),
                Row(
                  children: [
                    const Icon(Icons.inventory_2, size: 16, color: Color(0xFF0F172A)),
                    const SizedBox(width: 6),
                    Text('Qty $qty', style: const TextStyle(fontWeight: FontWeight.w600)),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _PosDeviceCard extends StatelessWidget {
  const _PosDeviceCard();
  @override
  Widget build(BuildContext context) {
    return Transform(
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.001)
        ..rotateY(0.02),
      alignment: Alignment.center,
      child: AspectRatio(
        aspectRatio: 9 / 16,
        child: BubbledBox(
          borderRadius: 24,
          boxShadow: const [BoxShadow(color: Color(0x1A000000), blurRadius: 24, offset: Offset(0, 8))],
          borderColor: const Color(0xFFE5E7EB),
          padding: const EdgeInsets.all(12),
          child: const _PosScreen(),
        ),
      ),
    );
  }
}

class _PosScreen extends StatelessWidget {
  const _PosScreen();
  @override
  Widget build(BuildContext context) {
    final items = const [
      ('Red Tee', 'SKU-RED-XL', '₹599'),
      ('Green Tee', 'SKU-GRN-S', '₹549'),
      ('Blue Tee', 'SKU-BLU-M', '₹579'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.point_of_sale, size: 16, color: Colors.white),
            SizedBox(width: 6),
            Text('POS', style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
          ],
        ),
        const SizedBox(height: 8),
        Expanded(
      child: ListView.separated(
            itemCount: items.length,
    separatorBuilder: (_, __) => Divider(height: 8, color: Colors.white.withValues(alpha: 0.12)),
            itemBuilder: (context, i) {
              final (name, sku, price) = items[i];
              return Row(
                children: [
      const Icon(Icons.qr_code, size: 16, color: Colors.white70),
      const SizedBox(width: 6),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
        const SizedBox(height: 1),
        Text(name, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
        Text(sku, style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 12)),
                      ],
                    ),
                  ),
      Text(price, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Total', style: TextStyle(fontWeight: FontWeight.w600)),
              Text('₹1,727', style: TextStyle(fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ],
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
