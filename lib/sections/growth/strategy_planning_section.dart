import 'package:flutter/material.dart';

/// StrategyPlanningSection (simplified)
/// Provides only essential strategy planning info: title, focus chips, and a basic quarterly table.
class StrategyPlanningSection extends StatelessWidget {
	const StrategyPlanningSection({super.key, this.maxWidth = 1000, this.primaryColor = const Color(0xFF1f6feb)});

	final double maxWidth;
	final Color primaryColor;

	@override
	Widget build(BuildContext context) {
		final focusItems = _focusItems();
		final quarters = _quarters();
		return Padding(
			padding: const EdgeInsets.all(16),
			child: Center(
				child: ConstrainedBox(
					constraints: BoxConstraints(maxWidth: maxWidth),
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						mainAxisSize: MainAxisSize.min,
						children: [
							Row(children: const [
								Icon(Icons.explore, color: Color(0xFF0f172a)),
								SizedBox(width: 8),
								Text('Strategy Planning', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF0f172a))),
							]),
							const SizedBox(height: 6),
							const Text(
								'Quarterly clarity: align positioning, budget and experiments without heavy UI.',
								style: TextStyle(fontSize: 14, color: Color(0xFF475569)),
							),
							const SizedBox(height: 20),
							Wrap(
								spacing: 12,
								runSpacing: 12,
								children: [for (final f in focusItems) _FocusChip(item: f, color: primaryColor)],
							),
							const SizedBox(height: 28),
							const Text('Quarter Focus', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF0f172a))),
							const SizedBox(height: 12),
							_QuarterTable(rows: quarters, accent: primaryColor),
						],
					),
				),
			),
		);
	}

	List<_FocusItem> _focusItems() => const [
				_FocusItem(label: 'Positioning', desc: 'Clarify differentiator'),
				_FocusItem(label: 'Budget Split', desc: 'Allocate by ROI'),
				_FocusItem(label: 'Channel Mix', desc: 'Pick 2-3 primary'),
				_FocusItem(label: 'Experiments', desc: 'Rank & schedule'),
				_FocusItem(label: 'KPIs', desc: 'Define success'),
			];

	List<_QuarterRow> _quarters() => const [
				_QuarterRow(q: 'Q1', theme: 'Foundation', focus: 'Positioning + ICP', metric: 'Message test'),
				_QuarterRow(q: 'Q2', theme: 'Acquisition', focus: 'Channel ramp', metric: 'Lead velocity'),
				_QuarterRow(q: 'Q3', theme: 'Optimization', focus: 'Experiment cycles', metric: 'Conv. rate'),
				_QuarterRow(q: 'Q4', theme: 'Scale', focus: 'Double winners', metric: 'LTV/CAC'),
			];
}

class _FocusChip extends StatelessWidget {
	const _FocusChip({required this.item, required this.color});
	final _FocusItem item;
	final Color color;
	@override
	Widget build(BuildContext context) {
		return Tooltip(
			message: item.desc,
			child: Container(
				padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
				decoration: BoxDecoration(
					color: Colors.white,
					borderRadius: BorderRadius.circular(12),
					border: Border.all(color: color.withOpacity(0.5)),
					boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 8, offset: Offset(0, 4))],
				),
				child: Row(mainAxisSize: MainAxisSize.min, children: [
					Icon(Icons.check_circle_outline, size: 16, color: color),
					const SizedBox(width: 6),
					Text(item.label, style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF0f172a)))
				]),
			),
		);
	}
}

class _QuarterTable extends StatelessWidget {
	const _QuarterTable({required this.rows, required this.accent});
	final List<_QuarterRow> rows;
	final Color accent;
	@override
	Widget build(BuildContext context) {
		const headStyle = TextStyle(fontSize: 12, color: Color(0xFF475569));
		return ClipRRect(
			borderRadius: BorderRadius.circular(12),
			child: Container(
				decoration: BoxDecoration(color: Colors.white, border: Border.all(color: const Color(0xFFE2E8F0))),
				child: Column(children: [
					Container(
						padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
						decoration: BoxDecoration(color: accent.withOpacity(0.08)),
						child: Row(children: const [
							Expanded(child: Text('Quarter', style: headStyle)),
							Expanded(child: Text('Theme', style: headStyle)),
							Expanded(child: Text('Primary Focus', style: headStyle)),
							Expanded(child: Text('Key Metric', style: headStyle)),
						]),
					),
					for (final r in rows)
						Container(
							padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
							decoration: BoxDecoration(border: Border(top: BorderSide(color: const Color(0xFFE2E8F0).withOpacity(0.7)))),
							child: Row(children: [
								Expanded(child: Text(r.q, style: const TextStyle(color: Color(0xFF0f172a)))),
								Expanded(child: Text(r.theme, style: const TextStyle(color: Color(0xFF0f172a)))),
								Expanded(child: Text(r.focus, style: const TextStyle(color: Color(0xFF0f172a)))),
								Expanded(child: Text(r.metric, style: const TextStyle(color: Color(0xFF0f172a)))),
							]),
						),
				]),
			),
		);
	}
}

class _FocusItem {
	const _FocusItem({required this.label, required this.desc});
	final String label;
	final String desc;
}

class _QuarterRow {
	const _QuarterRow({required this.q, required this.theme, required this.focus, required this.metric});
	final String q;
	final String theme;
	final String focus;
	final String metric;
}