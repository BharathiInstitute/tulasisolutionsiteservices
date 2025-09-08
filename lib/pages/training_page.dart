import 'package:flutter/material.dart';
import '../widgets/page_background.dart';
import '../widgets/responsive_nav_bar.dart';
import 'branding_page.dart';
import 'marketing_page.dart';
import 'websites_page.dart';
import 'software_page.dart';
import 'automation_page.dart';
import 'growth_page.dart';
import 'home_page.dart';
import '../sections/training/crm_training_section.dart';
import '../sections/training/lead_management_section.dart';
import '../sections/training/follow_up_process_section.dart';
import '../sections/training/deal_closings_section.dart';

class TrainingPage extends StatefulWidget {
  const TrainingPage({super.key});

  @override
  State<TrainingPage> createState() => _TrainingPageState();
}

class _TrainingPageState extends State<TrainingPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onNavSelect(int index, String label) {
    if (label == 'Business Setup' || index == 0) {
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const HomePage()));
      return;
    }
    if (label == 'Branding' || index == 1) {
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const BrandingPage()));
      return;
    }
    if (label == 'Marketing' || index == 2) {
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const MarketingPage()));
      return;
    }
    if (label == 'Websites' || index == 3) {
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const WebsitesPage()));
      return;
    }
    if (label == 'Software' || index == 4) {
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const SoftwarePage()));
      return;
    }
    if (label == 'Automation' || index == 5) {
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const AutomationPage()));
      return;
    }
    if (label == 'Training' || index == 6) {
      // already here
      return;
    }
    if (label == 'Growth' || index == 7) {
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const GrowthPage()));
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
                child: Scrollbar(
                  controller: _scrollController,
                  interactive: true,
                  thumbVisibility: true,
                  trackVisibility: true,
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: DefaultTextStyle.merge(
                      style: const TextStyle(color: Colors.white),
                      child: IconTheme(
                        data: const IconThemeData(color: Colors.white70),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Scrollbar(
                                thumbVisibility: true,
                                trackVisibility: true,
                                interactive: true,
                                child: CrmTrainingSection(
                                  onBookDemoTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text('Book a Demo'),
                                        content: const Text('Thanks for your interest! A booking form will be added here.'),
                                        actions: [
                                          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close')),
                                        ],
                                      ),
                                    );
                                  },
                                  onSeeSampleTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text('Training Sample'),
                                        content: const Text('A sample training preview will appear here.'),
                                        actions: [
                                          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close')),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 24),
                              Scrollbar(
                                thumbVisibility: true,
                                trackVisibility: true,
                                interactive: true,
                                child: const LeadManagementSection(),
                              ),
                              const SizedBox(height: 24),
                              Scrollbar(
                                thumbVisibility: true,
                                trackVisibility: true,
                                interactive: true,
                                child: const FollowUpProcessSection(),
                              ),
                              const SizedBox(height: 24),
                              Scrollbar(
                                thumbVisibility: true,
                                trackVisibility: true,
                                interactive: true,
                                child: const DealClosingsSection(),
                              ),
                            ],
                          ),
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
