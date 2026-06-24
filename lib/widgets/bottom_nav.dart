import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../constants/sourcing_constants.dart';
import '../theme/app_theme.dart';
import '../utils/common_ui.dart';

class CustomBottomNav extends StatelessWidget {
  final String activeSection;
  final String activeScreen;
  final Function(String) onScreenChange;

  const CustomBottomNav({
    super.key,
    required this.activeSection,
    required this.activeScreen,
    required this.onScreenChange,
  });

  @override
  Widget build(BuildContext context) {
    if (activeSection == 'frontdesk') {
      return _buildFrontDeskNav(context);
    } else if (activeSection == 'sourcing') {
      return _buildSourcingNav(context);
    } else if (activeSection == '360') {
      return _build360Nav(context);
    }
    return const SizedBox.shrink();
  }

  Widget _buildFrontDeskNav(BuildContext context) {
    return _BottomNavContainer(
      children: [
        _BottomNavItem(
          id: 'dashboard',
          icon: LucideIcons.layoutDashboard,
          label: 'Dashboard',
          activeColor: const Color(0xFF3B82F6), // blue-500
          isActive: activeScreen == 'dashboard',
          onTap: () => onScreenChange('dashboard'),
        ),
        _BottomNavItem(
          id: 'checkin',
          icon: LucideIcons.userCheck,
          label: 'Check-In',
          activeColor: const Color(0xFF10B981), // emerald-500
          isActive: activeScreen == 'checkin',
          onTap: () => onScreenChange('checkin'),
        ),
        _BottomNavItem(
          id: 'walkin',
          icon: LucideIcons.users,
          label: 'Walk-In',
          activeColor: const Color(0xFFF97316), // orange-500
          isActive: activeScreen == 'walkin',
          onTap: () => onScreenChange('walkin'),
        ),
        _BottomNavItem(
          id: 'logs',
          icon: LucideIcons.fileText,
          label: 'Logs',
          activeColor: const Color(0xFFA855F7), // purple-500
          isActive: activeScreen == 'logs',
          onTap: () => onScreenChange('logs'),
        ),
      ],
    );
  }

  Widget _buildSourcingNav(BuildContext context) {
    return _BottomNavContainer(
      children: SourcingUIConstants.navItems
          .map(
            (item) => _BottomNavItem(
              id: item.id,
              icon: item.icon,
              label: item.label,
              activeColor: item.activeColor,
              isActive: activeScreen == item.id,
              onTap: () => onScreenChange(item.id),
            ),
          )
          .toList(),
    );
  }

  Widget _build360Nav(BuildContext context) {
    return _BottomNavContainer(
      children: [
        _BottomNavItem(
          id: 'company',
          icon: LucideIcons.building2,
          label: 'Company',
          activeColor: AppTheme.blue500, // const Color(0xFF06B6D4),
          isActive: activeScreen == 'company',
          onTap: () => onScreenChange('company'),
        ),
        _BottomNavItem(
          id: 'project',
          icon: LucideIcons.briefcase,
          label: 'Project',
          activeColor: AppTheme.purple600, // const Color(0xFF3B82F6),
          isActive: activeScreen == 'project',
          onTap: () => onScreenChange('project'),
        ),
      ],
    );
  }
}

class _BottomNavContainer extends StatelessWidget {
  final List<Widget> children;

  const _BottomNavContainer({required this.children});

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme.isDark(context);
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    return Container(
      padding: EdgeInsets.only(
        bottom: bottomPadding > 0 ? bottomPadding + 8 : 16,
        top: 12,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? AppTheme.darkSurface.withAlpha(230)
            : AppTheme.cardOf(context).withAlpha(248),
        border: Border(
          top: BorderSide(
            color: AppTheme.borderOf(context).withAlpha(isDark ? 200 : 230),
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: children,
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final String id;
  final IconData icon;
  final String label;
  final Color activeColor;
  final bool isActive;
  final VoidCallback onTap;

  const _BottomNavItem({
    required this.id,
    required this.icon,
    required this.label,
    required this.activeColor,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final inactiveColor = AppTheme.textSecondaryOf(
      context,
    ).withAlpha(AppTheme.isDark(context) ? 210 : 170);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isActive ? activeColor.withAlpha(38) : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: isActive
                  ? Border.all(color: activeColor.withAlpha(77))
                  : Border.all(color: Colors.transparent),
            ),
            child: Icon(
              icon,
              color: isActive ? activeColor : inactiveColor,
              size: CommonUI.getFontSize(
                context,
                factor: 0.025,
                min: 16.0,
                max: 18.0,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              // fontSize: 10,
              fontSize: CommonUI.getFontSize(
                context,
                factor: 0.025,
                min: 8.0,
                max: 10.0,
              ),
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              color: isActive ? activeColor : inactiveColor,
            ),
          ),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 2,
            width: isActive ? 24 : 0,
            decoration: BoxDecoration(
              color: activeColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}
