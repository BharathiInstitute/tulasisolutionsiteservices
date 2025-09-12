import 'package:flutter/material.dart';
import '../widgets/page_background.dart';
// Header moved to separate file
import '../sections/home/home_header.dart';
import '../sections/home/business_track_premium_section.dart';
import '../sections/home/business_manager_section.dart';
import '../sections/home/business_pitch_section.dart';
import '../sections/home/business_onboarding_section.dart';
import '../sections/home/business_analysis_section.dart';
import '../sections/home/pain_points_section.dart';
import '../sections/home/goal_setting_section.dart';
// Removed GrowthPreviewSection import
// Page imports moved to header (home_header.dart) for navigation.

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: PageBackground(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const HomeHeader(),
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
