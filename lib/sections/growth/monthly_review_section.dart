import 'package:flutter/material.dart';

/// MonthlyReviewSection (simplified) - metrics + wins/issues/next only.
class MonthlyReviewSection extends StatelessWidget {
	const MonthlyReviewSection({super.key, this.maxWidth = 900});
	final double maxWidth;
	@override
	Widget build(BuildContext context) {
		return Padding(
			padding: const EdgeInsets.all(16),
			child: Center(
				child: ConstrainedBox(
					constraints: BoxConstraints(maxWidth: maxWidth),
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						mainAxisSize: MainAxisSize.min,
						children: const [
							_Header(),
							SizedBox(height: 20),
							_MetricStrip(),
							SizedBox(height: 28),
							_ReviewLists(),
						],
					),
				),
			),
		);
	}
}

class _Header extends StatelessWidget {
	const _Header();
	@override
	Widget build(BuildContext context) => Row(children: const [
				Icon(Icons.assessment, color: Color(0xFF0f172a)),
				SizedBox(width: 8),
				Text('Monthly Review', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF0f172a))),
			]);
}

class _MetricStrip extends StatelessWidget {
	const _MetricStrip();
	static const _items = [
		_MetricItem('Traffic', '13.2k', '+15%'),
		_MetricItem('Leads', '220', '+8%'),
		_MetricItem('Sales', '75', '+12%'),
		_MetricItem('CAC', '310', '-6%'),
	];
	@override
	Widget build(BuildContext context) => LayoutBuilder(builder: (c, cons) {
				final horizontal = cons.maxWidth > 620;
				final cards = _items.map((m) => _MetricCard(m)).toList();
				if (horizontal) {
					return Row(children: [
						for (int i = 0; i < cards.length; i++) ...[
							Expanded(child: cards[i]),
							if (i != cards.length - 1) const SizedBox(width: 14),
						]
					]);
				}
				return Column(children: [
					for (int i = 0; i < cards.length; i++) ...[
						cards[i],
						if (i != cards.length - 1) const SizedBox(height: 14),
					]
				]);
			});
}

class _MetricCard extends StatelessWidget {
	const _MetricCard(this.item);
	final _MetricItem item;
	@override
	Widget build(BuildContext context) {
		final neg = item.delta.startsWith('-');
		final color = neg ? const Color(0xFFdc2626) : const Color(0xFF16a34a);
		return Container(
			padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
			decoration: BoxDecoration(
				color: Colors.white,
				borderRadius: BorderRadius.circular(16),
				border: Border.all(color: const Color(0xFFE2E8F0)),
				boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 10, offset: Offset(0, 4))],
			),
			child: Row(children: [
				Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
					Text(item.label, style: const TextStyle(fontSize: 12, color: Color(0xFF475569))),
					const SizedBox(height: 6),
					Text(item.value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF0f172a))),
				])),
				Row(children: [
					Icon(neg ? Icons.arrow_downward : Icons.arrow_upward, size: 14, color: color),
					const SizedBox(width: 2),
					Text(item.delta.replaceAll('-', ''), style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 13)),
				]),
			]),
		);
	}
}

class _ReviewLists extends StatelessWidget {
	const _ReviewLists();
	static const wins = [
		'Improved landing page conversion (+9%)',
		'Email nurture 1 launched',
		'Organic blog posts +3 rankings',
	];
	static const issues = [
		'Ad CTR dipped on retargeting set',
		'Sales follow-up delay (avg 18h)',
	];
	static const next = [
		'Refresh ad creatives (A/B set)',
		'Automate lead routing to cut response time',
		'Double down on top 3 converting blog topics',
	];
	@override
	Widget build(BuildContext context) => Wrap(
				spacing: 24,
				runSpacing: 24,
				children: const [
					_ListCard('Wins', wins, Icons.check_circle_outline, Color(0xFF16a34a)),
					_ListCard('Issues', issues, Icons.error_outline, Color(0xFFdc2626)),
					_ListCard('Next Month', next, Icons.arrow_forward, Color(0xFF1f6feb)),
				],
			);
}

class _ListCard extends StatelessWidget {
	const _ListCard(this.title, this.items, this.icon, this.color);
	final String title;
	final List<String> items;
	final IconData icon;
	final Color color;
	@override
	Widget build(BuildContext context) => ConstrainedBox(
				constraints: const BoxConstraints(maxWidth: 320),
				child: Container(
					padding: const EdgeInsets.all(16),
					decoration: BoxDecoration(
						color: Colors.white,
						borderRadius: BorderRadius.circular(16),
						border: Border.all(color: const Color(0xFFE2E8F0)),
						boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 8, offset: Offset(0, 4))],
					),
					child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
						Row(children: [Icon(icon, size: 18, color: color), const SizedBox(width: 6), Text(title, style: const TextStyle(fontWeight: FontWeight.w700))]),
						const SizedBox(height: 10),
						for (int i = 0; i < items.length; i++) ...[
							Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
								const Text('• ', style: TextStyle(height: 1.3)),
								Expanded(child: Text(items[i], style: const TextStyle(height: 1.3))),
							]),
							if (i != items.length - 1) const SizedBox(height: 6),
						],
					]),
				),
			);
}

class _MetricItem {
	const _MetricItem(this.label, this.value, this.delta);
	final String label;
	final String value;
	final String delta;
}