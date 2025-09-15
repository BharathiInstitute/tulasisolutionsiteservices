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
        scrollbarTheme: const ScrollbarThemeData(
          thickness: MaterialStatePropertyAll(10),
          radius: Radius.circular(8),
          thumbColor: MaterialStatePropertyAll(Color(0xFF94A3B8)),
          trackColor: MaterialStatePropertyAll(Color(0xFFE5E7EB)),
          trackBorderColor: MaterialStatePropertyAll(Color(0xFFCBD5E1)),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color(0xFF0F172A)),
        ),
      ),
  // Use a safe scroll behavior without forcing a custom Scrollbar wrapper to avoid null issues.
  scrollBehavior: const AppScrollBehavior(),
      home: const HomePage(),
    );
  }
}

/// Global scroll behavior that forces an always-visible styled scrollbar
class AppScrollBehavior extends MaterialScrollBehavior {
  const AppScrollBehavior();
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
        PointerDeviceKind.unknown,
      };
  // Rely on framework default scrollbar building to avoid null controller edge cases.
}

// menuData moved to sections/home/menu_data.dart

