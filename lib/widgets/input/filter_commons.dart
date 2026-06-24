import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

enum FilterAccent {
  violet,
  red,
  blue,
  emerald,
  sky,
  teal,
  amber,
  rose,
  indigo,
  slate,
}

class FilterAccentColors {
  final Color iconBg;
  final Color iconColor;
  final Color accent;
  final Color ring;
  final Color border;
  final Color textActive;
  final Color bgActive;

  const FilterAccentColors({
    required this.iconBg,
    required this.iconColor,
    required this.accent,
    required this.ring,
    required this.border,
    required this.textActive,
    required this.bgActive,
  });

  static FilterAccentColors get(FilterAccent accent, BuildContext context) {
    final colors = _getRaw(accent);
    if (!AppTheme.isDark(context)) {
      return colors;
    }
    return FilterAccentColors(
      iconBg: colors.accent.withAlpha(30),
      iconColor: _getDarkIconColor(accent, colors.accent),
      accent: colors.accent,
      ring: colors.ring,
      border: colors.accent.withAlpha(120),
      textActive: _getDarkTextActiveColor(accent, colors.accent),
      bgActive: colors.accent.withAlpha(40),
    );
  }

  static Color _getDarkIconColor(FilterAccent accent, Color accentColor) {
    if (accent == FilterAccent.slate) {
      return const Color(0xFF94A3B8); // Slate 400
    }
    return accentColor;
  }

  static Color _getDarkTextActiveColor(FilterAccent accent, Color accentColor) {
    if (accent == FilterAccent.slate) {
      return const Color(0xFFE2E8F0); // Slate 200
    }
    return accentColor;
  }

  static FilterAccentColors _getRaw(FilterAccent accent) {
    switch (accent) {
      case FilterAccent.violet:
        return const FilterAccentColors(
          iconBg: Color(0xFFF5F3FF),
          iconColor: Color(0xFF7C3AED),
          accent: Color(0xFF8B5CF6),
          ring: Color(0x338B5CF6),
          border: Color(0xFFC4B5FD),
          textActive: Color(0xFF6D28D9),
          bgActive: Color(0xFFF5F3FF),
        );
      case FilterAccent.red:
        return const FilterAccentColors(
          iconBg: Color(0xFFFEF2F2),
          iconColor: Color(0xFFDC2626),
          accent: Color(0xFFEF4444),
          ring: Color(0x33EF4444),
          border: Color(0xFFFCA5A5),
          textActive: Color(0xFFB91C1C),
          bgActive: Color(0xFFFEF2F2),
        );
      case FilterAccent.blue:
        return const FilterAccentColors(
          iconBg: Color(0xFFEFF6FF),
          iconColor: Color(0xFF2563EB),
          accent: Color(0xFF3B82F6),
          ring: Color(0x333B82F6),
          border: Color(0xFF93C5FD),
          textActive: Color(0xFF1D4ED8),
          bgActive: Color(0xFFEFF6FF),
        );
      case FilterAccent.emerald:
        return const FilterAccentColors(
          iconBg: Color(0xFFECFDF5),
          iconColor: Color(0xFF059669),
          accent: Color(0xFF10B981),
          ring: Color(0x3310B981),
          border: Color(0xFF6EE7B7),
          textActive: Color(0xFF047857),
          bgActive: Color(0xFFECFDF5),
        );
      case FilterAccent.sky:
        return const FilterAccentColors(
          iconBg: Color(0xFFF0F9FF),
          iconColor: Color(0xFF0284C7),
          accent: Color(0xFF0EA5E9),
          ring: Color(0x330EA5E9),
          border: Color(0xFF7DD3FC),
          textActive: Color(0xFF0369A1),
          bgActive: Color(0xFFF0F9FF),
        );
      case FilterAccent.teal:
        return const FilterAccentColors(
          iconBg: Color(0xFFF0FDFA),
          iconColor: Color(0xFF0D9488),
          accent: Color(0xFF14B8A6),
          ring: Color(0x3314B8A6),
          border: Color(0xFF5EEAD4),
          textActive: Color(0xFF0F766E),
          bgActive: Color(0xFFF0FDFA),
        );
      case FilterAccent.amber:
        return const FilterAccentColors(
          iconBg: Color(0xFFFFFBEB),
          iconColor: Color(0xFFD97706),
          accent: Color(0xFFF59E0B),
          ring: Color(0x33F59E0B),
          border: Color(0xFFFCD34D),
          textActive: Color(0xFFB45309),
          bgActive: Color(0xFFFFFBEB),
        );
      case FilterAccent.rose:
        return const FilterAccentColors(
          iconBg: Color(0xFFFFF1F2),
          iconColor: Color(0xFFE11D48),
          accent: Color(0xFFF43F5E),
          ring: Color(0x33F43F5E),
          border: Color(0xFFFDA4AF),
          textActive: Color(0xFFBE123C),
          bgActive: Color(0xFFFFF1F2),
        );
      case FilterAccent.indigo:
        return const FilterAccentColors(
          iconBg: Color(0xFFEEF2FF),
          iconColor: Color(0xFF4F46E5),
          accent: Color(0xFF6366F1),
          ring: Color(0x336366F1),
          border: Color(0xFFA5B4FC),
          textActive: Color(0xFF4338CA),
          bgActive: Color(0xFFEEF2FF),
        );
      case FilterAccent.slate:
        return const FilterAccentColors(
          iconBg: Color(0xFFF1F5F9),
          iconColor: Color(0xFF475569),
          accent: Color(0xFF64748B),
          ring: Color(0x3364748B),
          border: Color(0xFFCBD5E1),
          textActive: Color(0xFF334155),
          bgActive: Color(0xFFF1F5F9),
        );
    }
  }
}

class FilterUser {
  final String name;
  final String initials;
  final Color color;

  const FilterUser({
    required this.name,
    required this.initials,
    required this.color,
  });
}

const List<FilterUser> defaultUsersList = [
  FilterUser(name: "Sneha Koli", initials: "SK", color: Color(0xFFF43F5E)),
  FilterUser(name: "Aachal Patil", initials: "AP", color: Color(0xFF14B8A6)),
  FilterUser(name: "Sumit Patil", initials: "SP", color: Color(0xFF3B82F6)),
  FilterUser(name: "Anagh Kalambe", initials: "AK", color: Color(0xFF8B5CF6)),
  FilterUser(name: "Kirtika Sawant", initials: "KS", color: Color(0xFFF59E0B)),
  FilterUser(name: "Shekhar Gadekar", initials: "SG", color: Color(0xFF6366F1)),
];

class FilterLabel extends StatelessWidget {
  final IconData icon;
  final String label;
  final FilterAccent accent;
  final int? count;

  const FilterLabel({
    super.key,
    required this.icon,
    required this.label,
    required this.accent,
    this.count,
  });

  @override
  Widget build(BuildContext context) {
    final colors = FilterAccentColors.get(accent, context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: colors.iconBg,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Icon(icon, size: 12, color: colors.iconColor),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: AppTheme.textSecondaryOf(context),
              letterSpacing: 0.5,
            ),
          ),
          if (count != null && count! > 0) ...[
            const Spacer(),
            Container(
              constraints: const BoxConstraints(minWidth: 18),
              height: 18,
              padding: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                color: colors.accent,
                borderRadius: BorderRadius.circular(9),
              ),
              alignment: Alignment.center,
              child: Text(
                '$count',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
