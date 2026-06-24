import 'dart:async';
import 'dart:ui';

import 'package:acro_builder/utils/common_ui.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../constants/sourcing_dashboard_data.dart';
import '../../../theme/app_theme.dart';
import 'sourcing_dashboard_filters.dart';

class SourcingDashboardScreen extends StatefulWidget {
  final VoidCallback? onNavigateToCpFirms;
  final VoidCallback? onNavigateToPartners;
  final Function(String stage, String status)? onNavigateToLead;
  final ValueChanged<String>? onNavigateToMeetings;
  final VoidCallback? onNavigateToOnboarding;

  const SourcingDashboardScreen({
    super.key,
    this.onNavigateToCpFirms,
    this.onNavigateToPartners,
    this.onNavigateToLead,
    this.onNavigateToMeetings,
    this.onNavigateToOnboarding,
  });

  @override
  State<SourcingDashboardScreen> createState() =>
      _SourcingDashboardScreenState();
}

class _SourcingDashboardScreenState extends State<SourcingDashboardScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  // Filter states
  List<String> _selectedProjects = List.from(
    SourcingDashboardData.projectsList,
  );
  List<String> _selectedUsers = SourcingDashboardData.usersList
      .map((u) => u.name)
      .toList();
  String _selectedPeriod = "All Time";
  List<String> _visibleCharts = [
    "meetings_overview",
    "walkins_stages",
    "cp_lead_status",
    "active_cp_perf",
    "incentive_targets",
    "team_perf",
    "todays_visits",
  ];

  String _visitSearchQuery = "";
  int _touchedIndex = -1;
  Timer? _tooltipTimer;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.45, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _tooltipTimer?.cancel();
    super.dispose();
  }

  SourcingDashboardFilterContext get _filters => SourcingDashboardFilterContext(
    selectedProjects: _selectedProjects,
    selectedUsers: _selectedUsers,
    selectedPeriod: _selectedPeriod,
    visitSearchQuery: _visitSearchQuery,
  );

  int get _activeFiltersCount => _filters.activeFiltersCount;

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme.isDark(context);
    final textSecondary = AppTheme.textSecondaryOf(context);
    final filters = _filters;
    final filteredVisits = filters.filteredVisits;

    final bgColor = AppTheme.backgroundOf(context);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? [bgColor, bgColor]
              : [bgColor, bgColor, const Color(0xFFF1F5F9).withAlpha(50)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 80),
                child: Column(
                  children: [
                    // Top Header row
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _gradientText(
                                  "Sourcing Operations Dashboard",
                                  colors: const [
                                    Color(0xFF7C3AED),
                                    Color(0xFF9333EA),
                                  ],
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  "Channel partner and meeting management with real-time analytics",
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          _buildFilterButton(),
                        ],
                      ),
                    ),

                    // Live badge + active filter pills
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      child: Row(
                        children: [
                          _buildFilterPill(
                            bgColor: const Color(0xFFECFDF5),
                            borderColor: const Color(0xFFA7F3D0),
                            textColor: const Color(0xFF047857),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AnimatedBuilder(
                                  animation: _pulseAnimation,
                                  builder: (context, _) => Container(
                                    width: 6,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF10B981).withAlpha(
                                        (_pulseAnimation.value * 255).round(),
                                      ),
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFF10B981)
                                              .withAlpha(
                                                (_pulseAnimation.value * 100)
                                                    .round(),
                                              ),
                                          blurRadius: 4,
                                          spreadRadius: 1,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Text(
                                  "Live Data",
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          _buildFilterPill(
                            bgColor: const Color(0xFFF5F3FF),
                            borderColor: const Color(0xFFDDD6FE),
                            textColor: const Color(0xFF6D28D9),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(
                                  LucideIcons.clock,
                                  size: 12,
                                  color: Color(0xFF7C3AED),
                                ),
                                SizedBox(width: 4),
                                Text(
                                  "Updated just now",
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          _buildFilterPill(
                            bgColor: const Color(0xFFEFF6FF),
                            borderColor: const Color(0xFFBFDBFE),
                            textColor: const Color(0xFF1D4ED8),
                            child: Text(
                              _selectedProjects.length ==
                                      SourcingDashboardData.projectsList.length
                                  ? "📁 All Projects"
                                  : "📁 ${_selectedProjects.length} Projects",
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          _buildFilterPill(
                            bgColor: const Color(0xFFFFFBEB),
                            borderColor: const Color(0xFFFDE68A),
                            textColor: const Color(0xFFB45309),
                            child: Text(
                              "🕐 $_selectedPeriod",
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    // ===== 1. KPI STATS - 2 column grid =====
                    _buildKPIStatsGrid(context, filters),
                    const SizedBox(height: 10),

                    // ===== 2. MEETING STATUS OVERVIEW (donut chart) =====
                    if (_visibleCharts.contains("meetings_overview")) ...[
                      _buildMeetingStatusOverview(context, filters),
                      const SizedBox(height: 10),
                    ],

                    // ===== 3. WALK IN LEADS BY STAGES (donut chart) =====
                    if (_visibleCharts.contains("walkins_stages")) ...[
                      _buildWalkinLeadsStages(context, filters),
                      const SizedBox(height: 10),
                    ],

                    // ===== 4. CURRENT CP LEAD STATUS (horizontal progress bars) =====
                    if (_visibleCharts.contains("cp_lead_status")) ...[
                      _buildCurrentCPLeadStatus(context, filters),
                      const SizedBox(height: 10),
                    ],

                    // ===== 5. ACTIVE CP PERFORMANCE =====
                    if (_visibleCharts.contains("active_cp_perf")) ...[
                      _buildActiveCPPerformance(context),
                      const SizedBox(height: 10),
                    ],

                    // ===== 6. TARGET vs ACHIEVED & INCENTIVE =====
                    if (_visibleCharts.contains("incentive_targets")) ...[
                      _buildTargetIncentives(context),
                      const SizedBox(height: 10),
                    ],

                    // ===== 7. SOURCING TEAM PERFORMANCE (grouped bar chart) =====
                    if (_visibleCharts.contains("team_perf")) ...[
                      _buildSourcingTeamPerformance(context, filters),
                      const SizedBox(height: 10),
                    ],

                    // ===== 8. TODAY'S VISITS (searchable list) =====
                    if (_visibleCharts.contains("todays_visits")) ...[
                      _buildTodaysVisits(context, filteredVisits),
                      const SizedBox(height: 50),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButton() {
    return GestureDetector(
      onTap: _showFilterDrawer,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF3B82F6), Color(0xFF4F46E5)],
              ),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withAlpha(50),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              LucideIcons.filter,
              size: 16,
              color: Colors.white,
            ),
          ),
          if (_activeFiltersCount > 0)
            Positioned(
              right: -4,
              top: -4,
              child: Container(
                constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                height: 16,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFEF4444),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
                child: Text(
                  '$_activeFiltersCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    height: 1,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFilterPill({
    required Color bgColor,
    required Color borderColor,
    required Color textColor,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: DefaultTextStyle(
        style: TextStyle(
          color: textColor,
          fontSize: CommonUI.getFontSize(context, min: 10.0, max: 12.0),
          fontWeight: FontWeight.bold,
        ),
        child: child,
      ),
    );
  }

  BoxDecoration _sectionCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: AppTheme.cardOf(context),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppTheme.borderOf(context).withAlpha(40)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withAlpha(AppTheme.isDark(context) ? 30 : 8),
          blurRadius: 4,
          offset: const Offset(0, 1),
        ),
      ],
    );
  }

  Widget _buildProgressRow({
    required BuildContext context,
    required String name,
    required int value,
    required int maxValue,
    required Color color,
    required VoidCallback onTap,
  }) {
    final percent = maxValue > 0 ? value / maxValue : 0.0;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      name,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimaryOf(context),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    '$value',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: percent,
                  minHeight: 8,
                  backgroundColor: Colors.grey.withAlpha(40),
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _gradientText(
    String text, {
    required List<Color> colors,
    required double fontSize,
    FontWeight fontWeight = FontWeight.bold,
  }) {
    return ShaderMask(
      shaderCallback: (bounds) =>
          LinearGradient(colors: colors).createShader(bounds),
      child: Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildKPIStatsGrid(
    BuildContext context,
    SourcingDashboardFilterContext filters,
  ) {
    final isDark = AppTheme.isDark(context);
    final cardColor = AppTheme.cardOf(context);

    final toneMap = {
      "rose": {
        "iconGradient": const LinearGradient(
          colors: [Color(0xFFF43F5E), Color(0xFFE11D48)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        "iconText": Colors.white,
        "accent": const Color(0xFFFECDD3).withAlpha(60),
        "chipBg": const Color(0xFFECFDF5),
        "chipText": const Color(0xFF047857),
      },
      "violet": {
        "iconGradient": const LinearGradient(
          colors: [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        "iconText": Colors.white,
        "accent": const Color(0xFFDDD6FE).withAlpha(60),
        "chipBg": const Color(0xFFECFDF5),
        "chipText": const Color(0xFF047857),
      },
      "blue": {
        "iconGradient": const LinearGradient(
          colors: [Color(0xFF3B82F6), Color(0xFF2563EB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        "iconText": Colors.white,
        "accent": const Color(0xFFBFDBFE).withAlpha(60),
        "chipBg": const Color(0xFFECFDF5),
        "chipText": const Color(0xFF047857),
      },
      "pink": {
        "iconGradient": const LinearGradient(
          colors: [Color(0xFFEC4899), Color(0xFFDB2777)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        "iconText": Colors.white,
        "accent": const Color(0xFFFBCFE8).withAlpha(60),
        "chipBg": const Color(0xFFECFDF5),
        "chipText": const Color(0xFF047857),
      },
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          mainAxisExtent: 150,
        ),
        itemCount: SourcingDashboardData.stats.length,
        itemBuilder: (context, index) {
          final stat = SourcingDashboardData.stats[index];
          final t = toneMap[stat.tone] ?? toneMap["blue"]!;
          final displayValue = _formatKpiValue(stat.value, filters);

          return GestureDetector(
            onTap: () {
              if (stat.label == 'CP Firms') {
                widget.onNavigateToCpFirms?.call();
              } else if (stat.label == 'Channel Partners') {
                widget.onNavigateToPartners?.call();
              } else if (stat.label == 'Total Walkins') {
                widget.onNavigateToLead?.call('', '');
              } else if (stat.label == 'Conversion Rate') {
                widget.onNavigateToLead?.call('', '');
              }
            },
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTheme.borderOf(context).withAlpha(40),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(isDark ? 30 : 10),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Accent blob in the corner
                  /*  Positioned(
                  right: -16,
                  top: -16,
                  child: ImageFiltered(
                    imageFilter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: t["accent"] as Color?,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ), */
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              gradient: t["iconGradient"] as Gradient?,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withAlpha(15),
                                  blurRadius: 2,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Icon(
                                stat.icon,
                                size: 18,
                                color: t["iconText"] as Color?,
                                opticalSize: 2,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: t["chipBg"] as Color?,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  LucideIcons.trendingUp,
                                  size: 12,
                                  color: t["chipText"] as Color?,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  stat.change,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: t["chipText"] as Color?,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          displayValue,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimaryOf(context),
                            height: 1.0,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        stat.label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimaryOf(context),
                          height: 1.15,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        stat.sub,
                        style: TextStyle(
                          fontSize: 9,
                          color: AppTheme.textSecondaryOf(context),
                          height: 1.15,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  String _formatKpiValue(String raw, SourcingDashboardFilterContext filters) {
    if (!filters.hasDataFilters) return raw;
    final numeric = int.tryParse(raw.replaceAll(RegExp(r'[^0-9]'), ''));
    if (numeric == null) return raw;
    final scaled = filters.scaleValue(numeric);
    if (raw.contains('%')) return '$scaled%';
    if (raw.contains(',')) {
      final s = scaled.toString();
      if (s.length <= 3) return s;
      final buf = StringBuffer();
      for (var i = 0; i < s.length; i++) {
        if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
        buf.write(s[i]);
      }
      return buf.toString();
    }
    return '$scaled';
  }

  Widget _buildSectionHeader({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String tagline,
    required List<Color> gradientColors,
    List<Widget> chips = const [],
  }) {
    final isDark = AppTheme.isDark(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border(
          bottom: BorderSide(
            color: AppTheme.borderOf(context).withAlpha(50),
            width: 1,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 3),
                  ],
                ),
                child: Center(
                  child: Icon(
                    icon,
                    size: CommonUI.getFontSize(context, min: 15.0, max: 18.0),
                    color: const Color(0xFF7C3AED),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: CommonUI.getFontSize(
                          context,
                          min: 14.0,
                          max: 16.0,
                        ),
                        fontWeight: FontWeight.bold,

                        color: isDark ? Colors.white : const Color(0xFF1E293B),
                        height: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      tagline,
                      style: TextStyle(
                        fontSize: CommonUI.getFontSize(
                          context,
                          min: 9.0,
                          max: 11.0,
                        ),
                        color: isDark
                            ? Colors.white70
                            : const Color(0xFF64748B),
                        height: 1.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (chips.isNotEmpty) ...[
            const SizedBox(height: 6),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: chips
                    .map(
                      (c) => Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: c,
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMeetingStatusOverview(
    BuildContext context,
    SourcingDashboardFilterContext filters,
  ) {
    final isDark = AppTheme.isDark(context);
    final statuses = filters.meetingStatuses;

    final totalMeetings = statuses.fold(0, (sum, item) => sum + item.value);
    final completedItem = statuses.firstWhere(
      (s) => s.name == 'Completed',
      orElse: () => statuses.first,
    );
    final completedPercent = totalMeetings > 0
        ? ((completedItem.value / totalMeetings) * 100).round()
        : 0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        // onTap: () => widget.onNavigateToMeetings?.call('All'),
        child: Container(
          decoration: _sectionCardDecoration(context),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              _buildSectionHeader(
                context: context,
                icon: LucideIcons.calendarCheck,
                title: "Meeting Status Overview",
                tagline: "Complete breakdown of meeting status and progress",
                gradientColors: isDark
                    ? [const Color(0xFF1E1B4B), const Color(0xFF311042)]
                    : [const Color(0xFFFFF1F2), const Color(0xFFFFE4E6)],
                chips: [
                  _buildFilterPill(
                    bgColor: const Color(0xFFECFDF5),
                    borderColor: const Color(0xFFA7F3D0),
                    textColor: const Color(0xFF047857),
                    child: Text("🏅 $completedPercent% Completed"),
                    // fontSize: 12,
                  ),
                  _buildFilterPill(
                    bgColor: const Color(0xFFFEF3C7),
                    borderColor: const Color(0xFFFDE68A),
                    textColor: const Color(0xFFB45309),
                    child: Text("📅 $totalMeetings Total Meetings"),
                    //fontSize: 12,
                  ),
                ],
              ),
              StatusOverviewChart(
                title: "TOTAL MEETINGS",
                centerValue: "$totalMeetings",
                subtitle: "$completedPercent% completed",
                centerValueColor: const Color(0xFFE11D48),
                height: 250,
                centerSpaceRadius: 75,
                sliceRadius: 40,
                touchedSliceRadius: 48,
                valueFontSize: 28,
                startDegreeOffset: 0,
                sectionsSpace: 5,
                useCardLegend: true,
                onTapSlice: (status) {
                  widget.onNavigateToMeetings?.call(status);
                },
                //drawOrder: const [0, 4, 3, 2, 1],
                data: statuses
                    .map(
                      (s) => StatusChartItem(
                        name: s.name,
                        value: s.value,
                        color: s.color,
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWalkinLeadsStages(
    BuildContext context,
    SourcingDashboardFilterContext filters,
  ) {
    final isDark = AppTheme.isDark(context);
    final stages = filters.walkinStages;

    final totalWalkins = stages.fold(0, (sum, item) => sum + item.value);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        // onTap: () => widget.onNavigateToLead?.call(),
        child: Container(
          decoration: _sectionCardDecoration(context),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              _buildSectionHeader(
                context: context,
                icon: LucideIcons.users,
                title: "Walk in Leads by Stages",
                tagline:
                    "Leads from onboarded Channel Partners by current stage",
                gradientColors: isDark
                    ? [const Color(0xFF1E1B4B), const Color(0xFF1A102F)]
                    : [const Color(0xFFF5F3FF), const Color(0xFFEDE9FE)],
                chips: [
                  _buildFilterPill(
                    bgColor: const Color(0xFFF5F3FF),
                    borderColor: const Color(0xFFDDD6FE),
                    textColor: const Color(0xFF6D28D9),
                    child: const Text("👥 4% Conversion"),
                    //fontSize: 12,
                  ),
                  _buildFilterPill(
                    bgColor: const Color(0xFFEFF6FF),
                    borderColor: const Color(0xFFBFDBFE),
                    textColor: const Color(0xFF1D4ED8),
                    child: Text("📊 $totalWalkins Total Walkins"),
                    // fontSize: 12,
                  ),
                ],
              ),
              StatusOverviewChart(
                title: "TOTAL WALKINS",
                centerValue: "$totalWalkins",
                subtitle: "4% converted",
                gradientColors: const [Color(0xFF7C3AED), Color(0xFF9333EA)],
                height: 250,
                centerSpaceRadius: 75,
                sliceRadius: 40,
                touchedSliceRadius: 48,
                valueFontSize: 28,
                startDegreeOffset: -180,
                sectionsSpace: 2,
                onTapSlice: (stage) {
                  widget.onNavigateToLead?.call(stage, '');
                },
                data: stages
                    .map(
                      (s) => StatusChartItem(
                        name: s.name,
                        value: s.value,
                        color: s.color,
                      ),
                    )
                    .toList(),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Container(
                  padding: const EdgeInsets.only(top: 8),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: AppTheme.borderOfBorder(context).withAlpha(50),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    children: SourcingDashboardData.walkinBottomKpis.entries
                        .map((e) {
                          final color = SourcingDashboardData
                              .walkinBottomKpiColors[e.key]!;
                          final val =
                              filters.walkinBottomKpis[e.key] ?? e.value;
                          return _buildBottomKPIBox(
                            label: e.key,
                            value: '$val',
                            color: color,
                          );
                        })
                        .toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomKPIBox({
    required String label,
    required String value,
    required Color color,
  }) {
    final isDark = AppTheme.isDark(context);
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: isDark
              ? const Color(0xFF1E293B).withAlpha(150)
              : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark
                ? const Color(0xFF334155).withAlpha(80)
                : const Color(0xFFE2E8F0),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  // fontFamily: GoogleFonts.getFont("Montserrat").fontFamily,
                  fontWeight: FontWeight.bold,
                  color: color,
                  height: 1.2,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.bold,
                color: isDark
                    ? const Color(0xFF94A3B8)
                    : const Color(0xFF64748B),
                height: 1.2,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentCPLeadStatus(
    BuildContext context,
    SourcingDashboardFilterContext filters,
  ) {
    final isDark = AppTheme.isDark(context);
    final leadStatus = filters.cpLeadStatus;

    final totalLeads = leadStatus.fold(0, (sum, item) => sum + item.value);
    final topRecord = leadStatus.isEmpty
        ? const CpLeadStatusRecord(
            name: '-',
            value: 0,
            color: Color(0xFF10B981),
          )
        : leadStatus.reduce((a, b) => a.value > b.value ? a : b);

    final sortedStatus = [...leadStatus]
      ..sort((a, b) => b.value.compareTo(a.value));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: _sectionCardDecoration(context),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            _buildSectionHeader(
              context: context,
              icon: LucideIcons.activity,
              title: "Current CP Lead Status",
              tagline: "Live distribution of CP leads across current statuses",
              gradientColors: isDark
                  ? [const Color(0xFF064E3B), const Color(0xFF022C22)]
                  : [const Color(0xFFECFDF5), const Color(0xFFD1FAE5)],
              chips: [
                _buildFilterPill(
                  bgColor: const Color(0xFFECFDF5),
                  borderColor: const Color(0xFFA7F3D0),
                  textColor: const Color(0xFF047857),
                  child: Text("👤 $totalLeads Total Leads"),
                  // fontSize: 12,
                ),
                _buildFilterPill(
                  bgColor: const Color(0xFFEFF6FF),
                  borderColor: const Color(0xFFBFDBFE),
                  textColor: const Color(0xFF1D4ED8),
                  child: Text("🏆 Top: ${topRecord.name} (${topRecord.value})"),
                  //fontSize: 12,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  ...sortedStatus.map(
                    (s) => _buildProgressRow(
                      context: context,
                      name: s.name,
                      value: s.value,
                      maxValue: topRecord.value,
                      color: s.color,
                      onTap: () => widget.onNavigateToLead?.call('', s.name),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.only(top: 8),
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          color: AppTheme.borderOfBorder(context).withAlpha(50),
                          width: 1,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        _buildBottomKPIBox(
                          label: "Total Leads",
                          value: "$totalLeads",
                          color: const Color(0xFF10B981),
                        ),
                        _buildBottomKPIBox(
                          label: "Statuses",
                          value: "${leadStatus.length}",
                          color: const Color(0xFF3B82F6),
                        ),
                        _buildBottomKPIBox(
                          label: "Top: ${topRecord.name}",
                          value: "${topRecord.value}",
                          color: const Color(0xFF8B5CF6),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveCPPerformance(BuildContext context) {
    final isDark = AppTheme.isDark(context);
    final textSecondary = AppTheme.textSecondaryOf(context);

    final colorMap = {
      "emerald": {
        "gradient": const [Color(0xFF10B981), Color(0xFF0D9488)],
        "valueColor": const Color(0xFF059669),
      },
      "blue": {
        "gradient": const [Color(0xFF3B82F6), Color(0xFF0284C7)],
        "valueColor": const Color(0xFF2563EB),
      },
      "violet": {
        "gradient": const [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
        "valueColor": const Color(0xFF7C3AED),
      },
      "indigo": {
        "gradient": const [Color(0xFF6366F1), Color(0xFF2563EB)],
        "valueColor": const Color(0xFF4F46E5),
      },
      "orange": {
        "gradient": const [Color(0xFFF97316), Color(0xFFD97706)],
        "valueColor": const Color(0xFFEA580C),
      },
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        decoration: _sectionCardDecoration(context),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            _buildSectionHeader(
              context: context,
              icon: LucideIcons.briefcase,
              title: "Active CP Performance",
              tagline:
                  "Walkins delivered by active CP Firms and Channel Partners",
              gradientColors: isDark
                  ? [const Color(0xFF064E3B), const Color(0xFF052E16)]
                  : [const Color(0xFFECFDF5), const Color(0xFFF0FDF4)],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "METRIC",
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        "COUNT",
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 12),
                  ...SourcingDashboardData.activeCpMetrics.asMap().entries.map((
                    entry,
                  ) {
                    final idx = entry.key;
                    final m = entry.value;
                    final colors = colorMap[m.color] ?? colorMap["blue"]!;
                    final isLast =
                        idx == SourcingDashboardData.activeCpMetrics.length - 1;

                    return Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: isLast
                            ? null
                            : Border(
                                bottom: BorderSide(
                                  color: AppTheme.borderOf(
                                    context,
                                  ).withAlpha(30),
                                  width: 1,
                                ),
                              ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: colors["gradient"] as List<Color>,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(m.icon, size: 16, color: Colors.white),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  m.label,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.textPrimaryOf(context),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    m.sub,
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: textSecondary,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            m.value,
                            style: TextStyle(
                              fontSize: 18,

                              fontWeight: FontWeight.bold,
                              color: colors["valueColor"] as Color,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF8B5CF6).withAlpha(15),
                          const Color(0xFF3B82F6).withAlpha(15),
                          const Color(0xFF10B981).withAlpha(15),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFFDDD6FE).withAlpha(150),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF8B5CF6),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Text(
                                  "12 active CP Firms",
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF6D28D9),
                                  ),
                                ),
                              ],
                            ),
                            const Text(
                              "→",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF10B981),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Text(
                                  "670 walkins",
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF047857),
                                  ),
                                ),
                              ],
                            ),
                            const Text(
                              "·",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF3B82F6),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Text(
                                  "85 booked",
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1D4ED8),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF3C7),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: const Color(0xFFFDE68A),
                              width: 1,
                            ),
                          ),
                          child: const Text(
                            "12.7% conversion",
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFB45309),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTargetIncentives(BuildContext context) {
    final isDark = AppTheme.isDark(context);

    final slabColorMap = {
      "amber": {
        "bar": const Color(0xFFF59E0B),
        "chipBg": const Color(0xFFFEF3C7),
        "chipBorder": const Color(0xFFFDE68A),
        "chipText": const Color(0xFFB45309),
      },
      "emerald": {
        "bar": const Color(0xFF10B981),
        "chipBg": const Color(0xFFECFDF5),
        "chipBorder": const Color(0xFFA7F3D0),
        "chipText": const Color(0xFF047857),
      },
      "blue": {
        "bar": const Color(0xFF3B82F6),
        "chipBg": const Color(0xFFEFF6FF),
        "chipBorder": const Color(0xFFBFDBFE),
        "chipText": const Color(0xFF1D4ED8),
      },
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: _sectionCardDecoration(context),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            _buildSectionHeader(
              context: context,
              icon: LucideIcons.trophy,
              title: "Target vs Achieved & Incentive",
              tagline:
                  "Live progress against assigned sourcing targets with slab-based payout",
              gradientColors: isDark
                  ? [const Color(0xFF78350F), const Color(0xFF451A03)]
                  : [const Color(0xFFFFFBEB), const Color(0xFFFEF3C7)],
              chips: [
                _buildFilterPill(
                  bgColor: const Color(0xFFECFDF5),
                  borderColor: const Color(0xFFA7F3D0),
                  textColor: const Color(0xFF047857),
                  child: const Text("✓ 3/6 On Track"),
                  //fontSize: 12,
                ),
                _buildFilterPill(
                  bgColor: const Color(0xFFFEF3C7),
                  borderColor: const Color(0xFFFDE68A),
                  textColor: const Color(0xFFB45309),
                  child: const Text("◎ Avg 93%"),
                  // fontSize: 12,
                ),
                _buildFilterPill(
                  bgColor: const Color(0xFFF5F3FF),
                  borderColor: const Color(0xFFDDD6FE),
                  textColor: const Color(0xFF6D28D9),
                  child: const Text("🏆 ₹98,500 Earned"),
                  // fontSize: 12,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  ...SourcingDashboardData.incentiveTargets.map((t) {
                    final sc = slabColorMap[t.color] ?? slabColorMap["blue"]!;
                    final w = (t.percent / 100).clamp(0.0, 1.0);
                    final isDark = AppTheme.isDark(context);

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isDark ? AppTheme.cardOf(context) : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppTheme.borderOfBorder(context).withAlpha(40),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(isDark ? 20 : 6),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 4,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        Text(
                                          t.label,
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: AppTheme.textPrimaryOf(
                                              context,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 3,
                                          ),
                                          decoration: BoxDecoration(
                                            color: isDark
                                                ? const Color(
                                                    0xFF334155,
                                                  ).withAlpha(120)
                                                : const Color(0xFFF1F5F9),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: Text(
                                            "Monthly",
                                            style: TextStyle(
                                              fontSize: 9,
                                              fontWeight: FontWeight.bold,
                                              color: isDark
                                                  ? const Color(0xFF94A3B8)
                                                  : const Color(0xFF64748B),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    RichText(
                                      text: TextSpan(
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: isDark
                                              ? const Color(0xFF94A3B8)
                                              : const Color(0xFF64748B),
                                        ),
                                        children: [
                                          TextSpan(
                                            text: "${t.current}",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: AppTheme.textPrimaryOf(
                                                context,
                                              ),
                                            ),
                                          ),
                                          TextSpan(
                                            text: " / ${t.total} ${t.unit} · ",
                                          ),
                                          TextSpan(
                                            text: "${t.percent}%",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: sc["chipText"] as Color,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    t.payout,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.textPrimaryOf(context),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: sc["chipBg"] as Color,
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: sc["chipBorder"] as Color,
                                        width: 1,
                                      ),
                                    ),
                                    child: Text(
                                      t.slab,
                                      style: TextStyle(
                                        fontSize: 9,
                                        fontWeight: FontWeight.bold,
                                        color: sc["chipText"] as Color,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Container(
                            height: 8,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF334155).withAlpha(100)
                                  : const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: FractionallySizedBox(
                                widthFactor: w,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: sc["bar"] as Color,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  const SizedBox(height: 4),
                  Divider(
                    height: 12,
                    color: AppTheme.borderOfBorder(context).withAlpha(50),
                  ),
                  // Slab legend grid
                  Column(
                    children: List.generate(2, (rowIndex) {
                      final firstIdx = rowIndex * 2;
                      final secondIdx = firstIdx + 1;
                      final isLastRow = rowIndex == 1;

                      final items = [
                        {
                          "label": "0–50%",
                          "color": const Color(0xFFEF4444),
                          "bgColor": const Color(0xFFFFF1F2),
                        },
                        {
                          "label": "50–75%",
                          "color": const Color(0xFFF59E0B),
                          "bgColor": const Color(0xFFFFFBEB),
                        },
                        {
                          "label": "75–100%",
                          "color": const Color(0xFF3B82F6),
                          "bgColor": const Color(0xFFEFF6FF),
                        },
                        {
                          "label": "100%+",
                          "color": const Color(0xFF10B981),
                          "bgColor": const Color(0xFFECFDF5),
                        },
                      ];

                      return Padding(
                        padding: EdgeInsets.only(bottom: isLastRow ? 0 : 6),
                        child: Row(
                          children: [
                            Expanded(
                              child: _buildIncentiveLegendItem(
                                items[firstIdx]["label"] as String,
                                items[firstIdx]["color"] as Color,
                                items[firstIdx]["bgColor"] as Color,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _buildIncentiveLegendItem(
                                items[secondIdx]["label"] as String,
                                items[secondIdx]["color"] as Color,
                                items[secondIdx]["bgColor"] as Color,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIncentiveLegendItem(
    String label,
    Color indicatorColor,
    Color bgColor,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),

      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: indicatorColor.withAlpha(30)),
      ),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 6,
            decoration: BoxDecoration(
              color: indicatorColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.bold,
              color: indicatorColor,
            ),
          ),
        ],
      ),
    );
  }

  /// Highlight band x-bounds for a bar group — clamped at midpoints so the
  /// grey cover stays on one executive only (no bleed to Y-axis or neighbors).
  ({double x1, double x2}) _teamBarHighlightBounds(int index, int total) {
    if (total <= 0) return (x1: 0, x2: 0);

    var halfWidth = 1 / total;
    var x1 = index * halfWidth;
    var x2 = x1 + halfWidth;

    if (index > 0) {
      final leftEdge = index - 0.5;

      if (x1 > leftEdge) x1 = leftEdge;
    } else {
      // First group: don't stretch back to the Y-axis
      x1 = 0;
    }

    if (index < total - 1) {
      final rightEdge = index + 0.2;
      if (x2 > rightEdge) x2 = rightEdge;
    } else {
      x2 = (total - 1) + 0.05;
    }

    return (x1: x1, x2: x2);
  }

  Widget _buildSourcingTeamPerformance(
    BuildContext context,
    SourcingDashboardFilterContext filters,
  ) {
    final isDark = AppTheme.isDark(context);
    final teamData = filters.teamPerformance;

    final colors = [
      const Color(0xFF3B82F6),
      const Color(0xFF10B981),
      const Color(0xFF8B5CF6),
      const Color(0xFFF59E0B),
      const Color(0xFFEC4899),
    ];

    int totalMeetings = 0;
    int totalVisits = 0;
    int totalBrokers = 0;
    int totalCps = 0;
    int totalBookings = 0;

    for (final exec in teamData) {
      totalMeetings += exec.meetings;
      totalVisits += exec.siteVisits;
      totalBrokers += exec.brokersAdded;
      totalCps += exec.cpsAdded;
      totalBookings += exec.bookings;
    }

    final series = [
      {"name": "Meetings", "total": totalMeetings, "color": colors[0]},
      {"name": "Site Visits", "total": totalVisits, "color": colors[1]},
      {"name": "Brokers Added", "total": totalBrokers, "color": colors[2]},
      {"name": "CPs Added", "total": totalCps, "color": colors[3]},
      {"name": "Bookings", "total": totalBookings, "color": colors[4]},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: _sectionCardDecoration(context),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            _buildSectionHeader(
              context: context,
              icon: LucideIcons.users,
              title: "Sourcing Team Performance",
              tagline:
                  "Executive-wise meetings, visits, network growth and conversions",
              gradientColors: isDark
                  ? [const Color(0xFF0C4A6E), const Color(0xFF0369A1)]
                  : [const Color(0xFFF0F9FF), const Color(0xFFE0F2FE)],
              chips: [
                _buildFilterPill(
                  bgColor: const Color(0xFFEFF6FF),
                  borderColor: const Color(0xFFBFDBFE),
                  textColor: const Color(0xFF1D4ED8),
                  child: Text("🏅 ${teamData.length} Sourcing Executives"),
                  // fontSize: 12,
                ),
                _buildFilterPill(
                  bgColor: const Color(0xFFECFDF5),
                  borderColor: const Color(0xFFA7F3D0),
                  textColor: const Color(0xFF047857),
                  child: Text("📈 $totalBookings Bookings"),
                  // fontSize: 12,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 12, 12, 12),
              child: Column(
                children: [
                  SizedBox(
                    height: 200,
                    child: BarChart(
                      BarChartData(
                        maxY: 80,
                        alignment: BarChartAlignment.spaceAround,
                        barTouchData: BarTouchData(
                          touchCallback:
                              (FlTouchEvent event, barTouchResponse) {
                                if (!event.isInterestedForInteractions ||
                                    barTouchResponse == null ||
                                    barTouchResponse.spot == null) {
                                  return;
                                }
                                final touchedIdx =
                                    barTouchResponse.spot!.touchedBarGroupIndex;
                                if (touchedIdx == -1 ||
                                    touchedIdx >= teamData.length) {
                                  return;
                                }

                                _tooltipTimer?.cancel();
                                setState(() {
                                  _touchedIndex = touchedIdx;
                                });

                                _tooltipTimer = Timer(
                                  const Duration(seconds: 3),
                                  () {
                                    if (mounted) {
                                      setState(() {
                                        _touchedIndex = -1;
                                        widget.onNavigateToLead?.call('', '');
                                      });
                                    }
                                  },
                                );
                              },
                          touchTooltipData: BarTouchTooltipData(
                            getTooltipColor: (_) => Colors.white,
                            tooltipBorderRadius: BorderRadius.circular(12),
                            tooltipPadding: const EdgeInsets.all(12),
                            tooltipBorder: const BorderSide(
                              color: Color(0xFFE2E8F0),
                              width: 1,
                            ),
                            fitInsideHorizontally: true,
                            fitInsideVertically: true,
                            getTooltipItem: (group, groupIndex, rod, rodIndex) {
                              if (groupIndex != _touchedIndex) return null;
                              if (rodIndex != 0) return null;
                              final exec = teamData[groupIndex];
                              return BarTooltipItem(
                                '',
                                const TextStyle(),
                                textAlign: TextAlign.left,
                                children: [
                                  TextSpan(
                                    text: "${exec.name}\n",
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10,
                                      height: 1.5,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "Meetings : ${exec.meetings}\n",
                                    style: const TextStyle(
                                      color: Color(0xFF3B82F6),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 9,
                                      height: 1.5,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "Site Visits : ${exec.siteVisits}\n",
                                    style: const TextStyle(
                                      color: Color(0xFF10B981),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 9,
                                      height: 1.5,
                                    ),
                                  ),
                                  TextSpan(
                                    text:
                                        "Brokers Added : ${exec.brokersAdded}\n",
                                    style: const TextStyle(
                                      color: Color(0xFF8B5CF6),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 9,
                                      height: 1.5,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "CPs Added : ${exec.cpsAdded}\n",
                                    style: const TextStyle(
                                      color: Color(0xFFF59E0B),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 9,
                                      height: 1.5,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "Bookings : ${exec.bookings}",
                                    style: const TextStyle(
                                      color: Color(0xFFEC4899),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 9,
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: false,
                          horizontalInterval: 10,
                          getDrawingHorizontalLine: (val) => FlLine(
                            color: Colors.grey.withAlpha(20),
                            strokeWidth: 1,
                          ),
                        ),
                        titlesData: FlTitlesData(
                          show: true,
                          rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (double val, TitleMeta meta) {
                                final idx = val.toInt();
                                if (idx >= 0 && idx < teamData.length) {
                                  final fullName = teamData[idx].name;
                                  final firstName = fullName.split(" ")[0];
                                  return SideTitleWidget(
                                    meta: meta,
                                    child: Text(
                                      firstName,
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.grey[600],
                                        fontFamily: GoogleFonts.getFont(
                                          "Montserrat",
                                        ).fontFamily,
                                      ),
                                    ),
                                  );
                                }
                                return const SizedBox();
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 22,
                              getTitlesWidget: (double val, TitleMeta meta) {
                                return Text(
                                  val.toInt().toString(),
                                  style: TextStyle(
                                    fontSize: 9,
                                    color: Colors.grey[600],
                                    fontFamily: GoogleFonts.getFont(
                                      "Montserrat",
                                    ).fontFamily,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        borderData: FlBorderData(
                          show: true,
                          border: Border(
                            left: BorderSide(
                              color: Colors.grey[400]!,
                              width: 1.5,
                            ),
                            bottom: BorderSide(
                              color: Colors.grey[400]!,
                              width: 1.5,
                            ),
                          ),
                        ),
                        rangeAnnotations: RangeAnnotations(
                          verticalRangeAnnotations: _touchedIndex != -1
                              ? () {
                                  final bounds = _teamBarHighlightBounds(
                                    _touchedIndex,
                                    teamData.length,
                                  );
                                  return [
                                    VerticalRangeAnnotation(
                                      x1: bounds.x1,
                                      x2: bounds.x2,
                                      color: const Color(0xFFF3F4F6),
                                    ),
                                  ];
                                }()
                              : [],
                        ),
                        barGroups: List.generate(teamData.length, (idx) {
                          final exec = teamData[idx];
                          const barTopRadius = BorderRadius.only(
                            topLeft: Radius.circular(3),
                            topRight: Radius.circular(3),
                          );
                          return BarChartGroupData(
                            x: idx,
                            barsSpace: 2,
                            showingTooltipIndicators: idx == _touchedIndex
                                ? [0]
                                : const [],
                            barRods: [
                              BarChartRodData(
                                toY: exec.meetings.toDouble(),
                                color: colors[0],
                                width: 4,
                                borderRadius: barTopRadius,
                                backDrawRodData: BackgroundBarChartRodData(
                                  show: idx == _touchedIndex,
                                  toY: 80,
                                  color: const Color(0xFFF3F4F6),
                                ),
                              ),
                              BarChartRodData(
                                toY: exec.siteVisits.toDouble(),
                                color: colors[1],
                                width: 4,
                                borderRadius: barTopRadius,
                                backDrawRodData: BackgroundBarChartRodData(
                                  show: idx == _touchedIndex,
                                  toY: 80,
                                  color: const Color(0xFFF3F4F6),
                                ),
                              ),
                              BarChartRodData(
                                toY: exec.brokersAdded.toDouble(),
                                color: colors[2],
                                width: 4,
                                borderRadius: barTopRadius,
                                backDrawRodData: BackgroundBarChartRodData(
                                  show: idx == _touchedIndex,
                                  toY: 80,
                                  color: const Color(0xFFF3F4F6),
                                ),
                              ),
                              BarChartRodData(
                                toY: exec.cpsAdded.toDouble(),
                                color: colors[3],
                                width: 4,
                                borderRadius: barTopRadius,
                                backDrawRodData: BackgroundBarChartRodData(
                                  show: idx == _touchedIndex,
                                  toY: 80,
                                  color: const Color(0xFFF3F4F6),
                                ),
                              ),
                              BarChartRodData(
                                toY: exec.bookings.toDouble(),
                                color: colors[4],
                                width: 4,
                                borderRadius: barTopRadius,
                                backDrawRodData: BackgroundBarChartRodData(
                                  show: idx == _touchedIndex,
                                  toY: 80,
                                  color: const Color(0xFFF3F4F6),
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Divider(
                    height: 12,
                    color: AppTheme.borderOfBorder(context).withAlpha(50),
                  ),
                  // Custom legend with totals
                  Builder(
                    builder: (context) {
                      Widget buildLegendItem(Map<String, dynamic> item) {
                        final Color itemColor = item["color"] as Color;
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.withAlpha(15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: itemColor,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  item["name"] as String,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.textPrimaryOf(context),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "${item["total"]}",
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  color: itemColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      return Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: buildLegendItem(series[0])),
                              const SizedBox(width: 4),
                              Expanded(child: buildLegendItem(series[1])),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(child: buildLegendItem(series[2])),
                              const SizedBox(width: 4),
                              Expanded(child: buildLegendItem(series[3])),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(child: buildLegendItem(series[4])),
                              const SizedBox(width: 4),
                              Expanded(child: SizedBox()),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTodaysVisits(
    BuildContext context,
    List<TodayVisitRecord> visits,
  ) {
    final isDark = AppTheme.isDark(context);

    // Unique counts
    final uniqueCps = visits.map((v) => v.cp).toSet().length;
    final uniqueFirms = visits.map((v) => v.sub).toSet().length;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: _sectionCardDecoration(context),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            _buildSectionHeader(
              context: context,
              icon: LucideIcons.calendarCheck,
              title: "Today's Visits",
              tagline: "Site visits scheduled today from your channel partners",
              gradientColors: isDark
                  ? [const Color(0xFF1E1B4B), const Color(0xFF172554)]
                  : [
                      const Color(0xFFEEF2FF),
                      const Color(0xFFEFF6FF),
                      const Color(0xFFF0F9FF),
                    ],
              chips: [
                _buildFilterPill(
                  bgColor: const Color(0xFFEFF6FF),
                  borderColor: const Color(0xFFBFDBFE),
                  textColor: const Color(0xFF1D4ED8),
                  child: Text("📅 ${visits.length} Visits Today"),
                  //fontSize: 12,
                ),
                _buildFilterPill(
                  bgColor: const Color(0xFFF5F3FF),
                  borderColor: const Color(0xFFDDD6FE),
                  textColor: const Color(0xFF6D28D9),
                  child: Text("👥 $uniqueCps Channel Partners"),
                  //fontSize: 12,
                ),
                _buildFilterPill(
                  bgColor: const Color(0xFFECFDF5),
                  borderColor: const Color(0xFFA7F3D0),
                  textColor: const Color(0xFF047857),
                  child: Text("🏢 $uniqueFirms CP Firms"),
                  // fontSize: 12,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  // Search Bar
                  Container(
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.grey.withAlpha(20),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppTheme.borderOf(context).withAlpha(30),
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        const Icon(
                          LucideIcons.search,
                          size: 14,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            onChanged: (val) {
                              setState(() {
                                _visitSearchQuery = val;
                              });
                            },
                            style: TextStyle(
                              fontSize: 11,
                              color: AppTheme.textPrimaryOf(context),
                            ),
                            decoration: const InputDecoration(
                              hintText:
                                  "Search lead, owner, project or partner...",
                              hintStyle: TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Visits list
                  visits.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Text(
                            _visitSearchQuery.trim().isNotEmpty
                                ? "No visits match your search."
                                : "No visits match your filters.",
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        )
                      : Container(
                          constraints: const BoxConstraints(maxHeight: 520),
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: visits.length,
                            itemBuilder: (context, idx) {
                              final v = visits[idx];
                              return GestureDetector(
                                onTap: () =>
                                    widget.onNavigateToLead?.call('', ''),
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color(0xFF1E293B)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: AppTheme.borderOfBorder(
                                        context,
                                      ).withAlpha(80),
                                      width: 1,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withAlpha(
                                          isDark ? 30 : 8,
                                        ),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFEFF6FF),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              border: Border.all(
                                                color: const Color(0xFFBFDBFE),
                                              ),
                                            ),
                                            child: Row(
                                              children: [
                                                const Icon(
                                                  LucideIcons.clock,
                                                  size: 11,
                                                  color: Color(0xFF1D4ED8),
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  v.time,
                                                  style: const TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                    color: Color(0xFF1D4ED8),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFF5F3FF),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              border: Border.all(
                                                color: const Color(0xFFDDD6FE),
                                              ),
                                            ),
                                            child: const Text(
                                              "Channel Partner",
                                              style: TextStyle(
                                                fontSize: 9,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF6D28D9),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        v.lead,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.textPrimaryOf(
                                            context,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      GridView.count(
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        crossAxisCount: 2,
                                        childAspectRatio: 5.5,
                                        crossAxisSpacing: 8,
                                        mainAxisSpacing: 6,
                                        children: [
                                          _buildVisitField(
                                            context,
                                            LucideIcons.user,
                                            v.owner,
                                            Colors.grey,
                                          ),
                                          _buildVisitField(
                                            context,
                                            LucideIcons.mapPin,
                                            v.project,
                                            const Color(0xFF10B981),
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          _buildVisitField(
                                            context,
                                            LucideIcons.building2,
                                            v.sub,
                                            Colors.grey,
                                          ),
                                          _buildVisitField(
                                            context,
                                            LucideIcons.userCheck,
                                            v.cp,
                                            const Color(0xFF8B5CF6),
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVisitField(
    BuildContext context,
    IconData icon,
    String value,
    Color iconColor, {
    double fontSize = 10.5,
    FontWeight? fontWeight,
  }) {
    final isDark = AppTheme.isDark(context);
    final isHighlighted = iconColor != Colors.grey;
    return Row(
      children: [
        Icon(icon, size: 13, color: iconColor),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight:
                  fontWeight ??
                  (isHighlighted ? FontWeight.bold : FontWeight.w500),
              color: isHighlighted
                  ? (isDark ? Colors.white : const Color(0xFF0F172A))
                  : (isDark ? Colors.grey[400] : const Color(0xFF64748B)),
              fontFamily: GoogleFonts.getFont("Montserrat").fontFamily,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  void _showFilterDrawer() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return _FilterBottomSheetContent(
          selectedProjects: _selectedProjects,
          selectedUsers: _selectedUsers,
          selectedPeriod: _selectedPeriod,
          visibleCharts: _visibleCharts,
          onApply: (projects, users, period, charts) {
            setState(() {
              _selectedProjects = projects;
              _selectedUsers = users;
              _selectedPeriod = period;
              _visibleCharts = charts;
            });
          },
        );
      },
    );
  }
}

class _FilterBottomSheetContent extends StatefulWidget {
  final List<String> selectedProjects;
  final List<String> selectedUsers;
  final String selectedPeriod;
  final List<String> visibleCharts;
  final Function(
    List<String> projects,
    List<String> users,
    String period,
    List<String> charts,
  )
  onApply;

  const _FilterBottomSheetContent({
    required this.selectedProjects,
    required this.selectedUsers,
    required this.selectedPeriod,
    required this.visibleCharts,
    required this.onApply,
  });

  @override
  State<_FilterBottomSheetContent> createState() =>
      _FilterBottomSheetContentState();
}

class _FilterBottomSheetContentState extends State<_FilterBottomSheetContent> {
  String _activeTab = "projects";
  late List<String> _tempProjects;
  late List<String> _tempUsers;
  late String _tempPeriod;
  late List<String> _tempCharts;

  String _projectSearch = "";
  String _userSearch = "";

  final List<Map<String, String>> _allChartsList = [
    {
      "key": "meetings_overview",
      "label": "Meeting Status Overview",
      "tag": "Meetings",
    },
    {
      "key": "walkins_stages",
      "label": "Walk in Leads by Stages",
      "tag": "Walkins",
    },
    {
      "key": "cp_lead_status",
      "label": "Current CP Lead Status",
      "tag": "Leads",
    },
    {
      "key": "active_cp_perf",
      "label": "Active CP Performance",
      "tag": "Performance",
    },
    {
      "key": "incentive_targets",
      "label": "Target vs Achieved & Incentive",
      "tag": "Targets",
    },
    {"key": "team_perf", "label": "Sourcing Team Performance", "tag": "Team"},
    {"key": "todays_visits", "label": "Today's Visits", "tag": "Visits"},
  ];

  @override
  void initState() {
    super.initState();
    _tempProjects = List.from(widget.selectedProjects);
    _tempUsers = List.from(widget.selectedUsers);
    _tempPeriod = widget.selectedPeriod;
    _tempCharts = List.from(widget.visibleCharts);
  }

  @override
  Widget build(BuildContext context) {
    /*   final isDark = AppTheme.isDark(context);
    final cardColor = AppTheme.cardOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context); */

    // Filter projects and users lists based on search
    final filteredProjects = SourcingDashboardData.projectsList
        .where((p) => p.toLowerCase().contains(_projectSearch.toLowerCase()))
        .toList();

    final filteredUsers = SourcingDashboardData.usersList
        .where((u) => u.name.toLowerCase().contains(_userSearch.toLowerCase()))
        .toList();

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      child: Column(
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha(60),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        LucideIcons.folderOpen,
                        size: 14,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      "Sourcing Dashboard Filters",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimaryOf(context),
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red.withAlpha(20),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      LucideIcons.x,
                      size: 16,
                      color: Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Tab selectors
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha(20),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  _buildTabButton(
                    "projects",
                    "Projects",
                    LucideIcons.folderOpen,
                    _tempProjects.length,
                  ),
                  _buildTabButton(
                    "users",
                    "Users",
                    LucideIcons.users,
                    _tempUsers.length,
                  ),
                  _buildTabButton("period", "Period", LucideIcons.clock, null),
                  _buildTabButton(
                    "charts",
                    "Charts",
                    LucideIcons.eye,
                    _tempCharts.length,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Tab content area
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _buildTabContent(filteredProjects, filteredUsers),
            ),
          ),

          // Footer
          Container(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom > 0
                  ? MediaQuery.of(context).padding.bottom + 8
                  : 16,
              top: 12,
              left: 16,
              right: 16,
            ),
            decoration: BoxDecoration(
              color: AppTheme.isDark(context)
                  ? AppTheme.darkSurface.withAlpha(230)
                  : AppTheme.cardOf(context).withAlpha(248),
              border: Border(
                top: BorderSide(
                  color: AppTheme.borderOf(
                    context,
                  ).withAlpha(AppTheme.isDark(context) ? 200 : 230),
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _resetFilters,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: const BorderSide(color: Color(0xFF3B82F6)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      "Reset",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3B82F6),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onApply(
                        _tempProjects,
                        _tempUsers,
                        _tempPeriod,
                        _tempCharts,
                      );
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      backgroundColor: const Color(0xFF3B82F6),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      "Apply Filters",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(
    String tabId,
    String label,
    IconData icon,
    int? count,
  ) {
    final isActive = _activeTab == tabId;
    final colorMap = {
      "projects": const Color(0xFF8B5CF6),
      "users": const Color(0xFF3B82F6),
      "period": const Color(0xFFF59E0B),
      "charts": const Color(0xFF10B981),
    };
    final activeColor = colorMap[tabId]!;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _activeTab = tabId),
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: isActive
                ? [const BoxShadow(color: Colors.black12, blurRadius: 2)]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 11, color: isActive ? activeColor : Colors.grey),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: isActive ? activeColor : Colors.grey,
                ),
              ),
              if (count != null) ...[
                const SizedBox(width: 3),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? activeColor.withAlpha(30)
                        : Colors.grey.withAlpha(20),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    "$count",
                    style: TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                      color: isActive ? activeColor : Colors.grey,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent(
    List<String> filteredProjects,
    List<FilterUser> filteredUsers,
  ) {
    /*  final isDark = AppTheme.isDark(context);
    final textSecondary = AppTheme.textSecondaryOf(context); */

    if (_activeTab == "projects") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Info banner
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F3FF),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFDDD6FE)),
            ),
            child: Row(
              children: const [
                Icon(
                  LucideIcons.folderOpen,
                  size: 14,
                  color: Color(0xFF7C3AED),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Tip: Select projects to filter dashboard data. Use Select All to include every project at once.",
                    style: TextStyle(fontSize: 10, color: Color(0xFF6D28D9)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Search
          _buildSearchField(
            value: _projectSearch,
            hint: "Search Projects...",
            onChanged: (val) => setState(() => _projectSearch = val),
          ),
          const SizedBox(height: 10),

          // Toggle All
          _buildToggleAllRow(
            label: "Select All Projects",
            isSelected:
                _tempProjects.length ==
                SourcingDashboardData.projectsList.length,
            count: SourcingDashboardData.projectsList.length,
            onTap: () {
              setState(() {
                if (_tempProjects.length ==
                    SourcingDashboardData.projectsList.length) {
                  _tempProjects.clear();
                } else {
                  _tempProjects = List.from(SourcingDashboardData.projectsList);
                }
              });
            },
          ),

          // Checkbox list
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredProjects.length,
            itemBuilder: (context, idx) {
              final p = filteredProjects[idx];
              final isSel = _tempProjects.includes(p);
              final initials =
                  p.substring(0, 1) +
                  (p.split(' ').length > 1
                      ? p.split(' ')[1].substring(0, 1)
                      : '');

              return Container(
                margin: const EdgeInsets.only(bottom: 6),
                child: InkWell(
                  onTap: () {
                    setState(() {
                      if (isSel) {
                        _tempProjects.remove(p);
                      } else {
                        _tempProjects.add(p);
                      }
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isSel
                          ? const Color(0xFFF5F3FF)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSel
                            ? const Color(0xFFC084FC)
                            : AppTheme.borderOf(context).withAlpha(30),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: isSel
                                ? const Color(0xFF7C3AED)
                                : Colors.transparent,
                            border: Border.all(
                              color: isSel
                                  ? const Color(0xFF7C3AED)
                                  : Colors.grey,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: isSel
                              ? const Icon(
                                  LucideIcons.check,
                                  size: 12,
                                  color: Colors.white,
                                )
                              : null,
                        ),
                        const SizedBox(width: 10),
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFC084FC), Color(0xFF7C3AED)],
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            initials,
                            style: const TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            p,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      );
    }

    if (_activeTab == "users") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Info banner
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFBFDBFE)),
            ),
            child: Row(
              children: const [
                Icon(LucideIcons.users, size: 14, color: Color(0xFF1D4ED8)),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Tip: Filter by team members to view their individual performance. Search by name or role to find users quickly.",
                    style: TextStyle(fontSize: 10, color: Color(0xFF1E40AF)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Search
          _buildSearchField(
            value: _userSearch,
            hint: "Search Users...",
            onChanged: (val) => setState(() => _userSearch = val),
          ),
          const SizedBox(height: 10),

          // Toggle All
          _buildToggleAllRow(
            label: "Select All Users",
            isSelected:
                _tempUsers.length == SourcingDashboardData.usersList.length,
            count: SourcingDashboardData.usersList.length,
            onTap: () {
              setState(() {
                if (_tempUsers.length ==
                    SourcingDashboardData.usersList.length) {
                  _tempUsers.clear();
                } else {
                  _tempUsers = SourcingDashboardData.usersList
                      .map((u) => u.name)
                      .toList();
                }
              });
            },
          ),

          // Checkbox list
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredUsers.length,
            itemBuilder: (context, idx) {
              final u = filteredUsers[idx];
              final isSel = _tempUsers.contains(u.name);

              return Container(
                margin: const EdgeInsets.only(bottom: 6),
                child: InkWell(
                  onTap: () {
                    setState(() {
                      if (isSel) {
                        _tempUsers.remove(u.name);
                      } else {
                        _tempUsers.add(u.name);
                      }
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isSel
                          ? const Color(0xFFEFF6FF)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSel
                            ? const Color(0xFF60A5FA)
                            : AppTheme.borderOf(context).withAlpha(30),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: isSel
                                ? const Color(0xFF2563EB)
                                : Colors.transparent,
                            border: Border.all(
                              color: isSel
                                  ? const Color(0xFF2563EB)
                                  : Colors.grey,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: isSel
                              ? const Icon(
                                  LucideIcons.check,
                                  size: 12,
                                  color: Colors.white,
                                )
                              : null,
                        ),
                        const SizedBox(width: 10),
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: u.color,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            u.initials,
                            style: const TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            u.name,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (u.you) ...[
                          const SizedBox(width: 4),
                          const Text(
                            "(You)",
                            style: TextStyle(fontSize: 10, color: Colors.grey),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      );
    }

    if (_activeTab == "period") {
      final periods = {
        "Current": ["Today", "This Week", "This Month", "This Year"],
        "Past": [
          "Yesterday",
          "Last Week",
          "Last 10 Days",
          "Last Month",
          "Last 30 Days",
          "Last 60 Days",
          "Last 90 Days",
          "Last 180 Days",
          "Last 365 Days",
          "This Quarter",
          "Last Quarter",
          "Last Year",
          "All Time",
        ],
      };

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Info banner
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFBEB),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFFDE68A)),
            ),
            child: Row(
              children: const [
                Icon(LucideIcons.clock, size: 14, color: Color(0xFFD97706)),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Tip: Select a time period to filter dashboard data. Use Custom Range for specific dates.",
                    style: TextStyle(fontSize: 10, color: Color(0xFFB45309)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          ...periods.entries.map((entry) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.key,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 5,
                  ),
                  itemCount: entry.value.length,
                  itemBuilder: (context, idx) {
                    final p = entry.value[idx];
                    final isSel = _tempPeriod == p;

                    return InkWell(
                      onTap: () => setState(() => _tempPeriod = p),
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSel
                              ? const Color(0xFF2563EB)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSel
                                ? const Color(0xFF2563EB)
                                : AppTheme.borderOfBorder(
                                    context,
                                  ).withAlpha(50),
                          ),
                        ),
                        child: Text(
                          p,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: isSel
                                ? Colors.white
                                : AppTheme.textPrimaryOf(context),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 14),
              ],
            );
          }).toList(),

          const Text(
            "Custom",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 6),
          InkWell(
            onTap: () => setState(() => _tempPeriod = "Custom Range"),
            child: Container(
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _tempPeriod == "Custom Range"
                    ? const Color(0xFF2563EB)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: _tempPeriod == "Custom Range"
                      ? const Color(0xFF2563EB)
                      : AppTheme.borderOfBorder(context).withAlpha(50),
                ),
              ),
              child: Text(
                "Custom Range",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: _tempPeriod == "Custom Range"
                      ? Colors.white
                      : AppTheme.textPrimaryOf(context),
                ),
              ),
            ),
          ),
        ],
      );
    }

    if (_activeTab == "charts") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Info banner
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFECFDF5),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFA7F3D0)),
            ),
            child: Row(
              children: [
                const Icon(LucideIcons.eye, size: 14, color: Color(0xFF047857)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Tip: Toggle charts to show or hide them on the dashboard. ${_tempCharts.length} of ${_allChartsList.length} charts visible.",
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF065F46),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          ..._allChartsList.map((c) {
            final isVisible = _tempCharts.contains(c["key"]!);
            return Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: isVisible ? const Color(0xFFECFDF5) : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isVisible
                      ? const Color(0xFFA7F3D0)
                      : AppTheme.borderOf(context).withAlpha(30),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isVisible ? LucideIcons.eye : LucideIcons.eyeOff,
                    size: 14,
                    color: isVisible ? const Color(0xFF047857) : Colors.grey,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          c["label"]!,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 1,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.withAlpha(20),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            c["tag"]!,
                            style: const TextStyle(
                              fontSize: 7,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch.adaptive(
                    value: isVisible,
                    activeColor: const Color(0xFF3B82F6),
                    onChanged: (val) {
                      setState(() {
                        if (val) {
                          _tempCharts.add(c["key"]!);
                        } else {
                          _tempCharts.remove(c["key"]!);
                        }
                      });
                    },
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      );
    }

    return const SizedBox();
  }

  Widget _buildSearchField({
    required String value,
    required String hint,
    required ValueChanged<String> onChanged,
  }) {
    return Container(
      height: 38,
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(20),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.borderOf(context).withAlpha(30)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          const Icon(LucideIcons.search, size: 14, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              style: TextStyle(
                fontSize: 11,
                color: AppTheme.textPrimaryOf(context),
              ),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(fontSize: 11, color: Colors.grey),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleAllRow({
    required String label,
    required bool isSelected,
    required int count,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF3B82F6)
                    : Colors.transparent,
                border: Border.all(
                  color: isSelected ? const Color(0xFF3B82F6) : Colors.grey,
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child: isSelected
                  ? const Icon(LucideIcons.check, size: 12, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              "$count",
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3B82F6),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _resetFilters() {
    setState(() {
      _tempProjects = List.from(SourcingDashboardData.projectsList);
      _tempUsers = SourcingDashboardData.usersList.map((u) => u.name).toList();
      _tempPeriod = "All Time";
      _tempCharts = _allChartsList.map((c) => c["key"]!).toList();
    });
  }
}

extension ListIncludes<T> on List<T> {
  bool includes(T item) => contains(item);
}

class StatusChartItem {
  final String name;
  final int value;
  final Color color;

  const StatusChartItem({
    required this.name,
    required this.value,
    required this.color,
  });
}

class StatusOverviewChart extends StatefulWidget {
  final List<StatusChartItem> data;
  final String title;
  final String centerValue;
  final String subtitle;
  final double height;
  final double centerSpaceRadius;
  final double sliceRadius;
  final double touchedSliceRadius;
  final double valueFontSize;
  final Color? centerValueColor;
  final List<Color>? gradientColors;
  final double startDegreeOffset;
  final double sectionsSpace;
  final List<int>? drawOrder;
  final bool useCardLegend;
  final ValueChanged<String>? onTapSlice;

  const StatusOverviewChart({
    super.key,
    required this.data,
    required this.title,
    required this.centerValue,
    required this.subtitle,
    this.height = 250,
    this.centerSpaceRadius = 75,
    this.sliceRadius = 40,
    this.touchedSliceRadius = 48,
    this.valueFontSize = 32,
    this.centerValueColor,
    this.gradientColors,
    this.startDegreeOffset = 0,
    this.sectionsSpace = 2,
    this.drawOrder,
    this.useCardLegend = false,
    this.onTapSlice,
  });

  @override
  State<StatusOverviewChart> createState() => _StatusOverviewChartState();
}

class _StatusOverviewChartState extends State<StatusOverviewChart> {
  final int _touchedIndex = -1;
  Timer? _tooltipTimer;

  @override
  void dispose() {
    _tooltipTimer?.cancel();
    super.dispose();
  }

  Widget _gradientText(
    String text, {
    required List<Color> colors,
    required double fontSize,
    FontWeight fontWeight = FontWeight.bold,
  }) {
    return ShaderMask(
      shaderCallback: (bounds) =>
          LinearGradient(colors: colors).createShader(bounds),
      child: Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildLegendItem({
    required BuildContext context,
    required String name,
    required int value,
    required int total,
    required Color color,
    double nameFontSize = 12,
  }) {
    final pct = total > 0 ? ((value / total) * 100).toStringAsFixed(1) : '0.0';
    if (widget.useCardLegend) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppTheme.textFieldBgOf(context),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.borderOf(context)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: CommonUI.getFontSize(
                        context,
                        min: 9.0,
                        max: 12.0,
                      ),
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimaryOf(context),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$value · $pct%',
                    style: TextStyle(
                      fontSize: CommonUI.getFontSize(
                        context,
                        min: 9.0,
                        max: 10.0,
                      ),
                      fontWeight: FontWeight.w500,
                      color: AppTheme.textSecondaryOf(context),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    } else {
      return Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                fontSize: nameFontSize,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimaryOf(context),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            '$value · $pct%',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: AppTheme.textSecondaryOf(context),
            ),
          ),
        ],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme.isDark(context);
    final textSecondary = AppTheme.textSecondaryOf(context);
    final data = widget.data;
    final total = data.fold(0, (sum, item) => sum + item.value);

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          SizedBox(
            height: widget.height,
            child: Stack(
              children: [
                Builder(
                  builder: (context) {
                    return PieChart(
                      PieChartData(
                        startDegreeOffset: widget.startDegreeOffset,
                        pieTouchData: PieTouchData(
                          touchCallback:
                              (FlTouchEvent event, pieTouchResponse) {
                                if (!event.isInterestedForInteractions ||
                                    pieTouchResponse == null ||
                                    pieTouchResponse.touchedSection == null) {
                                  return;
                                }
                                final touchedIdx = pieTouchResponse
                                    .touchedSection!
                                    .touchedSectionIndex;
                                if (touchedIdx == -1 ||
                                    touchedIdx >= data.length) {
                                  return;
                                }

                                var index =
                                    widget.drawOrder != null &&
                                        touchedIdx < widget.drawOrder!.length
                                    ? widget.drawOrder![touchedIdx]
                                    : touchedIdx;
                                if (event is FlTapUpEvent) {
                                  if (index < 0 || index >= data.length) {
                                    index = touchedIdx;
                                  }
                                  if (index >= 0 && index < data.length) {}
                                }
                                debugPrint("tapped ${data[index].name}");
                                widget.onTapSlice?.call(data[index].name);
                                _tooltipTimer?.cancel();
                                /* setState(() {
                                  _touchedIndex =
                                      widget.drawOrder != null &&
                                          touchedIdx < widget.drawOrder!.length
                                      ? widget.drawOrder![touchedIdx]
                                      : touchedIdx;
                                });
                                _tooltipTimer = Timer(
                                  const Duration(seconds: 2),
                                  () {
                                    if (mounted) {
                                      setState(() {
                                        _touchedIndex = -1;
                                      });
                                    }
                                  },
                                ); */
                              },
                        ),
                        sectionsSpace: widget.sectionsSpace,
                        centerSpaceRadius: widget.centerSpaceRadius,
                        sections: List.generate(data.length, (i) {
                          final originalIndex =
                              widget.drawOrder != null &&
                                  i < widget.drawOrder!.length
                              ? widget.drawOrder![i]
                              : i;
                          final s = data[originalIndex];
                          final isTouched = originalIndex == _touchedIndex;
                          final radius = isTouched
                              ? widget.touchedSliceRadius
                              : widget.sliceRadius;
                          return PieChartSectionData(
                            color: s.color,
                            value: s.value.toDouble().clamp(
                              0.01,
                              double.infinity,
                            ),
                            radius: radius,
                            showTitle: false,
                          );
                        }),
                      ),
                    );
                  },
                ),
                if (_touchedIndex != -1 && _touchedIndex < data.length)
                  Positioned(
                    left: 12,
                    top: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1E293B) : Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(isDark ? 50 : 15),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                        border: Border.all(
                          color: AppTheme.borderOf(context).withAlpha(40),
                        ),
                      ),
                      child: Builder(
                        builder: (context) {
                          final s = data[_touchedIndex];
                          final pct = total > 0
                              ? ((s.value / total) * 100).toStringAsFixed(1)
                              : "0.0";
                          return Text(
                            "${s.name} : ${s.value} ($pct%)",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimaryOf(context),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        widget.title,
                        style: TextStyle(
                          fontSize: widget.height < 200 ? 9 : 10,
                          fontWeight: FontWeight.bold,
                          color: textSecondary,
                          letterSpacing: widget.height < 200 ? 1 : 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      widget.gradientColors != null
                          ? _gradientText(
                              widget.centerValue,
                              colors: widget.gradientColors!,
                              fontSize: widget.valueFontSize,
                              fontWeight: FontWeight.w800,
                            )
                          : Text(
                              widget.centerValue,
                              style: TextStyle(
                                fontSize: widget.valueFontSize,
                                fontWeight: FontWeight.w900,
                                color:
                                    widget.centerValueColor ??
                                    const Color(0xFFE11D48),
                              ),
                            ),
                      const SizedBox(height: 2),
                      Text(
                        widget.subtitle,
                        style: TextStyle(
                          fontSize: widget.height < 200 ? 9 : 11,
                          color: textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Column(
            children: List.generate((data.length / 2).ceil(), (rowIndex) {
              final firstIdx = rowIndex * 2;
              final secondIdx = firstIdx + 1;
              final isLastRow = rowIndex == (data.length / 2).ceil() - 1;

              return Padding(
                padding: EdgeInsets.only(bottom: isLastRow ? 0 : 8),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildLegendItem(
                        context: context,
                        name: data[firstIdx].name,
                        value: data[firstIdx].value,
                        total: total,
                        color: data[firstIdx].color,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: secondIdx < data.length
                          ? _buildLegendItem(
                              context: context,
                              name: data[secondIdx].name,
                              value: data[secondIdx].value,
                              total: total,
                              color: data[secondIdx].color,
                            )
                          : const SizedBox(),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
