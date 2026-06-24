import 'dart:async';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../theme/app_theme.dart';
import '../../widgets/threesixty/period_filter_drawer.dart';

class ProjectDashboardScreen extends StatefulWidget {
  const ProjectDashboardScreen({super.key});

  @override
  State<ProjectDashboardScreen> createState() => _ProjectDashboardScreenState();
}

class _ProjectDashboardScreenState extends State<ProjectDashboardScreen> {
  String _activeFilter = 'thismonth';
  DateTimeRange? _dateRange;
  String? _expandedChart;
  int? _selectedProjectBookingIndex;
  Timer? _projectBookingTooltipTimer;
  int? _selectedTrendsIndex;
  Timer? _trendsTooltipTimer;

  final List<Map<String, dynamic>> _projectStats = [
    {
      'label': 'Total Units',
      'value': '1,250',
      'change': '+5%',
      'up': true,
      'gradient': AppTheme.blueToIndigo,
      'bgGradient': [Color(0xFFEFF6FF), Color(0xFFE0E7FF)],
      'borderColor': Color(0xFFBFDBFE),
    },
    {
      'label': 'Sold',
      'value': '842',
      'change': '+12%',
      'up': true,
      'gradient': AppTheme.emeraldToTeal,
      'bgGradient': [Color(0xFFECFDF5), Color(0xFFF0FDFA)],
      'borderColor': Color(0xFFA7F3D0),
    },
    {
      'label': 'Available',
      'value': '308',
      'change': '-8%',
      'up': false,
      'gradient': AppTheme.amberToOrange,
      'bgGradient': [Color(0xFFFFFBEB), Color(0xFFFFF7ED)],
      'borderColor': Color(0xFFFDE68A),
    },
    {
      'label': 'Revenue',
      'value': '₹128Cr',
      'change': '+18%',
      'up': true,
      'gradient': AppTheme.violetToPurple,
      'bgGradient': [Color(0xFFF5F3FF), Color(0xFFFAF5FF)],
      'borderColor': Color(0xFFDDD6FE),
    },
  ];

  final List<Map<String, dynamic>> _unitMixData = [
    {'name': '4 BHK', 'value': 160, 'color': Color(0xFF8B5CF6)},
    {'name': '3 BHK', 'value': 290, 'color': Color(0xFFF59E0B)},
    {'name': '2 BHK', 'value': 480, 'color': Color(0xFF10B981)},
    {'name': '1 BHK', 'value': 320, 'color': Color(0xFF3B82F6)},
  ];

  final List<Map<String, dynamic>> _projectWiseBookings = [
    {'name': 'GBK Towers', 'bookings': 85, 'siteVisits': 340},
    {'name': 'Sky Heights', 'bookings': 62, 'siteVisits': 280},
    {'name': 'Palm Villas', 'bookings': 48, 'siteVisits': 220},
    {'name': 'Metro Park', 'bookings': 28, 'siteVisits': 150},
    {'name': 'Green Valley', 'bookings': 18, 'siteVisits': 95},
  ];

  void _toggleExpand(String chartId) {
    setState(() {
      _expandedChart = _expandedChart == chartId ? null : chartId;
    });
  }

  @override
  void dispose() {
    _projectBookingTooltipTimer?.cancel();
    _trendsTooltipTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.backgroundOf(context),
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(10, 16, 16, 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                LucideIcons.sparkles,
                                size: 20,
                                color: AppTheme.indigo500,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Project Performance',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.textPrimaryOf(context),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Live snapshot of walk-ins, conversions, bookings & revenue',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: AppTheme.textSecondaryOf(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    GestureDetector(
                      onTap: () {
                        showPeriodFilterDrawer(
                          context: context,
                          activeFilter: _activeFilter,
                          dateRange: _dateRange,
                          onSave: (filter, range) {
                            setState(() {
                              _activeFilter = filter;
                              _dateRange = range;
                            });
                          },
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.blue500.withAlpha(25),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppTheme.blue500.withAlpha(40),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              LucideIcons.calendar,
                              size: 10,
                              color: AppTheme.blue500,
                            ),
                            SizedBox(width: 4),
                            Text(
                              _activeFilter == 'custom' && _dateRange != null
                                  ? '${_dateRange!.start.day}/${_dateRange!.start.month} - ${_dateRange!.end.day}/${_dateRange!.end.month}'
                                  : _activeFilter == 'custom'
                                  ? 'Custom Range'
                                  : periodOptions
                                        .firstWhere(
                                          (e) => e.value == _activeFilter,
                                          orElse: () => periodOptions[9],
                                        )
                                        .label,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.blue500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(
                height: 105,
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: _projectStats.length,
                  itemBuilder: (context, index) {
                    final stat = _projectStats[index];
                    return Container(
                      width: 130,
                      margin: EdgeInsets.only(right: 12),
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: stat['bgGradient'],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: stat['borderColor']),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x05000000),
                            offset: Offset(0, 1),
                            blurRadius: 2,
                          ),
                        ],
                      ),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Positioned(
                            top: -14,
                            left: -14,
                            right: -14,
                            child: Container(
                              height: 4,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: stat['gradient'],
                                ),
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(16),
                                ),
                              ),
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ShaderMask(
                                shaderCallback: (bounds) =>
                                    AppTheme.createGradientShader(
                                      stat['gradient'],
                                      bounds,
                                    ),
                                child: Text(
                                  stat['value'],
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w900,
                                    color:
                                        Colors.white, // Required for ShaderMask
                                  ),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                stat['label'],
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.textSecondaryOf(
                                    context,
                                  ).withAlpha(200),
                                ),
                              ),
                              Spacer(),
                              Row(
                                children: [
                                  Icon(
                                    stat['up']
                                        ? LucideIcons.arrowUpRight
                                        : LucideIcons.arrowDownRight,
                                    size: 14,
                                    color: stat['up']
                                        ? AppTheme.emerald500
                                        : AppTheme.rose500,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    stat['change'],
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: stat['up']
                                          ? AppTheme.emerald500
                                          : AppTheme.rose500,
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
              ),

              SizedBox(height: 16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    _buildUnitMixDistribution(),
                    SizedBox(height: 16),
                    _buildProjectBookingsChart(),
                    SizedBox(height: 16),
                    _buildMonthlyTrendsChart(),
                    SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardBase({
    required String id,
    required String title,
    required List<Color> gradientLine,
    required String subtitle,
    required Widget child,
  }) {
    final isExpanded = _expandedChart == id;

    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderOf(context).withAlpha(128)),
        boxShadow: [
          BoxShadow(
            color: Color(0x0a000000),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 4,
                    height: 16,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: gradientLine,
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: AppTheme.textPrimaryOf(context),
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () => _toggleExpand(id),
                child: Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    isExpanded ? LucideIcons.minimize2 : LucideIcons.maximize2,
                    size: 14,
                    color: AppTheme.textSecondaryOf(context),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 10,
              color: AppTheme.textSecondaryOf(context).withAlpha(180),
            ),
          ),
          SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _buildUnitMixDistribution() {
    final isExpanded = _expandedChart == 'unitmix';

    return _buildCardBase(
      id: 'unitmix',
      title: 'Unit Mix Distribution',
      gradientLine: AppTheme.blueToIndigo,
      subtitle: 'Breakdown by unit type',
      child: Column(
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 300),
            height: isExpanded ? 190 : 150,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    sectionsSpace: 3,
                    centerSpaceRadius: isExpanded ? 44 : 36,
                    sections: _unitMixData.map((item) {
                      return PieChartSectionData(
                        color: item['color'],
                        value: (item['value'] as num).toDouble(),
                        showTitle: false,
                        radius: isExpanded ? 62 : 52,
                      );
                    }).toList(),
                  ),
                ),
                Positioned(
                  top: isExpanded ? 22 : 18,
                  right: 24,
                  child: Text(
                    '1 BHK',
                    style: TextStyle(
                      color: Color(0xFF3B82F6),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Positioned(
                  top: isExpanded ? 54 : 46,
                  left: 24,
                  child: Text(
                    '2 BHK',
                    style: TextStyle(
                      color: Color(0xFF10B981),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Positioned(
                  bottom: isExpanded ? 2 : 16,
                  left: 102,
                  child: Text(
                    '3 BHK',
                    style: TextStyle(
                      color: Color(0xFFF59E0B),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Positioned(
                  bottom: isExpanded ? 38 : 32,
                  right: 14,
                  child: Text(
                    '4 BHK',
                    style: TextStyle(
                      color: Color(0xFF8B5CF6),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: isExpanded ? 25 : 20),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            runSpacing: 6,
            children: _unitMixData.reversed.map((item) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: item['color'],
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 4),
                  Text(
                    '${item['name']} (${item['value']})',
                    style: TextStyle(
                      fontSize: 9,
                      color: AppTheme.textSecondaryOf(context),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectBookingsChart() {
    final isExpanded = _expandedChart == 'projbook';
    final rowHeight = isExpanded ? 30.0 : 24.0;
    final rowGap = isExpanded ? 12.0 : 10.0;
    final requiredChartHeight =
        _projectWiseBookings.length * (rowHeight + rowGap) + 10.0;
    final chartHeight = isExpanded
        ? (requiredChartHeight > 210.0 ? requiredChartHeight : 210.0)
        : 170.0;

    const maxAxis = 340.0;
    double tooltipTopForIndex(int index) {
      final rawTop = index * (rowHeight + rowGap) + 8.0;
      final maxTop = chartHeight - 96.0;
      return rawTop.clamp(0.0, maxTop);
    }

    return _buildCardBase(
      id: 'projbook',
      title: 'Project Bookings',
      gradientLine: AppTheme.emeraldToTeal,
      subtitle: 'Bookings & site visits by project',
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedContainer(
                duration: Duration(milliseconds: 300),
                height: chartHeight,
                child: ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: _projectWiseBookings.length,
                  itemBuilder: (context, index) {
                    final item = _projectWiseBookings[index];
                    final siteVisits = (item['siteVisits'] as num).toDouble();
                    final bookings = (item['bookings'] as num).toDouble();
                    final isSelected = _selectedProjectBookingIndex == index;
                    return Padding(
                      padding: EdgeInsets.only(bottom: rowGap),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 70,
                            child: Text(
                              item['name'].toString().replaceAll(' ', '\n'),
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                fontSize: 9,
                                color: AppTheme.textSecondaryOf(context),
                                fontWeight: FontWeight.w600,
                                height: 1.1,
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (_selectedProjectBookingIndex == index) {
                                    _selectedProjectBookingIndex = null;
                                    _projectBookingTooltipTimer?.cancel();
                                  } else {
                                    _selectedProjectBookingIndex = index;
                                    _projectBookingTooltipTimer?.cancel();
                                    _projectBookingTooltipTimer = Timer(
                                      Duration(seconds: 5),
                                      () {
                                        if (mounted &&
                                            _selectedProjectBookingIndex ==
                                                index) {
                                          setState(
                                            () => _selectedProjectBookingIndex =
                                                null,
                                          );
                                        }
                                      },
                                    );
                                  }
                                });
                              },
                              child: Stack(
                                children: [
                                  if (isSelected)
                                    Container(
                                      height: rowHeight,
                                      decoration: BoxDecoration(
                                        color: Color(0xFFE5E7EB),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                  Column(
                                    children: [
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: FractionallySizedBox(
                                          widthFactor:
                                              ((siteVisits / maxAxis).clamp(
                                                0.0,
                                                1.0,
                                              )).toDouble(),
                                          child: Container(
                                            height: rowHeight / 2.3,
                                            decoration: BoxDecoration(
                                              color: Color(0xFF3B82F6),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: FractionallySizedBox(
                                          widthFactor:
                                              ((bookings / maxAxis).clamp(
                                                0.0,
                                                1.0,
                                              )).toDouble(),
                                          child: Container(
                                            height: rowHeight / 2.3,
                                            decoration: BoxDecoration(
                                              color: Color(0xFF10B981),
                                              borderRadius:
                                                  BorderRadius.circular(4),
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
                        ],
                      ),
                    );
                  },
                ),
              ),
              if (_selectedProjectBookingIndex != null)
                Positioned(
                  top: tooltipTopForIndex(_selectedProjectBookingIndex!),
                  left: 132,
                  child: Material(
                    elevation: 8,
                    borderRadius: BorderRadius.circular(12),
                    shadowColor: Colors.black.withAlpha(
                      AppTheme.isDark(context) ? 110 : 60,
                    ),
                    child: Container(
                      width: 140,
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.cardOf(context),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.borderOf(context)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _projectWiseBookings[_selectedProjectBookingIndex!]['name'],
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimaryOf(context),
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Site Visits : ${_projectWiseBookings[_selectedProjectBookingIndex!]['siteVisits']}',
                            style: TextStyle(
                              fontSize: 10,
                              color: Color(0xFF3B82F6),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Bookings : ${_projectWiseBookings[_selectedProjectBookingIndex!]['bookings']}',
                            style: TextStyle(
                              fontSize: 10,
                              color: Color(0xFF10B981),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 6),
          Row(
            children: [
              SizedBox(width: 80),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '0',
                      style: TextStyle(
                        fontSize: 9,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ),
                    Text(
                      '85',
                      style: TextStyle(
                        fontSize: 9,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ),
                    Text(
                      '170',
                      style: TextStyle(
                        fontSize: 9,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ),
                    Text(
                      '255',
                      style: TextStyle(
                        fontSize: 9,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ),
                    Text(
                      '340',
                      style: TextStyle(
                        fontSize: 9,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLegendItem(Color(0xFF3B82F6), 'Site Visits'),
              SizedBox(width: 16),
              _buildLegendItem(Color(0xFF10B981), 'Bookings'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMonthlyTrendsChart() {
    final isExpanded = _expandedChart == 'trends';
    final chartHeight = isExpanded ? 200.0 : 160.0;
    const monthLabels = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];

    final visitsData = LineChartBarData(
      spots: [
        FlSpot(0, 120),
        FlSpot(1, 145),
        FlSpot(2, 180),
        FlSpot(3, 160),
        FlSpot(4, 210),
        FlSpot(5, 195),
      ],
      isCurved: true,
      color: Color(0xFF3B82F6),
      barWidth: 2,
      isStrokeCapRound: true,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, percent, barData, index) {
          return FlDotCirclePainter(
            radius: 3.2,
            color: Colors.white,
            strokeWidth: 2,
            strokeColor: Color(0xFF3B82F6),
          );
        },
      ),
      belowBarData: BarAreaData(
        show: true,
        gradient: LinearGradient(
          colors: [
            Color(0xFF3B82F6).withAlpha(76),
            Color(0xFF3B82F6).withAlpha(0),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
    );

    final bookingsData = LineChartBarData(
      spots: [
        FlSpot(0, 22),
        FlSpot(1, 28),
        FlSpot(2, 35),
        FlSpot(3, 30),
        FlSpot(4, 42),
        FlSpot(5, 38),
      ],
      isCurved: true,
      color: Color(0xFF8B5CF6),
      barWidth: 2,
      isStrokeCapRound: true,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, percent, barData, index) {
          return FlDotCirclePainter(
            radius: 3.2,
            color: Colors.white,
            strokeWidth: 2,
            strokeColor: Color(0xFF8B5CF6),
          );
        },
      ),
      belowBarData: BarAreaData(
        show: true,
        gradient: LinearGradient(
          colors: [
            Color(0xFF8B5CF6).withAlpha(76),
            Color(0xFF8B5CF6).withAlpha(0),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
    );

    return _buildCardBase(
      id: 'trends',
      title: 'Monthly Trends',
      gradientLine: AppTheme.violetToPurple,
      subtitle: 'Booking & visit trends over time',
      child: Column(
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 300),
            height: chartHeight,
            padding: EdgeInsets.only(left: 4, right: 10, top: 4),
            child: LineChart(
              LineChartData(
                showingTooltipIndicators: _selectedTrendsIndex != null
                    ? [
                        ShowingTooltipIndicators([
                          LineBarSpot(
                            visitsData,
                            0,
                            visitsData.spots[_selectedTrendsIndex!],
                          ),
                          LineBarSpot(
                            bookingsData,
                            1,
                            bookingsData.spots[_selectedTrendsIndex!],
                          ),
                        ]),
                      ]
                    : [],
                lineTouchData: LineTouchData(
                  handleBuiltInTouches: false,
                  getTouchedSpotIndicator:
                      (LineChartBarData barData, List<int> spotIndexes) {
                        return spotIndexes.map((index) {
                          return TouchedSpotIndicatorData(
                            FlLine(color: Colors.black12, strokeWidth: 1),
                            FlDotData(show: false),
                          );
                        }).toList();
                      },
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipColor: (_) => AppTheme.cardOf(context),
                    tooltipBorderRadius: BorderRadius.circular(12),
                    tooltipPadding: EdgeInsets.all(12),
                    tooltipMargin: 10,
                    tooltipHorizontalAlignment: FLHorizontalAlignment.left,
                    fitInsideHorizontally: true,
                    fitInsideVertically: true,
                    tooltipBorder: BorderSide(
                      color: AppTheme.borderOf(context),
                      width: 1.5,
                    ),
                    getTooltipItems: (touchedSpots) {
                      return touchedSpots.map((spot) {
                        final isFirst = spot == touchedSpots.first;
                        final month = monthLabels[spot.x.toInt()];
                        final isVisits = spot.barIndex == 0;
                        return LineTooltipItem(
                          isFirst ? '$month\n\n' : '',
                          TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimaryOf(context),
                          ),
                          children: [
                            TextSpan(
                              text:
                                  '${isVisits ? "Visits" : "Bookings"} : ${spot.y.toInt()}',
                              style: TextStyle(
                                fontSize: 10,
                                color: isVisits
                                    ? Color(0xFF3B82F6)
                                    : Color(0xFF8B5CF6),
                              ),
                            ),
                          ],
                        );
                      }).toList();
                    },
                  ),
                  touchCallback:
                      (FlTouchEvent event, LineTouchResponse? response) {
                        if (event is! FlTapUpEvent) return;
                        if (response == null ||
                            response.lineBarSpots == null ||
                            response.lineBarSpots!.isEmpty) {
                          _trendsTooltipTimer?.cancel();
                          setState(() => _selectedTrendsIndex = null);
                          return;
                        }
                        setState(() {
                          final spotIndex =
                              response.lineBarSpots!.first.spotIndex;
                          if (_selectedTrendsIndex == spotIndex) {
                            _selectedTrendsIndex = null;
                            _trendsTooltipTimer?.cancel();
                          } else {
                            _selectedTrendsIndex = spotIndex;
                            _trendsTooltipTimer?.cancel();
                            _trendsTooltipTimer = Timer(
                              Duration(seconds: 5),
                              () {
                                if (mounted &&
                                    _selectedTrendsIndex == spotIndex) {
                                  setState(() => _selectedTrendsIndex = null);
                                }
                              },
                            );
                          }
                        });
                      },
                ),
                gridData: FlGridData(show: false),
                extraLinesData: ExtraLinesData(
                  verticalLines: _selectedTrendsIndex != null
                      ? [
                          VerticalLine(
                            x: _selectedTrendsIndex!.toDouble(),
                            color: Color(0xFFCBD5E1),
                            strokeWidth: 1.2,
                          ),
                        ]
                      : [],
                ),
                titlesData: FlTitlesData(
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 22,
                      interval: 1,
                      getTitlesWidget: (value, meta) {
                        final rounded = value.round();
                        final isWholeNumberTick =
                            (value - rounded.toDouble()).abs() < 0.001;
                        if (!isWholeNumberTick) return SizedBox.shrink();
                        if (rounded >= 0 && rounded < monthLabels.length) {
                          final isSelected = _selectedTrendsIndex == rounded;
                          return Text(
                            monthLabels[rounded],
                            style: TextStyle(
                              fontSize: 9,
                              color: isSelected
                                  ? AppTheme.textPrimaryOf(context)
                                  : AppTheme.textSecondaryOf(context),
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          );
                        }
                        return Text('');
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 22,
                      interval: 55,
                      getTitlesWidget: (value, meta) {
                        if (value % 55 != 0) return SizedBox.shrink();
                        return Text(
                          value.toInt().toString(),
                          style: TextStyle(
                            fontSize: 9,
                            color: AppTheme.textSecondaryOf(context),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                minX: 0,
                maxX: 5,
                minY: 0,
                maxY: 220,
                lineBarsData: [visitsData, bookingsData],
              ),
            ),
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLegendItem(Color(0xFF3B82F6), 'Visits'),
              SizedBox(width: 16),
              _buildLegendItem(Color(0xFF8B5CF6), 'Bookings'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 9,
            color: AppTheme.textSecondaryOf(context),
          ),
        ),
      ],
    );
  }
}
