import 'package:flutter/material.dart';
import '../widgets/page_background.dart';
import '../widgets/responsive_nav_bar.dart';
import '../sections/home/business_track_premium_section.dart';
import '../sections/home/business_manager_section.dart';
import '../sections/home/business_pitch_section.dart';
import '../sections/home/business_onboarding_section.dart';
import '../sections/home/business_analysis_section.dart';
import '../sections/home/pain_points_section.dart';
import '../sections/home/goal_setting_section.dart';
import 'branding_page.dart';
import 'marketing_page.dart';
import 'websites_page.dart';
import 'automation_page.dart';
import 'software_page.dart';
import 'training_page.dart';
import 'growth_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  void _onNavSelect(int index, String label) {
    if (label == 'Business Setup' || index == 0) {
      // already here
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
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        SizedBox(height: 12),
                        BusinessTrackPremiumSection(),
                        SizedBox(height: 24),
                        BusinessAnalysisSection(),
                        SizedBox(height: 24),
                        BusinessManagerSection(),
                        SizedBox(height: 24),
                        PainPointsSection(),
                        SizedBox(height: 24),
                        GoalSettingSection(),
                        SizedBox(height: 24),
                        BusinessPitchSection(),
                        SizedBox(height: 24),
                        BusinessOnboardingSection(),
                      ],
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
