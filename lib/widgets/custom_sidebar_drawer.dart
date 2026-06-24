import 'package:acro_builder/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../constants/custom_sidebar_constants.dart';
import '../utils/common_ui.dart';

class CustomSidebarDrawer extends StatelessWidget {
  final String activeSection;
  final Function(String) onSectionChange;
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const CustomSidebarDrawer({
    super.key,
    required this.activeSection,
    required this.onSectionChange,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final surface = theme.colorScheme.surface;
    final onSurface = theme.colorScheme.onSurface;
    final onSurfaceVariant = theme.colorScheme.onSurfaceVariant;

    return Drawer(
      backgroundColor: surface,
      shape: const RoundedRectangleBorder(),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  Image.asset(
                    'assets/acrobuild-logo.png',
                    width: 40,
                    height: 40,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          CustomSidebarConstants.headerTitle,
                          style: TextStyle(
                            fontSize: CommonUI.getFontSize(
                              context,
                              min: 15,
                              max: 18,
                            ),
                            fontWeight: FontWeight.w700,
                            color: onSurface,
                          ),
                        ),
                        Text(
                          CustomSidebarConstants.headerSubtitle,
                          style: TextStyle(
                            fontSize: CommonUI.getFontSize(
                              context,
                              min: 11,
                              max: 13,
                            ),
                            fontWeight: FontWeight.w500,
                            color: onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      LucideIcons.x,
                      size: 18,
                      color: Color(0xFF94A3B8),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Divider(
              thickness: 1,
              height: 1,
              color: AppTheme.borderOfBorder(context).withAlpha(50),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Text(
                CustomSidebarConstants.modulesLabel,
                style: TextStyle(
                  fontSize: CommonUI.getFontSize(context, min: 9, max: 12),
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: const Color(0xFF94A3B8),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: sidebarModules.map((module) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _buildMenuItem(context, module),
                  );
                }).toList(),
              ),
            ),

            Container(
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: isDarkMode
                    ? const Color(0xFF1E293B)
                    : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isDarkMode
                      ? const Color(0xFF334155)
                      : const Color(0xFFE2E8F0),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? const Color(0xFF312E81)
                          : const Color(0xFFEDE9FE),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      isDarkMode ? LucideIcons.moon : LucideIcons.sun,
                      size: 16,
                      color: const Color(0xFF8B5CF6),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      isDarkMode
                          ? CustomSidebarConstants.darkModeLabel
                          : CustomSidebarConstants.lightModeLabel,
                      style: TextStyle(
                        fontSize: CommonUI.getFontSize(
                          context,
                          min: 11,
                          max: 13,
                        ),
                        fontWeight: FontWeight.w600,
                        color: onSurface,
                      ),
                    ),
                  ),
                  Transform.scale(
                    scale: 0.7,
                    child: Switch.adaptive(
                      value: isDarkMode,
                      activeThumbColor: const Color(0xFF8B5CF6),
                      activeTrackColor: const Color(0xFFDDD6FE),
                      onChanged: onThemeChanged,
                    ),
                  ),
                ],
              ),
            ),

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
                            min: 10,
                            max: 12,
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

  Widget _buildMenuItem(BuildContext context, SidebarModuleItem module) {
    final isActive = activeSection == module.id;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          onSectionChange(module.id);
        },
        child: Ink(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: isActive
                ? LinearGradient(colors: module.activeGradient)
                : null,
            color: isActive ? null : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: isActive ? Colors.white24 : module.iconBgLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  module.icon,
                  size: 18,
                  color: isActive ? Colors.white : module.iconColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      module.title,
                      style: TextStyle(
                        fontSize: CommonUI.getFontSize(
                          context,
                          min: 12,
                          max: 14,
                        ),
                        fontWeight: FontWeight.w700,
                        color: isActive
                            ? Colors.white
                            : Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      module.subtitle,
                      style: TextStyle(
                        fontSize: CommonUI.getFontSize(
                          context,
                          min: 8,
                          max: 10,
                        ),
                        color: isActive
                            ? Colors.white70
                            : Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                LucideIcons.chevronRight,
                size: 16,
                color: isActive ? Colors.white70 : const Color(0xFFD1D5DB),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
