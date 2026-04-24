import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class CustomSidebarConstants {
  static const String headerTitle = 'SiteVisit CRM';
  static const String headerSubtitle = 'Real Estate Suite';
  static const String modulesLabel = 'MODULES';
  static const String darkModeLabel = 'Dark Mode';
  static const String lightModeLabel = 'Light Mode';
}

class SidebarModuleItem {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final List<Color> activeGradient;
  final Color iconBgLight;

  const SidebarModuleItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.activeGradient,
    required this.iconBgLight,
  });
}

const List<SidebarModuleItem> sidebarModules = [
  SidebarModuleItem(
    id: '360',
    title: '360',
    subtitle: 'Company & Project analytics',
    icon: LucideIcons.orbit,
    iconColor: Color(0xFF06B6D4),
    activeGradient: [Color(0xFF06B6D4), Color(0xFF2563EB)],
    iconBgLight: Color(0xFFE0F2FE),
  ),
  SidebarModuleItem(
    id: 'sourcing',
    title: 'Sourcing',
    subtitle: 'Lead generation & prospecting',
    icon: LucideIcons.target,
    iconColor: Color(0xFF8B5CF6),
    activeGradient: [Color(0xFF8B5CF6), Color(0xFF9333EA)],
    iconBgLight: Color(0xFFF3E8FF),
  ),
  SidebarModuleItem(
    id: 'frontdesk',
    title: 'Front Desk',
    subtitle: 'Site visits & check-ins',
    icon: LucideIcons.building2,
    iconColor: Color(0xFF10B981),
    activeGradient: [Color(0xFF10B981), Color(0xFF0D9488)],
    iconBgLight: Color(0xFFDCFCE7),
  ),
];
