import 'package:flutter/material.dart';
// Fallback navigation imports (used when onItemSelected is not provided)
import '../pages/home_page.dart';
import '../pages/branding_page.dart';
import '../pages/marketing_page.dart';
import '../pages/websites_page.dart';
import '../pages/software_page.dart';
import '../pages/automation_page.dart';
import '../pages/training_page.dart';
import '../pages/growth_page.dart';

class ResponsiveNavBar extends StatefulWidget {
  const ResponsiveNavBar({
    super.key,
    this.onItemSelected,
    this.items = const [
      'Business Setup',
      'Branding',
      'Marketing',
      'Websites',
      'Software',
      'Automation',
      'Training',
  'Growth',
    ],
    this.title = 'Tulasi',
    this.breakpoint = 900,
    this.subItems,
  });

  final List<String> items;
  final void Function(int index, String label)? onItemSelected;
  final String title;
  final double breakpoint;
  // Optional mapping of parent item -> list of submenu labels
  final Map<String, List<String>>? subItems;

  @override
  State<ResponsiveNavBar> createState() => _ResponsiveNavBarState();
}

class _ResponsiveNavBarState extends State<ResponsiveNavBar>
    with SingleTickerProviderStateMixin {
  bool _menuOpen = false;
  late final AnimationController _controller;
  late final Animation<double> _expand;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
      reverseDuration: const Duration(milliseconds: 180),
    );
    _expand = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleMenu() {
    setState(() {
      _menuOpen = !_menuOpen;
      if (_menuOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= widget.breakpoint;
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      elevation: 0,
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(color: Color(0xFFE2E8F0), width: 1),
              ),
            ),
            child: Row(
              children: [
                _Brand(
                  title: widget.title,
                  onTap: () {
                    // Always navigate home when brand clicked
                    _navigateTo(context, 0, 'Business Setup');
                  },
                ),
                const Spacer(),
                if (isDesktop)
                  _DesktopMenu(
                    items: widget.items,
                    subItems: widget.subItems,
                    onTap: (i, label) {
                      if (widget.onItemSelected != null) {
                        widget.onItemSelected!(i, label);
                      } else {
                        _navigateTo(context, i, label);
                      }
                    },
                    onTapSub: (i, parent, sub) {
                      final combined = '$parent > $sub';
                      if (widget.onItemSelected != null) {
                        widget.onItemSelected!(i, combined);
                      } else {
                        _navigateTo(context, i, parent); // navigate based on parent
                      }
                    },
                    highlightColor: colorScheme.primary,
                  )
                else ...[
                  IconButton(
                    tooltip: _menuOpen ? 'Close menu' : 'Open menu',
                    icon: AnimatedIcon(
                      icon: AnimatedIcons.menu_close,
                      progress: _expand,
                      color: const Color(0xFF0F172A),
                    ),
                    onPressed: _toggleMenu,
                  ),
                ],
              ],
            ),
          ),
          if (!isDesktop)
            ClipRect(
              child: SizeTransition(
                sizeFactor: _expand,
                axisAlignment: -1.0,
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      bottom: BorderSide(color: Color(0xFFE2E8F0), width: 1),
                    ),
                  ),
                  child: _MobileMenu(
                    items: widget.items,
                    subItems: widget.subItems,
                    onTap: (i, label) {
                      if (widget.onItemSelected != null) {
                        widget.onItemSelected!(i, label);
                      } else {
                        _navigateTo(context, i, label);
                      }
                      _toggleMenu();
                    },
                    onTapSub: (i, parent, sub) {
                      final combined = '$parent > $sub';
                      if (widget.onItemSelected != null) {
                        widget.onItemSelected!(i, combined);
                      } else {
                        _navigateTo(context, i, parent);
                      }
                      _toggleMenu();
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // Central fallback navigation when no onItemSelected callback supplied.
  void _navigateTo(BuildContext context, int index, String label) {
    Widget page;
    switch (label) {
      case 'Business Setup':
        page = const HomePage();
        break;
      case 'Branding':
        page = const BrandingPage();
        break;
      case 'Marketing':
        page = const MarketingPage();
        break;
      case 'Websites':
        page = const WebsitesPage();
        break;
      case 'Software':
        page = const SoftwarePage();
        break;
      case 'Automation':
        page = const AutomationPage();
        break;
      case 'Training':
        page = const TrainingPage();
        break;
      case 'Growth':
        page = const GrowthPage();
        break;
      default:
        page = const HomePage();
    }
    // Use pushReplacement to keep stack shallow.
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => page),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand({required this.title, required this.onTap});
  final String title; final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      mouseCursor: SystemMouseCursors.click,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: const Color(0xFF2563EB),
                borderRadius: BorderRadius.circular(6),
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.auto_awesome, color: Colors.white, size: 16),
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
                color: Color(0xFF0F172A),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DesktopMenu extends StatelessWidget {
  const _DesktopMenu({
    required this.items,
    required this.subItems,
    required this.onTap,
    required this.onTapSub,
    required this.highlightColor,
  });

  final List<String> items;
  final Map<String, List<String>>? subItems;
  final void Function(int, String) onTap;
  final void Function(int, String, String) onTapSub;
  final Color highlightColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < items.length; i++)
          _buildDesktopItem(context, i),
      ],
    );
  }

  Widget _buildDesktopItem(BuildContext context, int i) {
    final label = items[i];
    final hasSub = (subItems != null) && (subItems![label]?.isNotEmpty == true);
    if (!hasSub) {
      return _HoverButton(
        label: label,
        onPressed: () => onTap(i, label),
        highlightColor: highlightColor,
  emphasize: label == 'Training' || label == 'Growth',
      );
    }

    final subs = subItems![label]!;
    return PopupMenuButton<String>(
      tooltip: label,
      position: PopupMenuPosition.under,
      offset: const Offset(0, 6),
      elevation: 6,
      onSelected: (value) => onTapSub(i, label, value),
      itemBuilder: (context) => [
        for (final s in subs)
          PopupMenuItem<String>(
            value: s,
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: Text(
                s,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF0F172A),
                ),
              ),
            ),
          ),
      ],
      child: _HoverButton(
        label: label,
        onPressed: () => onTap(i, label),
        highlightColor: highlightColor,
        emphasize: label == 'Training' || label == 'Growth',
      ),
    );
  }
}

class _HoverButton extends StatefulWidget {
  const _HoverButton({
    required this.label,
    required this.onPressed,
    required this.highlightColor,
    this.emphasize = false,
  });

  final String label;
  final VoidCallback onPressed;
  final Color highlightColor;
  // When true (for Training & Growth) show a subtle background + scale on hover.
  final bool emphasize;

  @override
  State<_HoverButton> createState() => _HoverButtonState();
}

class _HoverButtonState extends State<_HoverButton> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final textColor = _hovering
        ? widget.highlightColor
        : const Color(0xFF0F172A);
    final bgColor = _hovering && widget.emphasize
        ? widget.highlightColor.withOpacity(0.08)
        : Colors.transparent;
    final scale = _hovering && widget.emphasize ? 1.04 : 1.0;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOut,
        scale: scale,
        child: InkWell(
          mouseCursor: SystemMouseCursors.click,
            onTap: widget.onPressed,
            borderRadius: BorderRadius.circular(10),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOut,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: textColor,
                      letterSpacing: 0.2,
                    ),
                    child: Text(widget.label),
                  ),
                  const SizedBox(height: 6),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                    height: 2,
                    width: _hovering ? 24 : 0,
                    decoration: BoxDecoration(
                      color: widget.highlightColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),
        ),
      ),
    );
  }
}

class _MobileMenu extends StatelessWidget {
  const _MobileMenu({
    required this.items,
    required this.onTap,
    this.subItems,
    this.onTapSub,
  });
  final List<String> items;
  final void Function(int, String) onTap;
  final Map<String, List<String>>? subItems;
  final void Function(int, String, String)? onTapSub;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < items.length; i++)
          _buildMobileItem(context, i),
        // Add a tiny bottom space for nicer animation end.
        const SizedBox(height: 4),
      ],
    );
  }

  Widget _buildMobileItem(BuildContext context, int i) {
    final label = items[i];
    final hasSub = (subItems != null) && (subItems![label]?.isNotEmpty == true);
    if (!hasSub) {
      return InkWell(
        mouseCursor: SystemMouseCursors.click,
        onTap: () => onTap(i, label),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              const Icon(Icons.chevron_right, size: 18, color: Color(0xFF475569)),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xFF0F172A),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final subs = subItems![label]!;
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16),
          childrenPadding: const EdgeInsets.only(left: 8, right: 8, bottom: 8),
          title: Row(
            children: [
              const Icon(Icons.folder_open, size: 18, color: Color(0xFF475569)),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xFF0F172A),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          children: [
            for (final s in subs)
              InkWell(
                mouseCursor: SystemMouseCursors.click,
                onTap: () => onTapSub?.call(i, label, s),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(
                    children: [
                      const SizedBox(width: 24),
                      const Icon(Icons.chevron_right, size: 18, color: Color(0xFF94A3B8)),
                      const SizedBox(width: 8),
                      Text(
                        s,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF0F172A),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
