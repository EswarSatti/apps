import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../widgets/custom_sidebar_drawer.dart';
import '../widgets/bottom_nav.dart';
import 'placeholder_screen.dart';
import 'front_desk/checkin_screen.dart';
import 'front_desk/dashboard_screen.dart';
import 'front_desk/walkin_screen.dart';
import 'front_desk/logs_reports_screen.dart';
import 'sourcing/sourcing_screens.dart';
import 'threesixty_degree/company_dashboard_screen.dart';
import 'threesixty_degree/project_dashboard_screen.dart';
import '../theme/app_theme.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:gal/gal.dart';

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
  String _initialMeetingsStatus = 'All';
  String _initialLeadStage = '';
  String _initialLeadStatus = '';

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
      _initialLeadStage = '';
      _initialMeetingsStatus = 'All';
    });
    // Close drawer when section changes
    if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
      _scaffoldKey.currentState?.closeDrawer();
    }
  }

  void _onScreenChange(String screen) {
    setState(() {
      _activeScreen = screen;
      if (screen != 'lead') {
        _initialLeadStage = '';
        _initialLeadStatus = '';
      }
      if (screen != 'meetings') {
        _initialMeetingsStatus = 'All';
      }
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
                child: Column(
                  children: [
                    _buildHeaderBar(),
                    Expanded(child: _buildBody()),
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

  Future<void> _downloadQrCode(String qrUrl) async {
    try {
      bool hasAccess = await Gal.hasAccess();
      if (!hasAccess) {
        hasAccess = await Gal.requestAccess();
        if (!hasAccess) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Gallery permission is required to save the QR Code.'),
              ),
            );
          }
          return;
        }
      }

      final uri = Uri.parse(qrUrl);
      final client = HttpClient();
      final request = await client.getUrl(uri);
      final response = await request.close();
      
      if (response.statusCode == 200) {
        final bytesBuilder = BytesBuilder();
        await for (final chunk in response) {
          bytesBuilder.add(chunk);
        }
        final bytes = bytesBuilder.takeBytes();

        await Gal.putImageBytes(bytes, name: 'acrobuild_qr');
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('QR Code saved to gallery successfully!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        throw Exception('Server returned status code ${response.statusCode}');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to download QR Code: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _openQrDialog(String screen) {
    final isFirms = screen == 'cpfirms';
    final themeGradient = isFirms
        ? const LinearGradient(
            colors: [Color(0xFF0F766E), Color(0xFF10B981)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
        : const LinearGradient(
            colors: [Color(0xFF7C3AED), Color(0xFF9333EA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          );
    final buttonColor = isFirms
        ? const Color(0xFF0F766E)
        : const Color(0xFF7C3AED);

    final ownerName = 'Rahul Sharma';
    final registrationPath = isFirms ? 'cpfirm/register' : 'cp/register';
    final queryRef = ownerName.replaceAll(RegExp(r'\s+'), '-').toLowerCase();
    final targetUrl = 'https://acrobuild.app/$registrationPath?ref=$queryRef';
    final qrUrl = 'https://api.qrserver.com/v1/create-qr-code/?size=400x400&margin=10&data=${Uri.encodeComponent(targetUrl)}';

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final isDark = AppTheme.isDark(dialogContext);
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          backgroundColor: AppTheme.cardOf(dialogContext),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header Gradient Container
              Container(
                decoration: BoxDecoration(gradient: themeGradient),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(40),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        LucideIcons.qrCode,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isFirms
                                ? 'CP Firm Registration QR'
                                : 'Partner Registration QR',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isFirms
                                ? 'CP Firm self-enroll'
                                : 'Channel Partner self-enroll',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.white.withAlpha(200),
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.of(dialogContext).pop(),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha(30),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          LucideIcons.x,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Body content
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Info Pill
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(
                          0xFFEFF6FF,
                        ).withAlpha(isDark ? 30 : 255),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(
                            0xFFDBEAFE,
                          ).withAlpha(isDark ? 50 : 255),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            LucideIcons.info,
                            size: 14,
                            color: Color(0xFF2563EB),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              isFirms
                                  ? 'Scan this QR to register a CP Firm under this account.'
                                  : 'Scan this QR to list yourself as a Channel Partner under this account.',
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF1D4ED8),
                                height: 1.3,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // QR Card representation
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isFirms
                              ? const Color(0xFFA7F3D0)
                              : const Color(0xFFE9D5FF),
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 160,
                            height: 160,
                            alignment: Alignment.center,
                            child: Image.network(
                              qrUrl,
                              width: 150,
                              height: 150,
                              fit: BoxFit.contain,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  LucideIcons.qrCode,
                                  size: 130,
                                  color: isFirms
                                      ? const Color(0xFF047857)
                                      : const Color(0xFF6B21A8),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Owner details
                    Text(
                      'QR OWNER',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textSecondaryOf(dialogContext),
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Rahul Sharma',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimaryOf(dialogContext),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Sales Manager',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppTheme.textSecondaryOf(dialogContext),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Buttons
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 44,
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  color: isDark
                                      ? const Color(0xFF334155)
                                      : const Color(0xFFCBD5E1),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () =>
                                  Navigator.of(dialogContext).pop(),
                              child: Text(
                                'Close',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.textPrimaryOf(dialogContext),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: SizedBox(
                            height: 44,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: buttonColor,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () async {
                                Navigator.of(dialogContext).pop();
                                await _downloadQrCode(qrUrl);
                              },
                              child: const FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(LucideIcons.download, size: 16),
                                    SizedBox(width: 6),
                                    Text(
                                      'Download',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeaderBar() {
    return Container(
      height: 55,
      width: double.infinity,
      decoration: BoxDecoration(gradient: _getHeaderGradient()),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () {
              _scaffoldKey.currentState?.openDrawer();
            },
            child: const Icon(LucideIcons.menu, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 14),
          if (_getScreenName().isEmpty) ...[
            Text(
              "Acrobuild",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white.withAlpha(220),
              ),
            ),
          ] else ...[
            Text(
              _getSectionName(),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
          const SizedBox(width: 6),
          if (_getScreenName().isNotEmpty) ...[
            Text(
              '›',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withAlpha(160),
              ),
            ),
            const SizedBox(width: 6),
          ],

          Text(
            _getScreenName(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.white.withAlpha(220),
            ),
          ),
          const Spacer(),
          if (_activeScreen == 'cpfirms' || _activeScreen == 'partners')
            GestureDetector(
              onTap: () {
                _openQrDialog(_activeScreen);
              },
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(40),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white.withAlpha(50)),
                ),
                child: const Icon(
                  LucideIcons.qrCode,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
        ],
      ),
    );
  }

  LinearGradient _getHeaderGradient() {
    switch (_activeSection) {
      case 'frontdesk':
        return const LinearGradient(
          colors: [Color(0xFF0F766E), Color(0xFF10B981)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'sourcing':
        return const LinearGradient(
          colors: [Color(0xFF7C3AED), Color(0xFF9333EA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case '360':
        return const LinearGradient(
          colors: [Color(0xFF0284C7), Color(0xFF2563EB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      default:
        return const LinearGradient(
          colors: [Color(0xFF7C3AED), Color(0xFF9333EA)],
        );
    }
  }

  String _getSectionName() {
    switch (_activeSection) {
      case 'frontdesk':
        return 'Front Desk';
      case 'sourcing':
        return 'Sourcing';
      case '360':
        return '360°';
      default:
        return _activeSection.toUpperCase();
    }
  }

  String _getScreenName() {
    switch (_activeScreen) {
      case 'dashboard':
        return '';
      case 'checkin':
        return 'Check-In';
      case 'walkin':
        return 'Walk-Ins';
      case 'logs':
        return 'Logs & Reports';
      case 'cpfirms':
        return 'CP Firms';
      case 'partners':
        return 'Channel Partners';
      case 'lead':
        return 'Leads';
      case 'onboarding':
        return 'Onboarding';
      case 'meetings':
        return 'Meetings';
      case 'tracker':
        return 'Tracker';
      case 'company':
        return '';
      case 'project':
        return 'Project Dashboard';
      default:
        return _activeScreen.toUpperCase();
    }
  }

  Widget _buildBody() {
    if (_activeSection == 'frontdesk') {
      if (_activeScreen == 'dashboard') return const DashboardScreen();
      if (_activeScreen == 'checkin') return const CheckInScreen();
      if (_activeScreen == 'walkin') return const WalkInScreen();
      if (_activeScreen == 'logs') return const LogsReportsScreen();
    } else if (_activeSection == 'sourcing') {
      if (_activeScreen == 'dashboard') {
        return SourcingDashboardScreen(
          onNavigateToCpFirms: () => _onScreenChange('cpfirms'),
          onNavigateToPartners: () => _onScreenChange('partners'),
          onNavigateToLead: (stage, status) {
            setState(() {
              _activeScreen = 'lead';
              _initialLeadStage = stage;
              _initialLeadStatus = status;
            });
          },
          onNavigateToMeetings: (status) {
            setState(() {
              _activeScreen = 'meetings';
              _initialMeetingsStatus = status;
            });
          },
          onNavigateToOnboarding: () => _onScreenChange('onboarding'),
        );
      }
      if (_activeScreen == 'cpfirms') return const SourcingCpFirmsScreen();
      if (_activeScreen == 'partners') return const SourcingPartnersScreen();
      if (_activeScreen == 'lead') {
        return SourcingLeadScreen(
          initialLeadStage: _initialLeadStage,
          initialLeadStatus: _initialLeadStatus,
        );
      }
      if (_activeScreen == 'onboarding') {
        return const SourcingOnboardingScreen();
      }
      if (_activeScreen == 'meetings') {
        return SourcingMeetingsScreen(initialStatus: _initialMeetingsStatus);
      }
      if (_activeScreen == 'tracker') return const SourcingTrackerScreen();
    } else if (_activeSection == '360') {
      if (_activeScreen == 'company') return const CompanyDashboardScreen();
      if (_activeScreen == 'project') return const ProjectDashboardScreen();
    }
    return PlaceholderScreen(section: _activeSection, screen: _activeScreen);
  }
}
