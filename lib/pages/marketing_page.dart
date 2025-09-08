import 'package:flutter/material.dart';
import '../widgets/page_background.dart';
import '../widgets/responsive_nav_bar.dart';
import '../sections/marketing/pamphlet_hero_section.dart';
import '../sections/marketing/hoardings_hero_section.dart';
import '../sections/marketing/reels_hero_section.dart';
import '../sections/marketing/promotional_videos_hero_section.dart';
import '../sections/marketing/gmb_hero_section.dart';
import '../sections/marketing/channel_growth_hero_section.dart';
import '../sections/marketing/whatsapp_marketing_hero_section.dart';
import '../sections/marketing/google_ads_hero_section.dart';
import 'branding_page.dart';
import 'websites_page.dart';
import 'automation_page.dart';
import 'software_page.dart';
import 'training_page.dart';
import 'growth_page.dart';
import 'home_page.dart';

class MarketingPage extends StatefulWidget {
  const MarketingPage({super.key});

  @override
  State<MarketingPage> createState() => _MarketingPageState();
}

class _MarketingPageState extends State<MarketingPage> {
  void _onNavSelect(int index, String label) {
    if (label == 'Business Setup' || index == 0) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
      return;
    }
    if (label == 'Branding' || index == 1) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const BrandingPage()),
      );
      return;
    }
    if (label == 'Marketing' || index == 2) {
      // already here; do nothing
      return;
    }
    if (label == 'Websites' || index == 3) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const WebsitesPage()),
      );
      return;
    }
    if (label == 'Software' || index == 4) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const SoftwarePage()),
      );
      return;
    }
    if (label == 'Automation' || index == 5) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const AutomationPage()),
      );
      return;
    }
    if (label == 'Training' || index == 6) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const TrainingPage()),
      );
      return;
    }
    if (label == 'Growth' || index == 7) {
      Navigator.of(context).push(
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
                        children: const [
                          PamphletHeroSection(),
                          SizedBox(height: 24),
                          HoardingsHeroSection(),
                          SizedBox(height: 24),
                          ReelsHeroSection(),
                          SizedBox(height: 24),
                          PromotionalVideosHeroSection(),
                          SizedBox(height: 24),
                          GmbHeroSection(),
                          SizedBox(height: 24),
                          ChannelGrowthHeroSection(),
                          SizedBox(height: 24),
                          WhatsAppMarketingHeroSection(),
                          SizedBox(height: 32),
                          GoogleAdsHeroSection(),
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

