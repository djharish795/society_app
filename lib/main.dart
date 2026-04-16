import 'package:flutter/material.dart';
import 'screens/main_navigation_screen.dart';
import 'core/theme/app_colors.dart';

void main() {
  runApp(const SocietyManageApp());
}

class SocietyManageApp extends StatelessWidget {
  const SocietyManageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Society Manage',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          surface: AppColors.surface,
        ),
      ),
      home: const MainNavigationScreen(),
    );
  }
}
