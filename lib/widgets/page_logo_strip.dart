import 'package:flutter/material.dart';

class PageLogoItem {
  final IconData icon;
  final String label;
  final Color? color;
  const PageLogoItem({required this.icon, required this.label, this.color});
}

class PageLogoStrip extends StatelessWidget {
  const PageLogoStrip({super.key, required this.items, this.title});
  final List<PageLogoItem> items;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleWidget = title == null
        ? const SizedBox.shrink()
        : Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              title!,
              style: theme.textTheme.titleMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          titleWidget,
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              for (final it in items) _LogoPill(item: it),
            ],
          ),
        ],
      ),
    );
  }
}

class _LogoPill extends StatelessWidget {
  const _LogoPill({required this.item});
  final PageLogoItem item;

  @override
  Widget build(BuildContext context) {
    final iconColor = item.color ?? Colors.white;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white24),
          ),
          alignment: Alignment.center,
          child: Icon(item.icon, size: 22, color: iconColor.withValues(alpha: 0.9)),
        ),
        const SizedBox(height: 6),
        Text(
          item.label,
          style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
