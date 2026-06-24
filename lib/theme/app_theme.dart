import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/sourcing/sourcing_entities.dart';

class AppTheme {
  // Brand colors
  static const Color primary = Color(0xFF6366F1); // Indigo 500
  static const Color background = Color(0xFFF8FAFC); // Slate 50
  static const Color card = Colors.white;
  static const Color border = Color(0xFFE2E8F0); // Slate 200
  static const Color bgOfExpand = Color(0xFFDCDEE3);
  static const Color textFieldBg = Color(0xFFF7F9FB);
  static const Color gray = Color(0xFF94A3B8);

  // Text colors
  static const Color textPrimary = Color(0xFF0F172A); // Slate 900
  static const Color textSecondary = Color(0xFF64748B); // Slate 500

  // Emerald -> Teal
  static const Color emerald400 = Color(0xFF34D399);
  static const Color emerald500 = Color(0xFF10B981);
  static const Color teal500 = Color(0xFF14B8A6);
  static const Color teal600 = Color(0xFF0D9488);
  static const List<Color> emeraldToTeal = [emerald500, teal600];

  // Blue -> Indigo
  static const Color blue400 = Color(0xFF60A5FA);
  static const Color blue500 = Color(0xFF3B82F6);
  static const Color indigo500 = Color(0xFF6366F1);
  static const Color indigo600 = Color(0xFF4F46E5);
  static const List<Color> blueToIndigo = [blue500, indigo600];

  // Violet -> Purple
  static const Color violet500 = Color(0xFF8B5CF6);
  static const Color purple600 = Color(0xFF9333EA);
  static const List<Color> violetToPurple = [violet500, purple600];

  // Amber -> Orange
  static const Color amber400 = Color(0xFFFBBF24);
  static const Color amber500 = Color(0xFFF59E0B);
  static const Color orange400 = Color(0xFFE15417);
  static const Color orange500 = Color(0xFFF97316);
  static const Color orange600 = Color(0xFFEA580C);
  static const List<Color> amberToOrange = [amber500, orange600];

  // Rose -> Pink
  static const Color rose400 = Color(0xFFFB7185);
  static const Color rose500 = Color(0xFFF43F5E);
  static const Color pink600 = Color(0xFFDB2777);
  static const List<Color> roseToPink = [rose500, pink600];

  // Cyan -> Blue
  static const Color cyan500 = Color(0xFF06B6D4);
  static const Color blue600 = Color(0xFF2563EB);
  static const List<Color> cyanToBlue = [cyan500, blue600];

  // Sourcing semantic colors (React parity)
  static const Color sourcingDashboard = Color(0xFFF97316); // orange-500
  static const Color sourcingPartners = Color(0xFF3B82F6); // blue-500
  static const Color sourcingCpFirms = Color(0xFF10B981); // emerald-500
  static const Color sourcingOnboard = Color(0xFFF59E0B); // amber-500
  static const Color sourcingMeetings = Color(0xFFEC4899); // pink-500
  static const Color sourcingTracker = Color(0xFF14B8A6); // teal-500
  static const Color sourcingLeads = Color(0xFFFE3856);

  static const List<Color> sourcingDashboardGradient = [
    sourcingDashboard,
    orange600,
  ];
  static const List<Color> sourcingCpFirmsGradient = [sourcingCpFirms, blue600];
  static const List<Color> sourcingPartnersGradient = [
    sourcingPartners,
    teal600,
  ];
  static const List<Color> sourcingOnboardGradient = [
    sourcingOnboard,
    orange600,
  ];
  static const List<Color> sourcingMeetingsGradient = [
    sourcingMeetings,
    pink600,
  ];
  static const List<Color> sourcingTrackerGradient = [sourcingTracker, teal600];
  static const List<Color> sourcingLeadsGradient = [
    sourcingLeads,
    Color(0xFFE11D48),
  ];

  static const List<Color> salesPerformanceShades = [
    Color(0xFF48C3CF),
    Color(0xFF43B1D1),
    Color(0xFF469FD2),
    Color(0xFF4F8FD4),
    Color(0xFF5A84D6),
    Color(0xFF6579D8),
    Color(0xFF6F71DA),
  ];

  // Emerald -> Green
  static const Color green600 = Color(0xFF16A34A);
  static const List<Color> emeraldToGreen = [emerald500, green600];

  // Partner status colors (React parity)
  static const Color partnerStatusActive = Color(0xFF16A34A);
  static const Color partnerStatusActiveBg = Color(0xFFD1FAE5);
  static const Color partnerStatusInactive = Color(0xFF334155);
  static const Color partnerStatusInactiveBg = Color(0xFFE2E8F0);
  static const Color partnerStatusBlocked = Color(0xFFDC2626);
  static const Color partnerStatusBlockedBg = Color(0xFFFEE2E2);
  static const Color partnerStatusDeactivated = Color(0xFF475569);
  static const Color partnerStatusDeactivatedBg = Color(0xFFE2E8F0);

  // Partner type colors
  static const Color partnerTypeFreelancer = Color(0xFFD97706);
  static const Color partnerTypeFreelancerBg = Color(0xFFFFFBEB);
  static const Color partnerTypeFreelancerBorder = Color(0xFFFBBF24);
  static const Color partnerTypeAssociates = Color(0xFF7C3AED);
  static const Color partnerTypeAssociatesBg = Color(0xFFF5F3FF);
  static const Color partnerTypeAssociatesBorder = Color(0xFFC4B5FD);

  // Assign Project button colors
  static const Color assignProjectBg = Color(0xFFC084FC); // Color(0xFFF5F3FF);
  static const Color assignProjectBorder = Color(0xFFC084FC);
  static const Color assignProjectText = Color(0xFF7C3AED);

  static const Color redWithAlpha102 = Color(0xFF991B1B);

  static Color partnerStatusColor(PartnerStatus status) {
    return switch (status) {
      PartnerStatus.active => partnerStatusActive,
      PartnerStatus.inactive => partnerStatusInactive,
      PartnerStatus.blocked => partnerStatusBlocked,
      PartnerStatus.deactivated => partnerStatusDeactivated,
    };
  }

  static Color partnerStatusBackgroundColor(PartnerStatus status) {
    return switch (status) {
      PartnerStatus.active => partnerStatusActiveBg,
      PartnerStatus.inactive => partnerStatusInactiveBg,
      PartnerStatus.blocked => partnerStatusBlockedBg,
      PartnerStatus.deactivated => partnerStatusDeactivatedBg,
    };
  }

  static String partnerStatusLabel(PartnerStatus status) {
    return switch (status) {
      PartnerStatus.active => 'Active',
      PartnerStatus.inactive => 'Inactive',
      PartnerStatus.blocked => 'Blocked',
      PartnerStatus.deactivated => 'Deactivated',
    };
  }

  static Color partnerTypeColor(String partnerType) {
    return partnerType.toLowerCase() == 'associates'
        ? partnerTypeAssociates
        : partnerTypeFreelancer;
  }

  static Color partnerTypeBackgroundColor(String partnerType) {
    return partnerType.toLowerCase() == 'associates'
        ? partnerTypeAssociatesBg
        : partnerTypeFreelancerBg;
  }

  static Color partnerTypeBorderColor(String partnerType) {
    return partnerType.toLowerCase() == 'associates'
        ? partnerTypeAssociatesBorder
        : partnerTypeFreelancerBorder;
  }

  // Dark theme base colors
  static const Color darkBackground = Color(0xFF020617); // slate-950
  static const Color darkSurface = Color(0xFF0F172A); // slate-900
  static const Color darkBorder = Color(0xFF1E293B); // slate-800
  static const Color darkTextPrimary = Color(0xFFF8FAFC); // slate-50
  static const Color darkTextSecondary = Color(0xFF94A3B8); // slate-400

  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color backgroundOf(BuildContext context) =>
      isDark(context) ? darkBackground : background;

  static Color cardOf(BuildContext context) =>
      isDark(context) ? darkSurface : card;
  static Color minicardOf(BuildContext context) => isDark(context)
      ? const Color.fromRGBO(30, 41, 59, 0.5)
      : const Color.fromRGBO(255, 255, 255, 0.85);
  static Color borderOf(BuildContext context) =>
      isDark(context) ? darkBorder : border;
  static Color borderOfBorder(BuildContext context) =>
      isDark(context) ? border : darkBorder;

  static Color bgOfExpandOf(BuildContext context) =>
      isDark(context) ? const Color(0xFF1E293B) : bgOfExpand;

  static Color textPrimaryOf(BuildContext context) =>
      isDark(context) ? darkTextPrimary : textPrimary;
  static Color textPrimaryOfReverse(BuildContext context) =>
      isDark(context) ? textPrimary : darkTextPrimary;

  static Color textSecondaryOf(BuildContext context) =>
      isDark(context) ? darkTextSecondary : textSecondary;

  static Color textFieldBgOf(BuildContext context) =>
      isDark(context) ? darkBackground.withAlpha(100) : textFieldBg;
  static Color popupCardColorOf(BuildContext context) =>
      isDark(context) ? textFieldBg : darkBackground;

  static ThemeData get lightTheme {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: background,
      primaryColor: blue500,
      colorScheme: const ColorScheme.light(
        primary: blue500,
        surface: card,
        onSurface: textPrimary,
        onSurfaceVariant: textSecondary,
      ),
      dividerColor: border,
      cardColor: card,
      textTheme: GoogleFonts.interTextTheme(base.textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: textPrimary,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: textPrimary,
        ),
      ),
      drawerTheme: const DrawerThemeData(backgroundColor: card),
    );
  }

  static ThemeData get darkTheme {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: darkBackground,
      primaryColor: violet500,
      colorScheme: const ColorScheme.dark(
        primary: violet500,
        surface: darkSurface,
        onSurface: darkTextPrimary,
        onSurfaceVariant: darkTextSecondary,
      ),
      dividerColor: darkBorder,
      cardColor: darkSurface,
      textTheme: GoogleFonts.interTextTheme(
        base.textTheme,
      ).apply(bodyColor: darkTextPrimary, displayColor: darkTextPrimary),
      appBarTheme: AppBarTheme(
        backgroundColor: darkBackground,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: darkTextPrimary,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: darkTextPrimary,
        ),
      ),
      drawerTheme: const DrawerThemeData(backgroundColor: darkSurface),
    );
  }

  static Shader createGradientShader(List<Color> colors, Rect bounds) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: colors,
    ).createShader(bounds);
  }
}
