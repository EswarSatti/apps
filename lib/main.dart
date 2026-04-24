import 'package:flutter/material.dart';
import 'services/sourcing_action_service.dart';
import 'theme/app_theme.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const SiteVisitApp());
}

class SiteVisitApp extends StatefulWidget {
  const SiteVisitApp({super.key});

  @override
  State<SiteVisitApp> createState() => _SiteVisitAppState();
}

class _SiteVisitAppState extends State<SiteVisitApp> {
  ThemeMode _themeMode = ThemeMode.light;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SourcingActionService.requestCorePermissions();
    });
  }

  void _onThemeChanged(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = _themeMode == ThemeMode.dark;
    return MaterialApp(
      title: 'Acro Build',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      home: MainScreen(isDarkMode: isDarkMode, onThemeChanged: _onThemeChanged),
      debugShowCheckedModeBanner: false,
    );
  }
}
