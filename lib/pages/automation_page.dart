import 'package:flutter/material.dart';
import '../widgets/page_background.dart';
import '../widgets/responsive_nav_bar.dart';
import '../sections/automation/whatsapp_automation_hero_section.dart';
import '../sections/automation/email_automation_hero_section.dart';
import '../sections/automation/sms_automation_hero_section.dart';
// Updated to point to automation subfolder implementation
import '../sections/automation/customer_journey_hero_section.dart';
import 'branding_page.dart';
import 'marketing_page.dart';
import 'websites_page.dart';
import 'training_page.dart';
import 'growth_page.dart';
import 'software_page.dart';
import 'home_page.dart';

class AutomationPage extends StatefulWidget {
  const AutomationPage({super.key});

  @override
  State<AutomationPage> createState() => _AutomationPageState();
}

class _AutomationPageState extends State<AutomationPage> {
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
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const MarketingPage()),
      );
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
      // already here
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
                          WhatsAppAutomationHeroSection(),
                          SizedBox(height: 24),
                          EmailAutomationHeroSection(),
                          SizedBox(height: 24),
                          SmsAutomationHeroSection(),
                          SizedBox(height: 24),
                          CustomerJourneyHeroSection(),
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
