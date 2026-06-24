import 'package:acro_builder/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../utils/common_ui.dart';

class SideNav extends StatelessWidget {
  final String activeSection;
  final Function(String) onSectionChange;

  const SideNav({
    super.key,
    required this.activeSection,
    required this.onSectionChange,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF0F172A), // slate-900
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Image.asset(
                    'assets/acrobuild-logo.png',
                    width: 40,
                    height: 40,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Acrobuild',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: CommonUI.getFontSize(
                            context,
                            min: 13,
                            max: 16,
                          ),
                        ),
                      ),
                      Text(
                        'Real Estate Suite',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: CommonUI.getFontSize(
                            context,
                            min: 9,
                            max: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Divider(thickness: 1, height: 1, color: Colors.red),

            // Menu Items
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'MODULES',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: CommonUI.getFontSize(context, min: 8, max: 10),
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),

            _buildMenuItem(
              context: context,
              id: '360',
              label: '360',
              icon: LucideIcons.orbit,
              description: 'Company & Project analytics',
              gradientColors: const [
                Color(0xFF06B6D4),
                Color(0xFF2563EB),
              ], // cyan to blue
              iconColor: const Color(0xFF06B6D4),
            ),
            _buildMenuItem(
              context: context,
              id: 'sourcing',
              label: 'Sourcing',
              icon: LucideIcons.target,
              description: 'Lead generation & prospecting',
              gradientColors: const [
                Color(0xFF8B5CF6),
                Color(0xFF9333EA),
              ], // violet to purple
              iconColor: const Color(0xFF8B5CF6),
            ),
            _buildMenuItem(
              context: context,
              id: 'frontdesk',
              label: 'Front Desk',
              icon: LucideIcons.building2,
              description: 'Site visits & check-ins',
              gradientColors: const [
                Color(0xFF10B981),
                Color(0xFF0D9488),
              ], // emerald to teal
              iconColor: const Color(0xFF10B981),
            ),

            const Spacer(),
            // Pro Features
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0x1AF59E0B),
                border: Border.all(color: const Color(0x33F59E0B)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF59E0B), Color(0xFFF97316)],
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      LucideIcons.users,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),

                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pro Features',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: CommonUI.getFontSize(
                            context,
                            min: 9,
                            max: 11,
                          ),
                        ),
                      ),
                      Text(
                        'Unlock analytics',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: CommonUI.getFontSize(
                            context,
                            min: 8,
                            max: 10,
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
      ),
    );
  }

  Widget _buildMenuItem({
    required BuildContext context,
    required String id,
    required String label,
    required IconData icon,
    required String description,
    required List<Color> gradientColors,
    required Color iconColor,
  }) {
    final isActive = activeSection == id;

    return GestureDetector(
      onTap: () => onSectionChange(id),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: isActive ? LinearGradient(colors: gradientColors) : null,
          color: isActive ? null : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isActive ? Colors.white24 : Colors.white10,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: isActive ? Colors.white : iconColor,
                size: CommonUI.getFontSize(context, min: 15, max: 18),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: CommonUI.getFontSize(context, min: 11, max: 13),
                    ),
                  ),
                  Text(
                    description,
                    style: TextStyle(
                      color: isActive ? Colors.white70 : Colors.grey,
                      fontSize: CommonUI.getFontSize(context, min: 8, max: 10),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              LucideIcons.chevronRight,
              color: isActive ? Colors.white70 : Colors.transparent,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
