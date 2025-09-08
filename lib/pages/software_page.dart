import 'package:flutter/material.dart';
import '../widgets/page_background.dart';
import '../widgets/responsive_nav_bar.dart';
import 'branding_page.dart';
import 'marketing_page.dart';
import 'websites_page.dart';
import 'automation_page.dart';
import 'training_page.dart';
import 'growth_page.dart';
import '../sections/software/crm_setup_hero_section.dart';
import '../sections/software/hr_management_hero_section.dart';
import '../sections/software/accounts_management_hero_section.dart';
import '../sections/software/inventory_system_hero_section.dart';
import '../sections/software/customer_service_tools_hero_section.dart';
import 'home_page.dart';

class SoftwarePage extends StatefulWidget {
  const SoftwarePage({super.key});

  @override
  State<SoftwarePage> createState() => _SoftwarePageState();
}

class _SoftwarePageState extends State<SoftwarePage> {
  void _onNavSelect(int index, String label) {
    if (label == 'Business Setup' || index == 0) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HomePage()));
      return;
    }
    if (label == 'Branding' || index == 1) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const BrandingPage()));
      return;
    }
    if (label == 'Marketing' || index == 2) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MarketingPage()));
      return;
    }
    if (label == 'Websites' || index == 3) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const WebsitesPage()));
      return;
    }
    if (label == 'Software' || index == 4) {
      // already here
      return;
    }
    if (label == 'Automation' || index == 5) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AutomationPage()));
      return;
    }
    if (label == 'Training' || index == 6) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const TrainingPage()));
      return;
    }
    if (label == 'Growth' || index == 7) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const GrowthPage()));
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
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CrmSetupHeroSection(),
                        SizedBox(height: 24),
                        HrManagementHeroSection(),
                        SizedBox(height: 24),
                        AccountsManagementHeroSection(),
                        SizedBox(height: 24),
                        InventorySystemHeroSection(),
                        SizedBox(height: 24),
                        CustomerServiceToolsHeroSection(),
                      ],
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
