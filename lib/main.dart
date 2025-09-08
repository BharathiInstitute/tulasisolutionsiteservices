import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tulasi Solution Site Services',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
        scaffoldBackgroundColor: Colors.white,
        // Make scrollbars appear naturally (on scroll/hover) without forcing visibility
        scrollbarTheme: const ScrollbarThemeData(
          thickness: WidgetStatePropertyAll(10),
          radius: Radius.circular(8),
          thumbColor: WidgetStatePropertyAll(Color(0xFF94A3B8)),
          trackColor: WidgetStatePropertyAll(Color(0xFFE5E7EB)),
          trackBorderColor: WidgetStatePropertyAll(Color(0xFFCBD5E1)),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color(0xFF0F172A)),
        ),
      ),
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: {
          PointerDeviceKind.touch,
          PointerDeviceKind.mouse,
          PointerDeviceKind.trackpad,
          PointerDeviceKind.stylus,
          PointerDeviceKind.unknown,
        },
      ),
      home: const HomePage(),
    );
  }
}

const Map<String, dynamic> menuData = {
  "menu": [
    {
      "label": "Services",
      "children": [
        {
          "label": "Business Setup",
          "children": [
            {"label": "Business Category / Track"},
            {"label": "Business Manager / In-Charge"},
            {"label": "Business Pitch / USP"},
            {"label": "Business Onboarding"},
            {"label": "Business Analysis"},
            {"label": "Pain Points Identification"},
            {"label": "Goal Setting"}
          ]
        }
      ]
    }
  ]
};

