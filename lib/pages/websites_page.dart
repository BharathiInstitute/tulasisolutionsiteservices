import 'package:flutter/material.dart';
import '../widgets/page_background.dart';
import '../widgets/responsive_nav_bar.dart';
import '../sections/websites/main_website_hero_section.dart';
import '../sections/websites/landing_pages_hero_section.dart';
import '../sections/websites/forms_lead_capture_hero_section.dart';
import 'branding_page.dart';
import 'marketing_page.dart';
import 'automation_page.dart';
import 'software_page.dart';
import 'training_page.dart';
import 'growth_page.dart';
import 'home_page.dart';

class WebsitesPage extends StatefulWidget {
  const WebsitesPage({super.key});

  @override
  State<WebsitesPage> createState() => _WebsitesPageState();
}

class _WebsitesPageState extends State<WebsitesPage> {
  void _onNavSelect(int index, String label) {
    if (label == 'Business Setup' || index == 0) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
      return;
    }
    if (label == 'Branding' || index == 1) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const BrandingPage()),
      );
      return;
    }
    if (label == 'Marketing' || index == 2) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MarketingPage()),
      );
      return;
    }
    if (label == 'Websites' || index == 3) {
      // already here
      return;
    }
    if (label == 'Software' || index == 4) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const SoftwarePage()),
      );
      return;
    }
    if (label == 'Automation' || index == 5) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const AutomationPage()),
        );
        return;
      }
      if (label == 'Training' || index == 6) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const TrainingPage()),
        );
        return;
      }
      if (label == 'Growth' || index == 7) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const GrowthPage()),
        );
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
              child: SingleChildScrollView(
                child: DefaultTextStyle.merge(
                  style: const TextStyle(color: Colors.white),
                  child: IconTheme(
                    data: const IconThemeData(color: Colors.white70),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Inline CTA link to Growth page with hand cursor
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                _InlineNavLink(
                                  label: 'Go to Training →',
                                  semantics: 'Go to Training services',
                                  onTap: () => Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(builder: (_) => const TrainingPage()),
                                  ),
                                ),
                                const SizedBox(width: 18),
                                _InlineNavLink(
                                  label: 'Go to Growth →',
                                  semantics: 'Go to Growth services',
                                  onTap: () => Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(builder: (_) => const GrowthPage()),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          const MainWebsiteHeroSection(),
                          const SizedBox(height: 24),
                          const LandingPagesHeroSection(),
                          const SizedBox(height: 24),
                          const FormsLeadCaptureHeroSection(),
                        ],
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

class _InlineNavLink extends StatefulWidget {
  const _InlineNavLink({required this.label, required this.onTap, required this.semantics});
  final String label;
  final VoidCallback onTap;
  final String semantics;
  @override
  State<_InlineNavLink> createState() => _InlineNavLinkState();
}

class _InlineNavLinkState extends State<_InlineNavLink> {
  bool _hover = false;
  bool _down = false;
  @override
  Widget build(BuildContext context) {
    final decoration = TextDecoration.underline;
    final color = Colors.white;
    return Semantics(
      button: true,
      label: widget.semantics,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTapDown: (_) => setState(() => _down = true),
          onTapCancel: () => setState(() => _down = false),
          onTapUp: (_) => setState(() => _down = false),
          onTap: widget.onTap,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 140),
            opacity: _down ? 0.7 : (_hover ? 0.85 : 1.0),
            child: Text(
              widget.label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w600,
                decoration: decoration,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
