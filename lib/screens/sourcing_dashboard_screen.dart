import 'dart:async';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../theme/app_theme.dart';
import '../widgets/sourcing/sourcing_widgets.dart';
import '../widgets/themed_section_card.dart';

class SourcingDashboardScreen extends StatefulWidget {
  const SourcingDashboardScreen({super.key});

  @override
  State<SourcingDashboardScreen> createState() =>
      _SourcingDashboardScreenState();
}

class _SourcingDashboardScreenState extends State<SourcingDashboardScreen> {
  int _activeTabIndex = 0;
  String? _expandedChartId;
  int? _selectedCPIndex;
  Timer? _cpTooltipTimer;
  int? _selectedCommissionIndex;
  Timer? _commissionTooltipTimer;
  int? _selectedConversionIndex;
  Timer? _conversionTooltipTimer;
  int? _selectedTeamIndex;
  Timer? _teamTooltipTimer;
  int? _selectedWeeklyIndex;
  Timer? _weeklyTooltipTimer;

  @override
  void dispose() {
    _cpTooltipTimer?.cancel();
    _commissionTooltipTimer?.cancel();
    _conversionTooltipTimer?.cancel();
    _teamTooltipTimer?.cancel();
    _weeklyTooltipTimer?.cancel();
    super.dispose();
  }

  late final Map<String, _ChartFilterState> _chartFilters = {
    'cp': const _ChartFilterState(filter: _DateFilter.last7Days),
    'meeting': const _ChartFilterState(filter: _DateFilter.last7Days),
    'performers': const _ChartFilterState(filter: _DateFilter.last7Days),
    'commission': const _ChartFilterState(filter: _DateFilter.last7Days),
    'conversion': const _ChartFilterState(filter: _DateFilter.last7Days),
    'team': const _ChartFilterState(filter: _DateFilter.last7Days),
    'weekly': const _ChartFilterState(filter: _DateFilter.last7Days),
  };

  final List<_StatCardData> _stats = [
    _StatCardData(
      label: 'CP Firms',
      value: '45',
      change: '+12.3%',
      icon: LucideIcons.building2,
      primaryColor: AppTheme.blue500,
      secondaryColor: AppTheme.indigo600,
      backgroundColor: Color(0xFFEFF6FF),
      borderColor: Color(0xFFBFDBFE),
    ),
    _StatCardData(
      label: 'Active CPs',
      value: '124',
      change: '+8.7%',
      icon: LucideIcons.users,
      primaryColor: AppTheme.emerald500,
      secondaryColor: AppTheme.teal600,
      backgroundColor: Color(0xFFECFDF5),
      borderColor: Color(0xFFA7F3D0),
    ),
    _StatCardData(
      label: 'Total Meetings',
      value: '342',
      change: '+15.2%',
      icon: LucideIcons.calendar,
      primaryColor: AppTheme.violet500,
      secondaryColor: AppTheme.purple600,
      backgroundColor: Color(0xFFF5F3FF),
      borderColor: Color(0xFFDDD6FE),
    ),
    _StatCardData(
      label: 'Scheduled',
      value: '87',
      change: '+5.4%',
      icon: LucideIcons.clock,
      primaryColor: AppTheme.amber500,
      secondaryColor: AppTheme.orange600,
      backgroundColor: Color(0xFFFFFBEB),
      borderColor: Color(0xFFFDE68A),
    ),
    _StatCardData(
      label: 'Completed',
      value: '198',
      change: '+18.9%',
      icon: LucideIcons.checkCircle2,
      primaryColor: AppTheme.emerald500,
      secondaryColor: AppTheme.green600,
      backgroundColor: Color(0xFFF0FDF4),
      borderColor: Color(0xFFBBF7D0),
    ),
    _StatCardData(
      label: 'Conversion',
      value: '24.5%',
      change: '+3.2%',
      icon: LucideIcons.percent,
      primaryColor: AppTheme.rose500,
      secondaryColor: AppTheme.pink600,
      backgroundColor: Color(0xFFFFF1F2),
      borderColor: Color(0xFFFDA4AF),
    ),
  ];

  final List<_CPPerformanceData> _cpPerformanceData = [
    const _CPPerformanceData(name: 'Empire Realty', visits: 145, bookings: 28),
    const _CPPerformanceData(
      name: 'Prime Properties',
      visits: 120,
      bookings: 22,
    ),
    const _CPPerformanceData(
      name: 'Skyline Partners',
      visits: 95,
      bookings: 18,
    ),
    const _CPPerformanceData(
      name: 'Metro Associates',
      visits: 85,
      bookings: 15,
    ),
    const _CPPerformanceData(name: 'Urban Ventures', visits: 70, bookings: 12),
  ];

  final List<_MeetingStatusData> _meetingStatusData = [
    const _MeetingStatusData(
      name: 'Completed',
      value: 47,
      color: AppTheme.emerald500,
    ),
    const _MeetingStatusData(
      name: 'Scheduled',
      value: 21,
      color: AppTheme.blue500,
    ),
    const _MeetingStatusData(
      name: 'In Progress',
      value: 11,
      color: AppTheme.violet500,
    ),
    const _MeetingStatusData(
      name: 'Rescheduled',
      value: 8,
      color: AppTheme.amber500,
    ),
    const _MeetingStatusData(
      name: 'Cancelled',
      value: 14,
      color: Color(0xFFEF4444),
    ),
  ];

  final List<_PerformerData> _topPerformers = [
    const _PerformerData(
      name: 'Rajesh Kumar',
      bookings: 23,
      revenue: '₹5.8Cr',
      percentage: '26.4%',
      rank: 1,
    ),
    const _PerformerData(
      name: 'Priya Sharma',
      bookings: 19,
      revenue: '₹4.8Cr',
      percentage: '25%',
      rank: 2,
    ),
    const _PerformerData(
      name: 'Amit Patel',
      bookings: 17,
      revenue: '₹4.3Cr',
      percentage: '25%',
      rank: 3,
    ),
  ];

  final List<_PerformerData> _needsAttention = [
    const _PerformerData(
      name: 'Suresh Gupta',
      bookings: 4,
      revenue: '₹1.0Cr',
      percentage: '12.5%',
    ),
    const _PerformerData(
      name: 'Neha Reddy',
      bookings: 5,
      revenue: '₹1.3Cr',
      percentage: '13.9%',
    ),
    const _PerformerData(
      name: 'Kiran Desai',
      bookings: 6,
      revenue: '₹1.5Cr',
      percentage: '15%',
    ),
  ];

  final List<_CommissionData> _commissionData = [
    const _CommissionData(name: 'Rajesh Kumar', commission: 5200000),
    const _CommissionData(name: 'Empire Realty', commission: 4800000),
    const _CommissionData(name: 'Priya Sharma', commission: 4500000),
    const _CommissionData(name: 'Prime Properties', commission: 4200000),
    const _CommissionData(name: 'Amit Patel', commission: 3900000),
  ];

  final List<_ConversionData> _conversionData = [
    const _ConversionData(month: 'Jan', visitRate: 25, bookingRate: 75),
    const _ConversionData(month: 'Feb', visitRate: 28, bookingRate: 78),
    const _ConversionData(month: 'Mar', visitRate: 24, bookingRate: 72),
    const _ConversionData(month: 'Apr', visitRate: 30, bookingRate: 82),
    const _ConversionData(month: 'May', visitRate: 32, bookingRate: 85),
    const _ConversionData(month: 'Jun', visitRate: 28, bookingRate: 80),
  ];

  final List<_TeamPerformanceData> _teamPerformanceData = [
    const _TeamPerformanceData(
      name: 'Anil',
      meetings: 50,
      visits: 65,
      brokers: 8,
      bookings: 12,
    ),
    const _TeamPerformanceData(
      name: 'Deepa',
      meetings: 45,
      visits: 60,
      brokers: 15,
      bookings: 10,
    ),
    const _TeamPerformanceData(
      name: 'Rohan',
      meetings: 42,
      visits: 55,
      brokers: 5,
      bookings: 10,
    ),
    const _TeamPerformanceData(
      name: 'Sanjana',
      meetings: 40,
      visits: 52,
      brokers: 6,
      bookings: 8,
    ),
    const _TeamPerformanceData(
      name: 'Karthik',
      meetings: 35,
      visits: 48,
      brokers: 4,
      bookings: 7,
    ),
  ];

  final List<_WeeklyTrendData> _weeklyTrendData = [
    const _WeeklyTrendData(
      week: 'W1',
      scheduled: 18,
      completed: 15,
      cancelled: 2,
      rescheduled: 1,
    ),
    const _WeeklyTrendData(
      week: 'W2',
      scheduled: 24,
      completed: 20,
      cancelled: 2,
      rescheduled: 2,
    ),
    const _WeeklyTrendData(
      week: 'W3',
      scheduled: 28,
      completed: 24,
      cancelled: 2,
      rescheduled: 2,
    ),
    const _WeeklyTrendData(
      week: 'W4',
      scheduled: 22,
      completed: 18,
      cancelled: 2,
      rescheduled: 2,
    ),
    const _WeeklyTrendData(
      week: 'W5',
      scheduled: 26,
      completed: 22,
      cancelled: 2,
      rescheduled: 2,
    ),
    const _WeeklyTrendData(
      week: 'W6',
      scheduled: 30,
      completed: 25,
      cancelled: 3,
      rescheduled: 2,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.backgroundOf(context),
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SourcingHeader(
                title: 'Sourcing',
                subtitle: 'Lead Generation Hub',
              ),
              const SizedBox(height: 8),
              _buildStatsStrip(),
              const SizedBox(height: 16),
              _buildTabToggle(),
              const SizedBox(height: 16),
              if (_activeTabIndex == 0)
                _buildOverviewTab()
              else
                _buildAnalyticsTab(),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }

  double _cpCardHeight({required bool expanded}) {
    final rowHeight = expanded ? 28.0 : 22.0;
    final rowGap = expanded ? 11.0 : 8.0;
    final requiredChartHeight =
        _cpPerformanceData.length * (rowHeight + rowGap);
    final initialRequiredChartHeight =
        _cpPerformanceData.length * (rowHeight + rowGap) - 4.0;
    final chartBodyHeight = expanded
        ? (requiredChartHeight > 210.0 ? requiredChartHeight : 210.0)
        : initialRequiredChartHeight;
    const footerHeight = 48.0; // x-axis + legend area inside chart widget
    const cardChromeHeight = 52.0; // section title/subtitle spacing
    return chartBodyHeight + footerHeight + cardChromeHeight;
  }

  double _performersCardHeight({required bool expanded}) {
    final itemHeight = expanded ? 62.0 : 54.0;
    final itemGap = expanded ? 10.0 : 8.0;
    final topSectionHeight =
        26.0 +
        (_topPerformers.length * itemHeight) +
        (_topPerformers.length * itemGap);
    final lowSectionHeight =
        26.0 +
        (_needsAttention.length * itemHeight) +
        (_needsAttention.length * itemGap);
    final panelHeight = topSectionHeight > lowSectionHeight
        ? topSectionHeight
        : lowSectionHeight;
    const cardChromeHeight = 52.0;
    return panelHeight + cardChromeHeight;
  }

  double _commissionCardHeight({required bool expanded}) {
    final rowBottomPadding = expanded ? 12.0 : 10.0;
    final rowHeight = expanded ? 34.0 : 28.0;
    final requiredChartHeight =
        _commissionData.length * (rowHeight + rowBottomPadding);
    final initialRequiredChartHeight =
        _commissionData.length * (rowHeight + rowBottomPadding) - 4.0;
    final chartHeight = expanded
        ? (requiredChartHeight > 220.0 ? requiredChartHeight : 220.0)
        : initialRequiredChartHeight;
    return chartHeight + 96.0;
  }

  Widget _buildStatsStrip() {
    return SizedBox(
      height: 126,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: _stats.length,
        itemBuilder: (context, index) {
          final stat = _stats[index];
          return Container(
            width: 120,
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: stat.borderColor),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  stat.backgroundColor,
                  stat.backgroundColor.withAlpha(210),
                ],
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -8,
                  bottom: -8,
                  child: Icon(
                    stat.icon,
                    size: 44,
                    color: stat.primaryColor.withAlpha(30),
                  ),
                ),
                Positioned(
                  top: -12,
                  left: -12,
                  right: -12,
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(14),
                      ),
                      gradient: LinearGradient(
                        colors: [stat.primaryColor, stat.secondaryColor],
                      ),
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShaderMask(
                      shaderCallback: (bounds) => LinearGradient(
                        colors: [stat.primaryColor, stat.secondaryColor],
                      ).createShader(bounds),
                      child: Text(
                        stat.value,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      stat.label,
                      style: TextStyle(
                        color: AppTheme.textSecondaryOf(context),
                        fontWeight: FontWeight.w600,
                        fontSize: 10,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        const Icon(
                          LucideIcons.trendingUp,
                          size: 11,
                          color: AppTheme.emerald500,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          stat.change,
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppTheme.emerald500,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTabToggle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppTheme.borderOf(context).withAlpha(90),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            _buildTabItem(index: 0, label: 'Overview'),
            _buildTabItem(index: 1, label: 'Analytics'),
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem({required int index, required String label}) {
    final isActive = _activeTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _activeTabIndex = index),
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isActive ? AppTheme.cardOf(context) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isActive
                  ? AppTheme.textPrimaryOf(context)
                  : AppTheme.textSecondaryOf(context),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOverviewTab() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _buildCardWithFilter(
            chartId: 'cp',
            title: 'Channel Partner Performance',
            subtitle: 'Site visits and bookings by CP firms',
            accentGradient: const [AppTheme.blue500, AppTheme.indigo600],
            expandedHeight: _cpCardHeight(expanded: true),
            normalHeight: _cpCardHeight(expanded: false),
            childBuilder: (expanded) => _buildCPPerformanceChart(expanded),
          ),
          const SizedBox(height: 16),
          _buildCardWithFilter(
            chartId: 'meeting',
            title: 'Meeting Status Overview',
            subtitle: 'Complete breakdown of meeting status and progress',
            accentGradient: const [AppTheme.violet500, AppTheme.purple600],
            expandedHeight: 320,
            normalHeight: 280,
            childBuilder: (expanded) => _buildMeetingStatusChart(expanded),
          ),
          const SizedBox(height: 16),
          _buildCardWithFilter(
            chartId: 'performers',
            title: 'Top & Low Performers',
            subtitle: 'Performance comparison across channel partners',
            accentGradient: const [AppTheme.emerald500, AppTheme.teal600],
            expandedHeight: _performersCardHeight(expanded: true),
            normalHeight: _performersCardHeight(expanded: false),
            childBuilder: (expanded) => _buildPerformerPanels(expanded),
          ),
          const SizedBox(height: 26),
        ],
      ),
    );
  }

  Widget _buildAnalyticsTab() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _buildCardWithFilter(
            chartId: 'commission',
            title: 'Top Commission Earned',
            subtitle: 'Highest brokerage by brokers and CP firms',
            accentGradient: const [AppTheme.amber500, AppTheme.orange600],
            expandedHeight: _commissionCardHeight(expanded: true),
            normalHeight: _commissionCardHeight(expanded: false),
            childBuilder: (expanded) => _buildCommissionChart(expanded),
          ),
          const SizedBox(height: 16),
          _buildCardWithFilter(
            chartId: 'conversion',
            title: 'Booking & Visit Conversion',
            subtitle: 'Monthly trend of site visits to bookings',
            accentGradient: const [AppTheme.teal600, AppTheme.cyan500],
            expandedHeight: 290,
            normalHeight: 235,
            childBuilder: (expanded) => _buildConversionChart(expanded),
          ),
          const SizedBox(height: 16),
          _buildCardWithFilter(
            chartId: 'team',
            title: 'Sourcing Team Performance',
            subtitle: 'Executive-wise metrics and conversions',
            accentGradient: const [AppTheme.blue500, AppTheme.indigo600],
            expandedHeight: 335,
            normalHeight: 280,
            childBuilder: (expanded) => _buildTeamChart(expanded),
          ),
          const SizedBox(height: 16),
          _buildCardWithFilter(
            chartId: 'weekly',
            title: 'Meeting Tracker Weekly',
            subtitle: 'Weekly meeting scheduling and completion',
            accentGradient: const [AppTheme.violet500, AppTheme.purple600],
            expandedHeight: 320,
            normalHeight: 265,
            childBuilder: (expanded) => _buildWeeklyChart(expanded),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildCardWithFilter({
    required String chartId,
    required String title,
    required String subtitle,
    required List<Color> accentGradient,
    required double normalHeight,
    required double expandedHeight,
    required Widget Function(bool expanded) childBuilder,
  }) {
    final isExpanded = _expandedChartId == chartId;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final heightScale = screenHeight < 760
        ? 0.9
        : screenHeight > 920
        ? 1.15
        : 1.0;
    final cardMinHeight =
        (isExpanded ? expandedHeight : normalHeight) * heightScale;
    final chartHeight =
        ((isExpanded ? expandedHeight : normalHeight) - 52) * heightScale;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      constraints: BoxConstraints(minHeight: cardMinHeight),
      child: ThemedSectionCard(
        title: title,
        subtitle: subtitle,
        accentGradient: accentGradient,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildFilterButton(chartId),
            const SizedBox(width: 4),
            GestureDetector(
              onTap: () => setState(() {
                _expandedChartId = isExpanded ? null : chartId;
              }),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isExpanded
                      ? AppTheme.blue500.withAlpha(18)
                      : Colors.transparent,
                  border: Border.all(
                    color: isExpanded
                        ? AppTheme.blue500
                        : AppTheme.borderOf(context).withAlpha(30),
                  ),
                ),
                child: Icon(
                  isExpanded ? LucideIcons.minimize2 : LucideIcons.maximize2,
                  size: 13,
                  color: isExpanded
                      ? AppTheme.blue500
                      : AppTheme.textSecondaryOf(context),
                ),
              ),
            ),
          ],
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          height: chartHeight,
          child: childBuilder(isExpanded),
        ),
      ),
    );
  }

  Widget _buildFilterButton(String chartId) {
    final label = _filterLabel(_chartFilters[chartId]!);
    return Builder(
      builder: (buttonContext) => InkWell(
        onTap: () => _showFilterPopup(chartId, buttonContext),
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: AppTheme.primary.withAlpha(20),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppTheme.primary.withAlpha(55)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                LucideIcons.calendar,
                size: 12,
                color: AppTheme.primary,
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primary,
                ),
              ),
              const SizedBox(width: 2),
              const Icon(
                LucideIcons.chevronDown,
                size: 11,
                color: AppTheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showFilterPopup(
    String chartId,
    BuildContext anchorContext,
  ) async {
    final activeFilter = _chartFilters[chartId]?.filter;
    final button = anchorContext.findRenderObject() as RenderBox?;
    final overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox?;
    if (button == null || overlay == null) {
      return;
    }

    final offset = button.localToGlobal(Offset.zero, ancestor: overlay);
    final position = RelativeRect.fromLTRB(
      offset.dx - 6,
      offset.dy + button.size.height + 6,
      overlay.size.width - (offset.dx + 188),
      0,
    );
    final popupBackground = AppTheme.cardOf(context);

    final selection = await showMenu<_DateFilter>(
      context: context,
      position: position,
      color: popupBackground,
      elevation: 8,
      shadowColor: Colors.black.withAlpha(AppTheme.isDark(context) ? 90 : 35),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      constraints: const BoxConstraints(minWidth: 182, maxWidth: 182),
      items: _DateFilter.values.map((filter) {
        final isActive = activeFilter == filter;
        return PopupMenuItem<_DateFilter>(
          value: filter,
          height: 42,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFFE5E7EB) : Colors.transparent,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: filter.color.withAlpha(22),
                    shape: BoxShape.circle,
                    border: Border.all(color: filter.color.withAlpha(55)),
                  ),
                  alignment: Alignment.center,
                  child: Icon(filter.icon, size: 10, color: filter.color),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    filter.label,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                      color: AppTheme.textPrimaryOf(context),
                    ),
                  ),
                ),
                if (isActive)
                  const Icon(
                    LucideIcons.check,
                    size: 14,
                    color: AppTheme.textPrimary,
                  ),
              ],
            ),
          ),
        );
      }).toList(),
    );

    if (selection == null) {
      return;
    }
    if (!mounted) {
      return;
    }

    if (selection == _DateFilter.customRange) {
      final initialRange = _chartFilters[chartId]?.dateRange;
      final now = DateTime.now();
      final picked = await showDateRangePicker(
        context: context,
        firstDate: DateTime(now.year - 2),
        lastDate: DateTime(now.year + 1),
        initialDateRange: initialRange,
        helpText: 'Select custom range',
      );

      if (picked == null) {
        return;
      }
      if (!mounted) {
        return;
      }

      setState(() {
        _chartFilters[chartId] = _ChartFilterState(
          filter: _DateFilter.customRange,
          dateRange: picked,
        );
      });
      return;
    }

    setState(() {
      _chartFilters[chartId] = _chartFilters[chartId]!.copyWith(
        filter: selection,
        dateRange: null,
      );
    });
  }

  String _filterLabel(_ChartFilterState state) {
    if (state.filter == _DateFilter.customRange && state.dateRange != null) {
      return '${_formatDayMonth(state.dateRange!.start)}-${_formatDayMonth(state.dateRange!.end)}';
    }
    return state.filter.shortLabel;
  }

  String _formatDayMonth(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${date.day.toString().padLeft(2, '0')} ${months[date.month - 1]}';
  }

  Widget _buildCPPerformanceChart(bool expanded) {
    const maxAxis = 160.0;
    const xAxisLabels = [0, 40, 80, 120, 160];
    const labelWidth = 68.0;
    final baseRowHeight = expanded ? 28.0 : 22.0;
    final baseRowBottomPadding = expanded ? 11.0 : 8.0;

    String compactName(String value) => value.replaceAll(' ', '\n');

    return Column(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, chartConstraints) {
              final chartHeight = chartConstraints.maxHeight;
              final requiredHeight =
                  _cpPerformanceData.length *
                  (baseRowHeight + baseRowBottomPadding);
              final scale = requiredHeight > chartHeight
                  ? (chartHeight / requiredHeight)
                  : 1.0;
              //final rowHeight = baseRowHeight * scale;
              final rowHeight = expanded ? 34.0 : 28.0;
              //final rowBottomPadding = baseRowBottomPadding * scale;
              final rowBottomPadding = expanded ? 12.0 : 10.0;

              double tooltipTopForIndex(int index) {
                final rawTop = (index * (rowHeight + rowBottomPadding)) - 6;
                final maxTop = chartHeight - 96.0;
                return rawTop.clamp(0.0, maxTop);
              }

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  SizedBox(
                    height: chartHeight,
                    child: ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _cpPerformanceData.length,
                      itemBuilder: (context, index) {
                        final row = _cpPerformanceData[index];
                        final siteVisits = row.visits.toDouble().clamp(
                          0,
                          maxAxis,
                        );
                        final bookings = row.bookings.toDouble().clamp(
                          0,
                          maxAxis,
                        );
                        final isSelected = _selectedCPIndex == index;
                        return Padding(
                          padding: EdgeInsets.only(bottom: rowBottomPadding),
                          child: Row(
                            children: [
                              SizedBox(
                                width: labelWidth,
                                child: Text(
                                  compactName(row.name),
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.textSecondaryOf(context),
                                    height: 1.1,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if (_selectedCPIndex == index) {
                                        _selectedCPIndex = null;
                                        _cpTooltipTimer?.cancel();
                                      } else {
                                        _selectedCPIndex = index;
                                        _cpTooltipTimer?.cancel();
                                        _cpTooltipTimer = Timer(
                                          const Duration(seconds: 5),
                                          () {
                                            if (mounted &&
                                                _selectedCPIndex == index) {
                                              setState(
                                                () => _selectedCPIndex = null,
                                              );
                                            }
                                          },
                                        );
                                      }
                                    });
                                  },
                                  child: SizedBox(
                                    height: rowHeight,
                                    child: Stack(
                                      children: [
                                        if (isSelected)
                                          Container(
                                            height: rowHeight,
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFE5E7EB),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                          ),
                                        Column(
                                          children: [
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: FractionallySizedBox(
                                                widthFactor:
                                                    (siteVisits / maxAxis)
                                                        .clamp(0.0, 1.0),
                                                child: Container(
                                                  height: rowHeight / 2.4,
                                                  decoration: BoxDecoration(
                                                    color: AppTheme.blue500,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          4,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 3 * scale.clamp(0.6, 1.0),
                                            ),
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: FractionallySizedBox(
                                                widthFactor:
                                                    (bookings / maxAxis).clamp(
                                                      0.0,
                                                      1.0,
                                                    ),
                                                child: Container(
                                                  height: rowHeight / 2.4,
                                                  decoration: BoxDecoration(
                                                    color: AppTheme.emerald500,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          4,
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
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  if (_selectedCPIndex != null &&
                      _selectedCPIndex! < _cpPerformanceData.length)
                    Positioned(
                      top: tooltipTopForIndex(_selectedCPIndex!),
                      left: 140,
                      child: Material(
                        elevation: 8,
                        borderRadius: BorderRadius.circular(14),
                        shadowColor: Colors.black.withAlpha(
                          AppTheme.isDark(context) ? 110 : 60,
                        ),
                        child: Container(
                          width: 160,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppTheme.cardOf(context),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: AppTheme.borderOf(context),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _cpPerformanceData[_selectedCPIndex!].name,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.textPrimaryOf(context),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Site Visits : ${_cpPerformanceData[_selectedCPIndex!].visits}',
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: AppTheme.blue500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Bookings : ${_cpPerformanceData[_selectedCPIndex!].bookings}',
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: AppTheme.emerald500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            const SizedBox(width: 78),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: xAxisLabels
                    .map(
                      (v) => Text(
                        '$v',
                        style: TextStyle(
                          fontSize: 9,
                          color: AppTheme.textSecondaryOf(context),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
        SizedBox(height: expanded ? 12 : 10),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ThemedLegendItem(color: AppTheme.blue500, label: 'Site Visits'),
            SizedBox(width: 16),
            ThemedLegendItem(color: AppTheme.emerald500, label: 'Bookings'),
          ],
        ),
      ],
    );
  }

  Widget _buildMeetingStatusChart(bool expanded) {
    return Column(
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: const [
            _MiniStatusCard(
              label: 'Upcoming',
              value: '87',
              color: AppTheme.blue500,
            ),
            _MiniStatusCard(
              label: 'Completed',
              value: '198',
              color: AppTheme.emerald500,
            ),
            _MiniStatusCard(
              label: 'Cancelled',
              value: '57',
              color: Color(0xFFEF4444),
            ),
            _MiniStatusCard(
              label: 'Rescheduled',
              value: '32',
              color: AppTheme.amber500,
            ),
            _MiniStatusCard(
              label: 'In Progress',
              value: '45',
              color: AppTheme.violet500,
            ),
          ],
        ),
        const SizedBox(height: 10),
        Expanded(
          child: PieChart(
            PieChartData(
              centerSpaceRadius: expanded ? 42 : 34,
              sectionsSpace: 2,
              pieTouchData: PieTouchData(enabled: true),
              sections: _meetingStatusData
                  .map(
                    (item) => PieChartSectionData(
                      value: item.value.toDouble(),
                      color: item.color,
                      radius: expanded ? 56 : 46,
                      title: '${item.value}%',
                      titleStyle: const TextStyle(
                        fontSize: 9,
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 4,
          children: _meetingStatusData
              .map(
                (item) => ThemedLegendItem(color: item.color, label: item.name),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildPerformerPanels(bool expanded) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: _buildPerformerList(
                  expanded: expanded,
                  heading: 'Top Performers',
                  headingColor: AppTheme.emerald500,
                  items: _topPerformers,
                  highlightColor: const Color(0xFFECFDF5),
                  borderColor: const Color(0xFFA7F3D0),
                  showRank: true,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: _buildPerformerList(
                  expanded: expanded,
                  heading: 'Needs Attention',
                  headingColor: AppTheme.amber500,
                  items: _needsAttention,
                  highlightColor: const Color(0xFFFFFBEB),
                  borderColor: const Color(0xFFFDE68A),
                  showRank: false,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPerformerList({
    required bool expanded,
    required String heading,
    required Color headingColor,
    required List<_PerformerData> items,
    required Color highlightColor,
    required Color borderColor,
    required bool showRank,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              showRank ? LucideIcons.trendingUp : LucideIcons.activity,
              size: expanded ? 13 : 12,
              color: headingColor,
            ),
            SizedBox(width: expanded ? 5 : 4),
            Text(
              heading,
              style: TextStyle(
                fontSize: expanded ? 11 : 10,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimaryOf(context),
              ),
            ),
          ],
        ),
        SizedBox(height: expanded ? 9 : 8),
        ...items.map(
          (item) => Container(
            margin: EdgeInsets.only(bottom: expanded ? 10 : 8),
            padding: EdgeInsets.all(expanded ? 9 : 8),
            decoration: BoxDecoration(
              color: highlightColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: borderColor),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    if (showRank) ...[
                      Container(
                        width: 16,
                        height: 16,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [AppTheme.emerald500, AppTheme.teal600],
                          ),
                        ),
                        child: Text(
                          '${item.rank}',
                          style: const TextStyle(
                            fontSize: 8,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                    ],
                    Expanded(
                      child: Text(
                        item.name,
                        style: TextStyle(
                          fontSize: expanded ? 10.5 : 10,
                          fontWeight: FontWeight.w600,
                          color:showRank ? AppTheme.emerald500 : AppTheme.amber500,
                        ),
                      ),
                    ),
                    Text(
                      item.percentage,
                      style: TextStyle(
                        fontSize: expanded ? 9.5 : 9,
                        fontWeight: FontWeight.w700,
                        color: headingColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: expanded ? 5 : 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Bookings: ${item.bookings}',
                      style: TextStyle(
                        fontSize: expanded ? 8.5 : 8,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ),
                    Text(
                      item.revenue,
                      style: TextStyle(
                        fontSize: expanded ? 8.5 : 8,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCommissionChart(bool expanded) {
    const maxAxis = 60.0;
    const xAxisLabels = ['₹0L', '₹15L', '₹30L', '₹45L', '₹60L'];
    final baseRowBottomPadding = expanded ? 12.0 : 10.0;
    final baseRowHeight = expanded ? 34.0 : 28.0;

    String compactName(String value) => value.replaceAll(' ', '\n');

    return Column(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, chartConstraints) {
              final chartHeight = chartConstraints.maxHeight;
              final requiredHeight =
                  _commissionData.length *
                  (baseRowHeight + baseRowBottomPadding);
              final scale = requiredHeight > chartHeight
                  ? (chartHeight / requiredHeight)
                  : 1.0;
              final rowHeight = baseRowHeight * scale;
              final rowBottomPadding = baseRowBottomPadding * scale;

              double popupTopForIndex(int index) {
                final rawTop = (index * (rowHeight + rowBottomPadding)) - 6;
                final maxTop = chartHeight - 90.0;
                return rawTop.clamp(0.0, maxTop);
              }

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  SizedBox(
                    height: chartHeight,
                    child: ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _commissionData.length,
                      itemBuilder: (context, index) {
                        final row = _commissionData[index];
                        final commissionL = (row.commission / 100000)
                            .toDouble()
                            .clamp(0, maxAxis);
                        final widthFactor = (commissionL / maxAxis).clamp(
                          0.0,
                          1.0,
                        );
                        final isSelected = _selectedCommissionIndex == index;

                        return Padding(
                          padding: EdgeInsets.only(bottom: rowBottomPadding),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 72,
                                child: Text(
                                  compactName(row.name),
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.textSecondaryOf(context),
                                    height: 1.2,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if (_selectedCommissionIndex == index) {
                                        _selectedCommissionIndex = null;
                                        _commissionTooltipTimer?.cancel();
                                      } else {
                                        _selectedCommissionIndex = index;
                                        _commissionTooltipTimer?.cancel();
                                        _commissionTooltipTimer = Timer(
                                          const Duration(seconds: 5),
                                          () {
                                            if (mounted &&
                                                _selectedCommissionIndex ==
                                                    index) {
                                              setState(
                                                () => _selectedCommissionIndex =
                                                    null,
                                              );
                                            }
                                          },
                                        );
                                      }
                                    });
                                  },
                                  child: SizedBox(
                                    height: rowHeight,
                                    child: Stack(
                                      children: [
                                        if (isSelected)
                                          Container(
                                            height: rowHeight,
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFE5E7EB),
                                              borderRadius:
                                                  BorderRadius.circular(3),
                                            ),
                                          ),
                                        FractionallySizedBox(
                                          widthFactor: widthFactor,
                                          child: Container(
                                            height: rowHeight,
                                            decoration: const BoxDecoration(
                                              color: AppTheme.amber500,
                                              borderRadius:
                                                  BorderRadius.horizontal(
                                                    right: Radius.circular(8),
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  if (_selectedCommissionIndex != null &&
                      _selectedCommissionIndex! < _commissionData.length)
                    Positioned(
                      top: popupTopForIndex(_selectedCommissionIndex!),
                      left: 150,
                      child: Material(
                        elevation: 8,
                        borderRadius: BorderRadius.circular(14),
                        shadowColor: Colors.black.withAlpha(
                          AppTheme.isDark(context) ? 110 : 60,
                        ),
                        child: Container(
                          width: 160,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppTheme.cardOf(context),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: AppTheme.borderOf(context),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _commissionData[_selectedCommissionIndex!].name,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.textPrimaryOf(context),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Commission : ₹${(_commissionData[_selectedCommissionIndex!].commission / 100000).toStringAsFixed(1)}L',
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.amber500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            const SizedBox(width: 82),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: xAxisLabels
                    .map(
                      (tick) => Text(
                        tick,
                        style: TextStyle(
                          fontSize: 9,
                          color: AppTheme.textSecondaryOf(context),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
        SizedBox(height: expanded ? 12 : 10),
        const ThemedLegendItem(
          color: AppTheme.amber500,
          label: 'Commission Earned (₹)',
        ),
      ],
    );
  }

  Widget _buildConversionChart(bool expanded) {
    const monthLabels = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
    final visitSpots = <FlSpot>[];
    final bookingSpots = <FlSpot>[];

    for (var i = 0; i < _conversionData.length; i++) {
      visitSpots.add(
        FlSpot(i.toDouble(), _conversionData[i].visitRate.toDouble()),
      );
      bookingSpots.add(
        FlSpot(i.toDouble(), _conversionData[i].bookingRate.toDouble()),
      );
    }

    final visitsData = LineChartBarData(
      spots: visitSpots,
      color: AppTheme.teal600,
      barWidth: 2.5,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, percent, barData, index) {
          final isSelected = _selectedConversionIndex == index;
          return FlDotCirclePainter(
            radius: isSelected ? 4 : 3,
            color: Colors.white,
            strokeWidth: 2,
            strokeColor: AppTheme.teal600,
          );
        },
      ),
      isCurved: true,
    );
    final bookingsData = LineChartBarData(
      spots: bookingSpots,
      color: AppTheme.blue500,
      barWidth: 2.5,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, percent, barData, index) {
          final isSelected = _selectedConversionIndex == index;
          return FlDotCirclePainter(
            radius: isSelected ? 4 : 3,
            color: Colors.white,
            strokeWidth: 2,
            strokeColor: AppTheme.blue500,
          );
        },
      ),
      isCurved: true,
    );

    return Column(
      children: [
        Expanded(
          child: LineChart(
            LineChartData(
              showingTooltipIndicators: _selectedConversionIndex != null
                  ? [
                      ShowingTooltipIndicators([
                        LineBarSpot(
                          visitsData,
                          0,
                          visitSpots[_selectedConversionIndex!],
                        ),
                        LineBarSpot(
                          bookingsData,
                          1,
                          bookingSpots[_selectedConversionIndex!],
                        ),
                      ]),
                    ]
                  : [],
              lineTouchData: LineTouchData(
                handleBuiltInTouches: false,
                getTouchedSpotIndicator: (barData, spotIndexes) {
                  return spotIndexes
                      .map(
                        (_) => TouchedSpotIndicatorData(
                          FlLine(
                            color: const Color(0xFFCBD5E1),
                            strokeWidth: 1,
                          ),
                          FlDotData(show: false),
                        ),
                      )
                      .toList();
                },
                touchTooltipData: LineTouchTooltipData(
                  getTooltipColor: (_) => AppTheme.cardOf(context),
                  tooltipBorderRadius: BorderRadius.circular(12),
                  tooltipPadding: const EdgeInsets.all(12),
                  tooltipMargin: 8,
                  tooltipHorizontalAlignment: FLHorizontalAlignment.left,
                  fitInsideHorizontally: true,
                  fitInsideVertically: true,
                  tooltipBorder: BorderSide(color: AppTheme.borderOf(context)),
                  getTooltipItems: (spots) {
                    return spots.map((spot) {
                      final isFirst = spot == spots.first;
                      final month = monthLabels[spot.x.toInt()];
                      final isVisit = spot.barIndex == 0;
                      return LineTooltipItem(
                        isFirst ? '$month\n\n' : '',
                        TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimaryOf(context),
                        ),
                        children: [
                          TextSpan(
                            text:
                                '${isVisit ? 'Visit Rate %' : 'Booking Rate %'} : ${spot.y.toInt()}',
                            style: TextStyle(
                              fontSize: 10,
                              color: isVisit
                                  ? AppTheme.teal600
                                  : AppTheme.blue500,
                            ),
                          ),
                        ],
                      );
                    }).toList();
                  },
                ),
                touchCallback: (event, response) {
                  if (event is! FlTapUpEvent) return;
                  if (response == null ||
                      response.lineBarSpots == null ||
                      response.lineBarSpots!.isEmpty) {
                    _conversionTooltipTimer?.cancel();
                    setState(() => _selectedConversionIndex = null);
                    return;
                  }
                  final spotIndex = response.lineBarSpots!.first.spotIndex;
                  setState(() {
                    if (_selectedConversionIndex == spotIndex) {
                      _selectedConversionIndex = null;
                      _conversionTooltipTimer?.cancel();
                    } else {
                      _selectedConversionIndex = spotIndex;
                      _conversionTooltipTimer?.cancel();
                      _conversionTooltipTimer = Timer(
                        const Duration(seconds: 5),
                        () {
                          if (mounted &&
                              _selectedConversionIndex == spotIndex) {
                            setState(() => _selectedConversionIndex = null);
                          }
                        },
                      );
                    }
                  });
                },
              ),
              minY: 0,
              maxY: 100,
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: 20,
                getDrawingHorizontalLine: (_) => FlLine(
                  color: AppTheme.borderOf(context).withAlpha(120),
                  strokeWidth: 1,
                ),
              ),
              extraLinesData: ExtraLinesData(
                verticalLines: _selectedConversionIndex != null
                    ? [
                        VerticalLine(
                          x: _selectedConversionIndex!.toDouble(),
                          color: const Color(0xFFCBD5E1),
                          strokeWidth: 1.2,
                        ),
                      ]
                    : [],
              ),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 22,
                    getTitlesWidget: (value, meta) => Text(
                      '${value.toInt()}',
                      style: TextStyle(
                        fontSize: 8,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      final index = value.toInt();
                      if (index < 0 || index >= _conversionData.length) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          _conversionData[index].month,
                          style: TextStyle(
                            fontSize: expanded ? 9 : 8,
                            color: _selectedConversionIndex == index
                                ? AppTheme.textPrimaryOf(context)
                                : AppTheme.textSecondaryOf(context),
                            fontWeight: _selectedConversionIndex == index
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              lineBarsData: [visitsData, bookingsData],
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ThemedLegendItem(color: AppTheme.teal600, label: 'Visit Rate (%)'),
            SizedBox(width: 16),
            ThemedLegendItem(
              color: AppTheme.blue500,
              label: 'Booking Rate (%)',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTeamChart(bool expanded) {
    final groups = _teamPerformanceData.asMap().entries.map((entry) {
      final i = entry.key;
      final row = entry.value;
      return BarChartGroupData(
        x: i,
        barsSpace: 3,
        barRods: [
          BarChartRodData(
            toY: row.meetings.toDouble(),
            width: 6,
            color: AppTheme.blue500,
            borderRadius: BorderRadius.circular(3),
          ),
          BarChartRodData(
            toY: row.visits.toDouble(),
            width: 6,
            color: AppTheme.emerald500,
            borderRadius: BorderRadius.circular(3),
          ),
          BarChartRodData(
            toY: row.brokers.toDouble(),
            width: 6,
            color: AppTheme.violet500,
            borderRadius: BorderRadius.circular(3),
          ),
          BarChartRodData(
            toY: row.bookings.toDouble(),
            width: 6,
            color: AppTheme.pink600,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      );
    }).toList();

    return Column(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, c) {
              double popupLeftForIndex(int index) {
                final step = c.maxWidth / _teamPerformanceData.length;
                final raw = (index * step) + (step * 0.45);
                return raw.clamp(86.0, c.maxWidth - 150);
              }

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  BarChart(
                    BarChartData(
                      maxY: 70,
                      barTouchData: BarTouchData(
                        enabled: true,
                        handleBuiltInTouches: false,
                        touchTooltipData: BarTouchTooltipData(
                          getTooltipColor: (_) => Colors.transparent,
                          tooltipPadding: EdgeInsets.zero,
                          tooltipMargin: 0,
                          getTooltipItem: (_, __, ___, ____) => null,
                        ),
                        touchCallback: (event, response) {
                          if (event is! FlTapUpEvent) return;
                          if (response == null ||
                              response.spot == null ||
                              response.spot!.touchedBarGroupIndex < 0) {
                            _teamTooltipTimer?.cancel();
                            setState(() => _selectedTeamIndex = null);
                            return;
                          }
                          final index = response.spot!.touchedBarGroupIndex;
                          setState(() {
                            if (_selectedTeamIndex == index) {
                              _selectedTeamIndex = null;
                              _teamTooltipTimer?.cancel();
                            } else {
                              _selectedTeamIndex = index;
                              _teamTooltipTimer?.cancel();
                              _teamTooltipTimer = Timer(
                                const Duration(seconds: 5),
                                () {
                                  if (mounted && _selectedTeamIndex == index) {
                                    setState(() => _selectedTeamIndex = null);
                                  }
                                },
                              );
                            }
                          });
                        },
                      ),
                      borderData: FlBorderData(show: false),
                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: false,
                        horizontalInterval: 10,
                        getDrawingHorizontalLine: (_) => FlLine(
                          color: AppTheme.borderOf(context).withAlpha(120),
                          strokeWidth: 1,
                        ),
                      ),
                      titlesData: FlTitlesData(
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 20,
                            getTitlesWidget: (value, meta) => Text(
                              value.toInt().toString(),
                              style: TextStyle(
                                fontSize: 8,
                                color: AppTheme.textSecondaryOf(context),
                              ),
                            ),
                          ),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              final index = value.toInt();
                              if (index < 0 ||
                                  index >= _teamPerformanceData.length) {
                                return const SizedBox.shrink();
                              }
                              return Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  _teamPerformanceData[index].name,
                                  style: TextStyle(
                                    fontSize: expanded ? 8 : 7,
                                    color: AppTheme.textSecondaryOf(context),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      barGroups: groups,
                    ),
                  ),
                  if (_selectedTeamIndex != null &&
                      _selectedTeamIndex! < _teamPerformanceData.length)
                    Positioned(
                      top: 8,
                      left: popupLeftForIndex(_selectedTeamIndex!),
                      child: Material(
                        elevation: 8,
                        borderRadius: BorderRadius.circular(12),
                        shadowColor: Colors.black.withAlpha(
                          AppTheme.isDark(context) ? 110 : 60,
                        ),
                        child: Container(
                          width: 140,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.cardOf(context),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppTheme.borderOf(context),
                            ),
                          ),
                          child: Builder(
                            builder: (context) {
                              final row =
                                  _teamPerformanceData[_selectedTeamIndex!];
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    row.name,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.textPrimaryOf(context),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Meetings : ${row.meetings}',
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: AppTheme.blue500,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    'Site Visits : ${row.visits}',
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: AppTheme.emerald500,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    'Brokers Added : ${row.brokers}',
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: AppTheme.violet500,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    'Bookings : ${row.bookings}',
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: AppTheme.pink600,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        const Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 4,
          children: [
            ThemedLegendItem(color: AppTheme.blue500, label: 'Meetings'),
            ThemedLegendItem(color: AppTheme.emerald500, label: 'Site Visits'),
            ThemedLegendItem(color: AppTheme.violet500, label: 'Brokers'),
            ThemedLegendItem(color: AppTheme.pink600, label: 'Bookings'),
          ],
        ),
      ],
    );
  }

  Widget _buildWeeklyChart(bool expanded) {
    final weeks = _weeklyTrendData.map((e) => e.week).toList();
    final scheduledData = LineChartBarData(
      spots: _weeklyTrendData
          .asMap()
          .entries
          .map((e) => FlSpot(e.key.toDouble(), e.value.scheduled.toDouble()))
          .toList(),
      isCurved: true,
      color: AppTheme.blue500,
      barWidth: 2,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, p, b, i) => FlDotCirclePainter(
          radius: _selectedWeeklyIndex == i ? 4 : 3,
          color: Colors.white,
          strokeWidth: 2,
          strokeColor: AppTheme.blue500,
        ),
      ),
      belowBarData: BarAreaData(
        show: true,
        color: AppTheme.blue500.withAlpha(95),
      ),
    );
    final completedData = LineChartBarData(
      spots: _weeklyTrendData
          .asMap()
          .entries
          .map((e) => FlSpot(e.key.toDouble(), e.value.completed.toDouble()))
          .toList(),
      isCurved: true,
      color: AppTheme.emerald500,
      barWidth: 2,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, p, b, i) => FlDotCirclePainter(
          radius: _selectedWeeklyIndex == i ? 4 : 3,
          color: Colors.white,
          strokeWidth: 2,
          strokeColor: AppTheme.emerald500,
        ),
      ),
      belowBarData: BarAreaData(
        show: true,
        color: AppTheme.emerald500.withAlpha(85),
      ),
    );
    final cancelledData = LineChartBarData(
      spots: _weeklyTrendData
          .asMap()
          .entries
          .map((e) => FlSpot(e.key.toDouble(), e.value.cancelled.toDouble()))
          .toList(),
      isCurved: true,
      color: const Color(0xFFEF4444),
      barWidth: 2,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, p, b, i) => FlDotCirclePainter(
          radius: _selectedWeeklyIndex == i ? 4 : 3,
          color: Colors.white,
          strokeWidth: 2,
          strokeColor: const Color(0xFFEF4444),
        ),
      ),
    );
    final rescheduledData = LineChartBarData(
      spots: _weeklyTrendData
          .asMap()
          .entries
          .map((e) => FlSpot(e.key.toDouble(), e.value.rescheduled.toDouble()))
          .toList(),
      isCurved: true,
      color: AppTheme.amber500,
      barWidth: 2,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, p, b, i) => FlDotCirclePainter(
          radius: _selectedWeeklyIndex == i ? 4 : 3,
          color: Colors.white,
          strokeWidth: 2,
          strokeColor: AppTheme.amber500,
        ),
      ),
    );

    return Column(
      children: [
        Expanded(
          child: LineChart(
            LineChartData(
              showingTooltipIndicators: _selectedWeeklyIndex != null
                  ? [
                      ShowingTooltipIndicators([
                        LineBarSpot(
                          scheduledData,
                          0,
                          scheduledData.spots[_selectedWeeklyIndex!],
                        ),
                        LineBarSpot(
                          completedData,
                          1,
                          completedData.spots[_selectedWeeklyIndex!],
                        ),
                        LineBarSpot(
                          cancelledData,
                          2,
                          cancelledData.spots[_selectedWeeklyIndex!],
                        ),
                        LineBarSpot(
                          rescheduledData,
                          3,
                          rescheduledData.spots[_selectedWeeklyIndex!],
                        ),
                      ]),
                    ]
                  : [],
              lineTouchData: LineTouchData(
                handleBuiltInTouches: false,
                touchTooltipData: LineTouchTooltipData(
                  getTooltipColor: (_) => AppTheme.cardOf(context),
                  tooltipBorderRadius: BorderRadius.circular(12),
                  tooltipPadding: const EdgeInsets.all(12),
                  tooltipHorizontalAlignment: FLHorizontalAlignment.left,
                  fitInsideHorizontally: true,
                  fitInsideVertically: true,
                  tooltipBorder: BorderSide(color: AppTheme.borderOf(context)),
                  getTooltipItems: (spots) {
                    return spots.map((spot) {
                      final isFirst = spot == spots.first;
                      final week = weeks[spot.x.toInt()];
                      final labels = [
                        'Scheduled',
                        'Completed',
                        'Cancelled',
                        'Rescheduled',
                      ];
                      final colors = [
                        AppTheme.blue500,
                        AppTheme.emerald500,
                        const Color(0xFFEF4444),
                        AppTheme.amber500,
                      ];
                      return LineTooltipItem(
                        isFirst ? '$week\n\n' : '',
                        TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimaryOf(context),
                        ),
                        children: [
                          TextSpan(
                            text:
                                '${labels[spot.barIndex]} : ${spot.y.toInt()}',
                            style: TextStyle(
                              fontSize: 10,
                              color: colors[spot.barIndex],
                            ),
                          ),
                        ],
                      );
                    }).toList();
                  },
                ),
                touchCallback: (event, response) {
                  if (event is! FlTapUpEvent) return;
                  if (response == null ||
                      response.lineBarSpots == null ||
                      response.lineBarSpots!.isEmpty) {
                    _weeklyTooltipTimer?.cancel();
                    setState(() => _selectedWeeklyIndex = null);
                    return;
                  }
                  final spotIndex = response.lineBarSpots!.first.spotIndex;
                  setState(() {
                    if (_selectedWeeklyIndex == spotIndex) {
                      _selectedWeeklyIndex = null;
                      _weeklyTooltipTimer?.cancel();
                    } else {
                      _selectedWeeklyIndex = spotIndex;
                      _weeklyTooltipTimer?.cancel();
                      _weeklyTooltipTimer = Timer(
                        const Duration(seconds: 5),
                        () {
                          if (mounted && _selectedWeeklyIndex == spotIndex) {
                            setState(() => _selectedWeeklyIndex = null);
                          }
                        },
                      );
                    }
                  });
                },
              ),
              minX: 0,
              maxX: (_weeklyTrendData.length - 1).toDouble(),
              minY: 0,
              maxY: 32,
              extraLinesData: ExtraLinesData(
                verticalLines: _selectedWeeklyIndex != null
                    ? [
                        VerticalLine(
                          x: _selectedWeeklyIndex!.toDouble(),
                          color: const Color(0xFFCBD5E1),
                          strokeWidth: 1.2,
                        ),
                      ]
                    : [],
              ),
              borderData: FlBorderData(show: false),
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: 8,
                getDrawingHorizontalLine: (_) => FlLine(
                  color: AppTheme.borderOf(context).withAlpha(120),
                  strokeWidth: 1,
                ),
              ),
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 20,
                    interval: 8,
                    getTitlesWidget: (value, meta) => Text(
                      value.toInt().toString(),
                      style: TextStyle(
                        fontSize: 8,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: 1,
                    getTitlesWidget: (value, meta) {
                      final index = value.toInt();
                      if (index < 0 || index >= _weeklyTrendData.length) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          _weeklyTrendData[index].week,
                          style: TextStyle(
                            fontSize: expanded ? 9 : 8,
                            color: AppTheme.textSecondaryOf(context),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              lineBarsData: [
                scheduledData,
                completedData,
                cancelledData,
                rescheduledData,
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 4,
          children: [
            ThemedLegendItem(color: AppTheme.blue500, label: 'Scheduled'),
            ThemedLegendItem(color: AppTheme.emerald500, label: 'Completed'),
            ThemedLegendItem(color: Color(0xFFEF4444), label: 'Cancelled'),
            ThemedLegendItem(color: AppTheme.amber500, label: 'Rescheduled'),
          ],
        ),
      ],
    );
  }
}

class _MiniStatusCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MiniStatusCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        color: color.withAlpha(18),
        border: Border.all(color: color.withAlpha(60)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(fontSize: 8, color: color.withAlpha(220)),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

enum _DateFilter {
  today,
  yesterday,
  last7Days,
  last30Days,
  thisMonth,
  customRange,
}

extension on _DateFilter {
  String get label {
    switch (this) {
      case _DateFilter.today:
        return 'Today';
      case _DateFilter.yesterday:
        return 'Yesterday';
      case _DateFilter.last7Days:
        return 'Last 7 Days';
      case _DateFilter.last30Days:
        return 'Last 30 Days';
      case _DateFilter.thisMonth:
        return 'This Month';
      case _DateFilter.customRange:
        return 'Custom Range';
    }
  }

  String get shortLabel {
    switch (this) {
      case _DateFilter.today:
        return 'Today';
      case _DateFilter.yesterday:
        return 'Yesterday';
      case _DateFilter.last7Days:
        return '7 Days';
      case _DateFilter.last30Days:
        return '30 Days';
      case _DateFilter.thisMonth:
        return 'Month';
      case _DateFilter.customRange:
        return 'Custom';
    }
  }

  IconData get icon {
    switch (this) {
      case _DateFilter.today:
      case _DateFilter.yesterday:
        return LucideIcons.clock3;
      case _DateFilter.last7Days:
        return LucideIcons.trendingUp;
      case _DateFilter.last30Days:
      case _DateFilter.thisMonth:
        return LucideIcons.calendarDays;
      case _DateFilter.customRange:
        return LucideIcons.calendarRange;
    }
  }

  Color get color {
    switch (this) {
      case _DateFilter.today:
        return AppTheme.blue500;
      case _DateFilter.yesterday:
        return AppTheme.violet500;
      case _DateFilter.last7Days:
        return AppTheme.emerald500;
      case _DateFilter.last30Days:
        return AppTheme.amber500;
      case _DateFilter.thisMonth:
        return AppTheme.cyan500;
      case _DateFilter.customRange:
        return AppTheme.primary;
    }
  }
}

class _ChartFilterState {
  final _DateFilter filter;
  final DateTimeRange? dateRange;

  const _ChartFilterState({required this.filter, this.dateRange});

  _ChartFilterState copyWith({_DateFilter? filter, DateTimeRange? dateRange}) {
    return _ChartFilterState(
      filter: filter ?? this.filter,
      dateRange: dateRange ?? this.dateRange,
    );
  }
}

class _StatCardData {
  final String label;
  final String value;
  final String change;
  final IconData icon;
  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;
  final Color borderColor;

  const _StatCardData({
    required this.label,
    required this.value,
    required this.change,
    required this.icon,
    required this.primaryColor,
    required this.secondaryColor,
    required this.backgroundColor,
    required this.borderColor,
  });
}

class _CPPerformanceData {
  final String name;
  final int visits;
  final int bookings;

  const _CPPerformanceData({
    required this.name,
    required this.visits,
    required this.bookings,
  });
}

class _MeetingStatusData {
  final String name;
  final int value;
  final Color color;

  const _MeetingStatusData({
    required this.name,
    required this.value,
    required this.color,
  });
}

class _PerformerData {
  final String name;
  final int bookings;
  final String revenue;
  final String percentage;
  final int? rank;

  const _PerformerData({
    required this.name,
    required this.bookings,
    required this.revenue,
    required this.percentage,
    this.rank,
  });
}

class _CommissionData {
  final String name;
  final int commission;

  const _CommissionData({required this.name, required this.commission});
}

class _ConversionData {
  final String month;
  final int visitRate;
  final int bookingRate;

  const _ConversionData({
    required this.month,
    required this.visitRate,
    required this.bookingRate,
  });
}

class _TeamPerformanceData {
  final String name;
  final int meetings;
  final int visits;
  final int brokers;
  final int bookings;

  const _TeamPerformanceData({
    required this.name,
    required this.meetings,
    required this.visits,
    required this.brokers,
    required this.bookings,
  });
}

class _WeeklyTrendData {
  final String week;
  final int scheduled;
  final int completed;
  final int cancelled;
  final int rescheduled;

  const _WeeklyTrendData({
    required this.week,
    required this.scheduled,
    required this.completed,
    required this.cancelled,
    required this.rescheduled,
  });
}
