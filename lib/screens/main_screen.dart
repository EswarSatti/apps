import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../widgets/custom_sidebar_drawer.dart';
import '../widgets/bottom_nav.dart';
import 'placeholder_screen.dart';
import 'checkin_screen.dart';
import 'dashboard_screen.dart';
import 'walkin_screen.dart';
import 'logs_reports_screen.dart';
import 'sourcing_dashboard_screen.dart';
import 'sourcing/sourcing_screens.dart';
import 'company_dashboard_screen.dart';
import 'project_dashboard_screen.dart';

class MainScreen extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const MainScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  String _activeSection = 'sourcing';
  String _activeScreen = 'dashboard';

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _onSectionChange(String section) {
    setState(() {
      _activeSection = section;
      if (section == 'frontdesk') {
        _activeScreen = 'checkin';
      } else if (section == 'sourcing') {
        _activeScreen = 'dashboard';
      } else if (section == '360') {
        _activeScreen = 'company';
      }
    });
    // Close drawer when section changes
    if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
      _scaffoldKey.currentState?.closeDrawer();
    }
  }

  void _onScreenChange(String screen) {
    setState(() {
      _activeScreen = screen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: CustomSidebarDrawer(
        activeSection: _activeSection,
        onSectionChange: _onSectionChange,
        isDarkMode: widget.isDarkMode,
        onThemeChanged: widget.onThemeChanged,
      ),
      extendBody: true, // For bottom nav transparency
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: widget.isDarkMode
                ? const [
                    Color(0xFF020617), // slate-950
                    Color(0xFF0F172A), // slate-900
                    Color(0xFF020617), // slate-950
                  ]
                : const [
                    Color(0xFFF8FAFC), // slate-50
                    Color(0xFFFFFFFF),
                    Color(0xFFF1F5F9), // slate-100
                  ],
          ),
        ),
        child: Stack(
          children: [
            // Ambient Glow (simulated with a large blur circle if needed)
            Positioned(
              top: MediaQuery.of(context).size.height / 3,
              left: MediaQuery.of(context).size.width / 4,
              child: Container(
                width: 300,
                height: 300,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0x1A8B5CF6), // violet-500 with 10% opacity
                ),
                child: const SizedBox(),
              ),
            ),

            // Main Content Area
            Positioned.fill(
              child: SafeArea(
                bottom: false,
                child: Stack(
                  children: [
                    Positioned.fill(child: _buildBody()),
                    Positioned(
                      top: 8,
                      left: 16,
                      child: GestureDetector(
                        onTap: () {
                          _scaffoldKey.currentState?.openDrawer();
                        },
                        child: Container(
                          width: 40,
                          height: 40,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: widget.isDarkMode
                                ? const Color(0xFF1E1B4B)
                                : const Color(0xFFEDE9FE), // violet-100
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: widget.isDarkMode
                                  ? const Color(0xFF4338CA)
                                  : const Color(0xFFD8B4FE), // violet-300
                              width: 1,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x26000000),
                                blurRadius: 8,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Icon(
                            LucideIcons.menu,
                            color: Color(0xFF8B5CF6),
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNav(
        activeSection: _activeSection,
        activeScreen: _activeScreen,
        onScreenChange: _onScreenChange,
      ),
    );
  }

  Widget _buildBody() {
    if (_activeSection == 'frontdesk') {
      if (_activeScreen == 'dashboard') return const DashboardScreen();
      if (_activeScreen == 'checkin') return const CheckInScreen();
      if (_activeScreen == 'walkin') return const WalkInScreen();
      if (_activeScreen == 'logs') return const LogsReportsScreen();
    } else if (_activeSection == 'sourcing') {
      if (_activeScreen == 'dashboard') return const SourcingDashboardScreen();
      if (_activeScreen == 'cpfirms') return const SourcingCpFirmsScreen();
      if (_activeScreen == 'partners') return const SourcingPartnersScreen();
      if (_activeScreen == 'onboarding') {
        return const SourcingOnboardingScreen();
      }
      if (_activeScreen == 'meetings') return const SourcingMeetingsScreen();
      if (_activeScreen == 'tracker') return const SourcingTrackerScreen();
    } else if (_activeSection == '360') {
      if (_activeScreen == 'company') return const CompanyDashboardScreen();
      if (_activeScreen == 'project') return const ProjectDashboardScreen();
    }
    return PlaceholderScreen(section: _activeSection, screen: _activeScreen);
  }
}
