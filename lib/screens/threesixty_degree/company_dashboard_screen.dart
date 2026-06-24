import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../theme/app_theme.dart';
import '../../widgets/threesixty/period_filter_drawer.dart';

class CompanyDashboardScreen extends StatefulWidget {
  const CompanyDashboardScreen({super.key});

  @override
  State<CompanyDashboardScreen> createState() => _CompanyDashboardScreenState();
}

class _CompanyDashboardScreenState extends State<CompanyDashboardScreen> {
  String _activeFilter = 'thismonth';
  DateTimeRange? _dateRange;
  String? _expandedChart;
  int? _selectedInventoryIndex;
  Timer? _inventoryTooltipTimer;
  int? _selectedSiteVisitIndex;
  Timer? _siteVisitTooltipTimer;
  int? _selectedSalesIndex;
  Timer? _salesTooltipTimer;
  int? _selectedRevenueIndex;
  Timer? _revenueTooltipTimer;

  @override
  void dispose() {
    _inventoryTooltipTimer?.cancel();
    _siteVisitTooltipTimer?.cancel();
    _salesTooltipTimer?.cancel();
    _revenueTooltipTimer?.cancel();
    super.dispose();
  }

  // Mock data matching the React version
  final List<Map<String, dynamic>> _overallStats = [
    {
      "label": "Total Booking",
      "value": "156",
      "change": "+12.3%",
      "up": true,
      "gradient": AppTheme.blueToIndigo,
      "bgGradient": [
        Color(0xFFEFF6FF),
        Color(0xFFE0E7FF),
      ], // blue-50 to indigo-50
      "borderColor": Color(0xFFBFDBFE), // blue-200
    },
    {
      "label": "Revenue",
      "value": "₹42.5Cr",
      "change": "+8.7%",
      "up": true,
      "gradient": AppTheme.emeraldToTeal,
      "bgGradient": [
        Color(0xFFECFDF5),
        Color(0xFFF0FDFA),
      ], // emerald-50 to teal-50
      "borderColor": Color(0xFFA7F3D0), // emerald-200
    },
    {
      "label": "Site Visit Growth",
      "value": "18.5%",
      "change": "+5.2%",
      "up": true,
      "gradient": AppTheme.violetToPurple,
      "bgGradient": [
        Color(0xFFF5F3FF),
        Color(0xFFFAF5FF),
      ], // violet-50 to purple-50
      "borderColor": Color(0xFFDDD6FE), // violet-200
    },
    {
      "label": "Booking Conv.",
      "value": "24.3%",
      "change": "-2.1%",
      "up": false,
      "gradient": AppTheme.amberToOrange,
      "bgGradient": [
        Color(0xFFFFFBEB),
        Color(0xFFFFF7ED),
      ], // amber-50 to orange-50
      "borderColor": Color(0xFFFDE68A), // amber-200
    },
    {
      "label": "Lead Growth",
      "value": "32.8%",
      "change": "+15.4%",
      "up": true,
      "gradient": AppTheme.roseToPink,
      "bgGradient": [
        Color(0xFFFFF1F2),
        Color(0xFFFDF2F8),
      ], // rose-50 to pink-50
      "borderColor": Color(0xFFFECDD3), // rose-200
    },
  ];

  final List<Map<String, dynamic>> _inventoryData = [
    {"name": "GBK Towers", "sold": 420, "reserved": 180, "available": 200},
    {"name": "Sky Heights", "sold": 350, "reserved": 120, "available": 330},
    {"name": "Palm Villas", "sold": 280, "reserved": 90, "available": 130},
    {"name": "Metro Park", "sold": 190, "reserved": 60, "available": 250},
  ];

  final List<Map<String, dynamic>> _topBookedProjects = [
    {"name": "GBK Towers", "bookings": 85, "percentage": 35},
    {"name": "Sky Heights", "bookings": 62, "percentage": 26},
    {"name": "Palm Villas", "bookings": 48, "percentage": 20},
    {"name": "Metro Park", "bookings": 28, "percentage": 12},
    {"name": "Green Valley", "bookings": 18, "percentage": 7},
  ];

  final List<Map<String, dynamic>> _salesPerformanceData = [
    {"name": "Ashwini S.", "conversions": 2450},
    {"name": "Kasturi M.", "conversions": 2100},
    {"name": "Harshala K.", "conversions": 1800},
    {"name": "Kirtika A.", "conversions": 1200},
    {"name": "Pragati G.", "conversions": 680},
    {"name": "Sheryl A.", "conversions": 420},
    {"name": "Prem T.", "conversions": 380},
  ];

  final List<Map<String, dynamic>> _topCPData = [
    {"name": "Empire Realty", "bookings": 45, "revenue": "₹12.5Cr"},
    {"name": "Prime Properties", "bookings": 38, "revenue": "₹9.8Cr"},
    {"name": "Skyline Partners", "bookings": 32, "revenue": "₹8.2Cr"},
    {"name": "Metro Associates", "bookings": 25, "revenue": "₹6.5Cr"},
  ];

  final List<Map<String, dynamic>> _bookingFlowData = [
    {"stage": "Leads", "value": 8500, "color": Color(0xFF3B82F6)},
    {"stage": "Site Visits", "value": 3200, "color": Color(0xFF8B5CF6)},
    {"stage": "Interested", "value": 1800, "color": Color(0xFFF59E0B)},
    {"stage": "Negotiation", "value": 920, "color": Color(0xFF10B981)},
    {"stage": "Booked", "value": 420, "color": Color(0xFFEC4899)},
  ];

  void _toggleExpand(String chartId) {
    setState(() {
      if (_expandedChart == chartId) {
        _expandedChart = null;
      } else {
        _expandedChart = chartId;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.backgroundOf(context),
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 100), // bottom nav spacer
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: EdgeInsets.fromLTRB(10, 16, 16, 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Company Dashboard',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimaryOf(context),
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          '360° Company Analytics',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textSecondaryOf(
                              context,
                            ).withAlpha(200),
                          ),
                        ),
                      ],
                    ),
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
                          color: AppTheme.blue500.withAlpha(25), // info/5
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppTheme.blue500.withAlpha(40),
                          ), // info/15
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
                                  ? "${_dateRange!.start.day}/${_dateRange!.start.month} - ${_dateRange!.end.day}/${_dateRange!.end.month}"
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

              // Overall Stats (Horizontal Scroll)
              SizedBox(
                height: 105,
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: _overallStats.length,
                  itemBuilder: (context, index) {
                    final stat = _overallStats[index];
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

              // Content blocks
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    _buildInventoryStatusChart(),
                    SizedBox(height: 16),
                    _buildVisitsVsLeadsChart(),
                    SizedBox(height: 16),
                    _buildTopBookedProjects(),
                    SizedBox(height: 16),
                    _buildSalesPerformanceChart(),
                    SizedBox(height: 16),
                    _buildTopChannelPartners(),
                    SizedBox(height: 16),
                    _buildRevenueFlowChart(),
                    SizedBox(height: 16),
                    _buildBookingFlow(),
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
    double? collapsedMinHeight,
    double? expandedMinHeight,
  }) {
    final isExpanded = _expandedChart == id;
    final minHeight = isExpanded
        ? (expandedMinHeight ?? collapsedMinHeight ?? 0)
        : (collapsedMinHeight ?? 0);

    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      padding: EdgeInsets.all(16),
      constraints: BoxConstraints(minHeight: minHeight),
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

  Widget _buildInventoryStatusChart() {
    final isExpanded = _expandedChart == 'inventory';

    double maxTotal = 0;
    for (var d in _inventoryData) {
      final total =
          (d['sold'] as int) + (d['reserved'] as int) + (d['available'] as int);
      if (total > maxTotal) maxTotal = total.toDouble();
    }

    return _buildCardBase(
      id: 'inventory',
      title: 'Inventory Status',
      gradientLine: AppTheme.blueToIndigo,
      subtitle: 'Sold, Reserved & Available by Project',
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedContainer(
                duration: Duration(milliseconds: 300),
                height: isExpanded ? 200 : 160,
                child: ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: _inventoryData.length,
                  itemBuilder: (context, index) {
                    final d = _inventoryData[index];
                    final total = d['sold'] + d['reserved'] + d['available'];
                    return AnimatedPadding(
                      duration: Duration(milliseconds: 300),
                      padding: EdgeInsets.only(bottom: isExpanded ? 14 : 12),
                      child: Row(
                        children: [
                          Container(
                            width: 65,
                            padding: EdgeInsets.only(right: 8),
                            alignment: Alignment.centerRight,
                            child: Text(
                              d['name'].toString().replaceAll(' ', '\n'),
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textSecondaryOf(context),
                                height: 1.2,
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (_selectedInventoryIndex == index) {
                                    _selectedInventoryIndex = null;
                                    _inventoryTooltipTimer?.cancel();
                                  } else {
                                    _selectedInventoryIndex = index;
                                    _inventoryTooltipTimer?.cancel();
                                    _inventoryTooltipTimer = Timer(
                                      Duration(seconds: 5),
                                      () {
                                        if (mounted) {
                                          setState(() {
                                            if (_selectedInventoryIndex ==
                                                index) {
                                              _selectedInventoryIndex = null;
                                            }
                                          });
                                        }
                                      },
                                    );
                                  }
                                });
                              },
                              child: Row(
                                children: [
                                  if ((d['sold'] as int) > 0)
                                    Flexible(
                                      flex: d['sold'] as int,
                                      child: AnimatedContainer(
                                        duration: Duration(milliseconds: 300),
                                        height: isExpanded ? 32 : 24,
                                        decoration: BoxDecoration(
                                          color: Color(0xFFF59E0B),
                                          borderRadius: BorderRadius.horizontal(
                                            left: Radius.circular(4),
                                          ),
                                        ),
                                      ),
                                    ),
                                  if ((d['reserved'] as int) > 0)
                                    Flexible(
                                      flex: d['reserved'] as int,
                                      child: AnimatedContainer(
                                        duration: Duration(milliseconds: 300),
                                        height: isExpanded ? 32 : 24,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF3B82F6),
                                        ),
                                      ),
                                    ),
                                  if ((d['available'] as int) > 0)
                                    Flexible(
                                      flex: d['available'] as int,
                                      child: AnimatedContainer(
                                        duration: Duration(milliseconds: 300),
                                        height: isExpanded ? 32 : 24,
                                        decoration: BoxDecoration(
                                          color: Color(0xFFEC4899),
                                          borderRadius: BorderRadius.horizontal(
                                            right: Radius.circular(4),
                                          ),
                                        ),
                                      ),
                                    ),
                                  if (maxTotal - total > 0)
                                    Flexible(
                                      flex: (maxTotal - total).toInt(),
                                      child: SizedBox(),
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
              if (_selectedInventoryIndex != null)
                Positioned(
                  top:
                      (_selectedInventoryIndex! * (isExpanded ? 46.0 : 36.0)) -
                      10,
                  left: 90,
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _inventoryData[_selectedInventoryIndex!]['name'],
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.textSecondaryOf(context),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  _inventoryTooltipTimer?.cancel();
                                  setState(() {
                                    _selectedInventoryIndex = null;
                                  });
                                },
                                child: Icon(
                                  LucideIcons.x,
                                  size: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          Row(
                            children: [
                              Text(
                                "Sold : ",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFFF59E0B),
                                ),
                              ),
                              Text(
                                _inventoryData[_selectedInventoryIndex!]['sold']
                                    .toString(),
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFF59E0B),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                "Reserved : ",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF3B82F6),
                                ),
                              ),
                              Text(
                                _inventoryData[_selectedInventoryIndex!]['reserved']
                                    .toString(),
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF3B82F6),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                "Available : ",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFFEC4899),
                                ),
                              ),
                              Text(
                                _inventoryData[_selectedInventoryIndex!]['available']
                                    .toString(),
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFEC4899),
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
          Row(
            children: [
              SizedBox(width: 65),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [0, 0.25, 0.5, 0.75, 1.0].map((percent) {
                    return Text(
                      (maxTotal * percent).toInt().toString(),
                      style: TextStyle(fontSize: 9, color: Colors.grey),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLegendItem(Color(0xFFF59E0B), "Sold"),
              SizedBox(width: 16),
              _buildLegendItem(Color(0xFF3B82F6), "Reserved"),
              SizedBox(width: 16),
              _buildLegendItem(Color(0xFFEC4899), "Available"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVisitsVsLeadsChart() {
    final isExpanded = _expandedChart == 'sitevisit';
    final chartHeight = isExpanded ? 200.0 : 160.0;
    const monthLabels = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"];

    final leadsBarData = LineChartBarData(
      spots: [
        FlSpot(0, 3500),
        FlSpot(1, 4200),
        FlSpot(2, 3800),
        FlSpot(3, 5100),
        FlSpot(4, 5800),
        FlSpot(5, 4900),
      ],
      isCurved: true,
      color: Color(0xFF3B82F6),
      barWidth: 2,
      isStrokeCapRound: true,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, percent, barData, index) {
          return FlDotCirclePainter(
            radius: 3.5,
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

    final visitsBarData = LineChartBarData(
      spots: [
        FlSpot(0, 1200),
        FlSpot(1, 1400),
        FlSpot(2, 1100),
        FlSpot(3, 1600),
        FlSpot(4, 1800),
        FlSpot(5, 1500),
      ],
      isCurved: true,
      color: Color(0xFF8B5CF6),
      barWidth: 2,
      isStrokeCapRound: true,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, percent, barData, index) {
          return FlDotCirclePainter(
            radius: 3.5,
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
      id: 'sitevisit',
      title: 'Visits vs Leads',
      gradientLine: AppTheme.violetToPurple,
      subtitle: 'Lead-to-Visit ratio across projects',
      child: Column(
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 300),
            height: chartHeight,
            padding: EdgeInsets.only(left: 4, right: 10, top: 4),
            child: LineChart(
              LineChartData(
                showingTooltipIndicators: _selectedSiteVisitIndex != null
                    ? [
                        ShowingTooltipIndicators([
                          LineBarSpot(
                            leadsBarData,
                            0,
                            leadsBarData.spots[_selectedSiteVisitIndex!],
                          ),
                          LineBarSpot(
                            visitsBarData,
                            1,
                            visitsBarData.spots[_selectedSiteVisitIndex!],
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
                    tooltipMargin: 12,
                    tooltipHorizontalAlignment: FLHorizontalAlignment.left,
                    tooltipHorizontalOffset: 10,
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
                        final isLeads = spot.barIndex == 0;
                        final color = isLeads
                            ? Color(0xFF3B82F6)
                            : Color(0xFF8B5CF6);
                        final label = isLeads ? "Leads" : "Site Visits";

                        return LineTooltipItem(
                          isFirst ? '$month\n\n' : '',
                          TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimaryOf(context),
                          ),
                          children: [
                            TextSpan(
                              text: '$label : ${spot.y.toInt()}',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.normal,
                                color: color,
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
                          _siteVisitTooltipTimer?.cancel();
                          setState(() => _selectedSiteVisitIndex = null);
                          return;
                        }
                        setState(() {
                          final spotIndex =
                              response.lineBarSpots!.first.spotIndex;
                          if (_selectedSiteVisitIndex == spotIndex) {
                            _selectedSiteVisitIndex = null;
                            _siteVisitTooltipTimer?.cancel();
                          } else {
                            _selectedSiteVisitIndex = spotIndex;
                            _siteVisitTooltipTimer?.cancel();
                            _siteVisitTooltipTimer = Timer(
                              Duration(seconds: 5),
                              () {
                                if (mounted &&
                                    _selectedSiteVisitIndex == spotIndex) {
                                  setState(
                                    () => _selectedSiteVisitIndex = null,
                                  );
                                }
                              },
                            );
                          }
                        });
                      },
                ),
                gridData: FlGridData(show: false),
                extraLinesData: ExtraLinesData(
                  verticalLines: _selectedSiteVisitIndex != null
                      ? [
                          VerticalLine(
                            x: _selectedSiteVisitIndex!.toDouble(),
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
                        if (!isWholeNumberTick) {
                          return SizedBox.shrink();
                        }
                        if (rounded >= 0 && rounded < monthLabels.length) {
                          final isSelected = _selectedSiteVisitIndex == rounded;
                          return Text(
                            monthLabels[rounded],
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: isSelected
                                  ? AppTheme.textPrimaryOf(context)
                                  : AppTheme.textSecondaryOf(context),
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
                      reservedSize: 32,
                      interval: 1500,
                      getTitlesWidget: (value, meta) {
                        if (value % 1500 != 0) return SizedBox.shrink();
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
                maxY: 6000,
                lineBarsData: [leadsBarData, visitsBarData],
              ),
            ),
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLegendItem(Color(0xFF3B82F6), "Leads"),
              SizedBox(width: 16),
              _buildLegendItem(Color(0xFF8B5CF6), "Site Visits"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopBookedProjects() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderOf(context).withAlpha(128)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 16,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: AppTheme.emeraldToTeal,
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(width: 8),
              Text(
                "Top Booked Projects",
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: AppTheme.textPrimaryOf(context),
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          Text(
            "Projects with maximum bookings",
            style: TextStyle(
              fontSize: 10,
              color: AppTheme.textSecondaryOf(context).withAlpha(180),
            ),
          ),
          SizedBox(height: 16),
          Column(
            children: List.generate(_topBookedProjects.length, (index) {
              final p = _topBookedProjects[index];
              return Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: AppTheme.emeraldToTeal,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "${index + 1}",
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                p['name'],
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.textPrimaryOf(context),
                                ),
                              ),
                              Text(
                                p['bookings'].toString(),
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.emerald500,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Container(
                            height: 6,
                            decoration: BoxDecoration(
                              color: Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(3),
                            ), // slate-100
                            child: FractionallySizedBox(
                              widthFactor: p['percentage'] / 100,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: AppTheme.emeraldToTeal,
                                  ),
                                  borderRadius: BorderRadius.circular(3),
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
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildSalesPerformanceChart() {
    final isExpanded = _expandedChart == 'sales';
    const axisMax = 2600.0;
    const xAxisLabels = [0, 650, 1300, 1950, 2600];
    final rowBottomPadding = isExpanded ? 12.0 : 10.0;
    final rowHeight = isExpanded ? 34.0 : 28.0;
    final requiredChartHeight =
        _salesPerformanceData.length * (rowHeight + rowBottomPadding);
    final intialRequiredChartHeight =
        _salesPerformanceData.length * (rowHeight + rowBottomPadding) - 4.0;
    final chartHeight = isExpanded
        ? (requiredChartHeight > 220.0 ? requiredChartHeight : 220.0)
        : intialRequiredChartHeight;
    final salesCardCollapsedMinHeight = intialRequiredChartHeight + 96.0;
    final salesCardExpandedMinHeight = chartHeight + 96.0;

    double tooltipTopForIndex(int index) {
      final rawTop = (index * (rowHeight + rowBottomPadding)) - 6;
      final maxTop = chartHeight - 90.0;
      return rawTop.clamp(0.0, maxTop);
    }

    return _buildCardBase(
      id: 'sales',
      title: 'Sales Performance',
      gradientLine: AppTheme.cyanToBlue,
      subtitle: 'Top closers ranked by conversions',
      collapsedMinHeight: salesCardCollapsedMinHeight,
      expandedMinHeight: salesCardExpandedMinHeight,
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
                  itemCount: _salesPerformanceData.length,
                  itemBuilder: (context, index) {
                    final data = _salesPerformanceData[index];
                    final conversions = (data['conversions'] as num)
                        .toDouble()
                        .clamp(0, axisMax);
                    final widthFactor = (conversions / axisMax).clamp(0.0, 1.0);
                    final isSelected = _selectedSalesIndex == index;

                    return Padding(
                      padding: EdgeInsets.only(bottom: rowBottomPadding),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 78,
                            child: Text(
                              data['name'].toString().replaceAll(' ', ''),
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textSecondaryOf(context),
                                height: 1.2,
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (_selectedSalesIndex == index) {
                                    _selectedSalesIndex = null;
                                    _salesTooltipTimer?.cancel();
                                  } else {
                                    _selectedSalesIndex = index;
                                    _salesTooltipTimer?.cancel();
                                    _salesTooltipTimer = Timer(
                                      Duration(seconds: 5),
                                      () {
                                        if (mounted &&
                                            _selectedSalesIndex == index) {
                                          setState(
                                            () => _selectedSalesIndex = null,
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
                                          color: Color(0xFFE5E7EB),
                                          borderRadius: BorderRadius.circular(
                                            3,
                                          ),
                                        ),
                                      ),
                                    FractionallySizedBox(
                                      widthFactor: widthFactor,
                                      child: Container(
                                        height: rowHeight,
                                        decoration: BoxDecoration(
                                          color:
                                              AppTheme
                                                  .salesPerformanceShades[index %
                                                  AppTheme
                                                      .salesPerformanceShades
                                                      .length],
                                          borderRadius: BorderRadius.horizontal(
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
              if (_selectedSalesIndex != null)
                Positioned(
                  top: tooltipTopForIndex(_selectedSalesIndex!),
                  left: 148,
                  child: Material(
                    elevation: 8,
                    borderRadius: BorderRadius.circular(14),
                    shadowColor: Colors.black.withAlpha(
                      AppTheme.isDark(context) ? 110 : 60,
                    ),
                    child: Container(
                      width: 160,
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppTheme.cardOf(context),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppTheme.borderOf(context)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _salesPerformanceData[_selectedSalesIndex!]['name']
                                .toString(),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textPrimaryOf(context),
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Conversions : ${_salesPerformanceData[_selectedSalesIndex!]['conversions']}',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.cyan500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
          Row(
            children: [
              SizedBox(width: 88),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: xAxisLabels.map((tick) {
                    return Text(
                      tick.toString(),
                      style: TextStyle(
                        fontSize: 9,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopChannelPartners() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderOf(context).withAlpha(128)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 16,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: AppTheme.amberToOrange,
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(width: 8),
              Text(
                "Top Channel Partners",
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: AppTheme.textPrimaryOf(context),
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          Text(
            "Best CP by booking performance",
            style: TextStyle(
              fontSize: 10,
              color: AppTheme.textSecondaryOf(context).withAlpha(180),
            ),
          ),
          SizedBox(height: 16),
          Column(
            children: List.generate(_topCPData.length, (index) {
              final cp = _topCPData[index];
              return Container(
                margin: EdgeInsets.only(bottom: 8),
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFFFBEB), Color(0xFFFFF7ED)],
                  ), // amber-50 to orange-50
                  border: Border.all(color: Color(0xFFFEF3C7)), // amber-100
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: AppTheme.amberToOrange,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "#${index + 1}",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            cp['name'],
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.darkBackground,
                            ),
                          ),
                          Text(
                            "${cp['bookings']} bookings • ${cp['revenue']}",
                            style: TextStyle(
                              fontSize: 9,
                              color: AppTheme.darkBackground,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      LucideIcons.trendingUp,
                      size: 14,
                      color: AppTheme.emerald500,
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

  Widget _buildRevenueFlowChart() {
    final isExpanded = _expandedChart == 'revenue';
    const monthLabels = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
    ];
    const revenueSpots = [
      FlSpot(0, 3.2),
      FlSpot(1, 4.1),
      FlSpot(2, 3.8),
      FlSpot(3, 5.2),
      FlSpot(4, 6.8),
      FlSpot(5, 7.5),
      FlSpot(6, 6.2),
      FlSpot(7, 8.1),
    ];
    final requiredChartHeight = monthLabels.length * 25.0;
    final intialRequiredChartHeight = monthLabels.length * 20.0;
    final chartHeight = isExpanded
        ? (requiredChartHeight > 200.0 ? requiredChartHeight : 200.0)
        : intialRequiredChartHeight;
    final revenueCardCollapsedMinHeight = intialRequiredChartHeight + 96.0;
    final revenueCardExpandedMinHeight = chartHeight + 96.0;

    String formatRevenueValue(double value) {
      return value == value.roundToDouble()
          ? value.toInt().toString()
          : value.toStringAsFixed(1);
    }

    final revenueBarData = LineChartBarData(
      spots: revenueSpots,
      isCurved: true,
      color: Color(0xFF10B981), // emerald-500
      barWidth: 2.5,
      isStrokeCapRound: true,
      dotData: FlDotData(
        show: true,
        getDotPainter: (spot, percent, barData, index) {
          return FlDotCirclePainter(
            radius: 3.8,
            color: Colors.white,
            strokeWidth: 2.5,
            strokeColor: Color(0xFF10B981),
          );
        },
      ),
      belowBarData: BarAreaData(
        show: true,
        gradient: LinearGradient(
          colors: [
            Color(0xFF10B981).withAlpha(76),
            Color(0xFF10B981).withAlpha(0),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
    );

    return _buildCardBase(
      id: 'revenue',
      title: 'Revenue Flow',
      gradientLine: AppTheme.emeraldToGreen,
      subtitle: 'Revenue trends across time',
      collapsedMinHeight: revenueCardCollapsedMinHeight,
      expandedMinHeight: revenueCardExpandedMinHeight,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        height: chartHeight,
        padding: EdgeInsets.only(left: 4, right: 10, top: 4),
        child: LineChart(
          LineChartData(
            showingTooltipIndicators: _selectedRevenueIndex != null
                ? [
                    ShowingTooltipIndicators([
                      LineBarSpot(
                        revenueBarData,
                        0,
                        revenueSpots[_selectedRevenueIndex!],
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
                tooltipMargin: 12,
                tooltipHorizontalAlignment: FLHorizontalAlignment.left,
                tooltipHorizontalOffset: 8,
                fitInsideHorizontally: true,
                fitInsideVertically: true,
                tooltipBorder: BorderSide(
                  color: AppTheme.borderOf(context),
                  width: 1.5,
                ),
                getTooltipItems: (touchedSpots) {
                  return touchedSpots.map((spot) {
                    final month = monthLabels[spot.x.toInt()];
                    return LineTooltipItem(
                      '$month\n\n',
                      TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimaryOf(context),
                      ),
                      children: [
                        TextSpan(
                          text: 'Revenue : ₹${formatRevenueValue(spot.y)}Cr',
                          style: TextStyle(
                            fontSize: 10,
                            color: AppTheme.emerald500,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    );
                  }).toList();
                },
              ),
              touchCallback: (FlTouchEvent event, LineTouchResponse? response) {
                if (event is! FlTapUpEvent) return;
                if (response == null ||
                    response.lineBarSpots == null ||
                    response.lineBarSpots!.isEmpty) {
                  _revenueTooltipTimer?.cancel();
                  setState(() => _selectedRevenueIndex = null);
                  return;
                }
                setState(() {
                  final spotIndex = response.lineBarSpots!.first.spotIndex;
                  if (_selectedRevenueIndex == spotIndex) {
                    _selectedRevenueIndex = null;
                    _revenueTooltipTimer?.cancel();
                  } else {
                    _selectedRevenueIndex = spotIndex;
                    _revenueTooltipTimer?.cancel();
                    _revenueTooltipTimer = Timer(Duration(seconds: 5), () {
                      if (mounted && _selectedRevenueIndex == spotIndex) {
                        setState(() => _selectedRevenueIndex = null);
                      }
                    });
                  }
                });
              },
            ),
            gridData: FlGridData(show: false),
            extraLinesData: ExtraLinesData(
              verticalLines: _selectedRevenueIndex != null
                  ? [
                      VerticalLine(
                        x: _selectedRevenueIndex!.toDouble(),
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
              topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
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
                      final isSelected = _selectedRevenueIndex == rounded;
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
                  reservedSize: 32,
                  interval: 3,
                  getTitlesWidget: (value, meta) {
                    if (value % 3 != 0) return SizedBox.shrink();
                    return Text(
                      '₹${value.toInt()}Cr',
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
            maxX: 7,
            minY: 0,
            maxY: 12,
            lineBarsData: [revenueBarData],
          ),
        ),
      ),
    );
  }

  Widget _buildBookingFlow() {
    String formatWithComma(int value) {
      final text = value.toString();
      return text.replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (match) => ',',
      );
    }

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderOf(context).withAlpha(128)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 16,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: AppTheme.roseToPink,
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(width: 8),
              Text(
                "Booking Flow",
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: AppTheme.textPrimaryOf(context),
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          Text(
            "From lead to keys: booking journey breakdown",
            style: TextStyle(
              fontSize: 10,
              color: AppTheme.textSecondaryOf(context).withAlpha(180),
            ),
          ),
          SizedBox(height: 16),
          Column(
            children: List.generate(_bookingFlowData.length, (index) {
              final stage = _bookingFlowData[index];
              final maxVal = _bookingFlowData[0]['value'];
              final widthPercent = stage['value'] / maxVal * 100;
              final valueText = formatWithComma(stage['value'] as int);
              return Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    SizedBox(
                      width: 70,
                      child: Text(
                        stage['stage'],
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.textSecondaryOf(
                            context,
                          ).withAlpha(200),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final totalWidth = constraints.maxWidth;
                          final fillWidth = totalWidth * (widthPercent / 100);
                          final minInsideLabelWidth = valueText.length * 7 + 18;
                          final canShowInside =
                              fillWidth >= minInsideLabelWidth;
                          final maxOutsideLeft =
                              totalWidth - minInsideLabelWidth;
                          final outsideLabelLeft = maxOutsideLeft <= 6.0
                              ? 6.0
                              : (fillWidth + 6).clamp(6.0, maxOutsideLeft);

                          return SizedBox(
                            height: 28,
                            child: Stack(
                              children: [
                                Container(
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: AppTheme.backgroundOf(context),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                Container(
                                  width: fillWidth,
                                  height: 28,
                                  padding: EdgeInsets.only(right: 8),
                                  decoration: BoxDecoration(
                                    color: stage['color'],
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  alignment: Alignment.centerRight,
                                  child: canShowInside
                                      ? Text(
                                          valueText,
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        )
                                      : null,
                                ),
                                if (!canShowInside)
                                  Positioned(
                                    left: outsideLabelLeft,
                                    top: 6,
                                    child: Text(
                                      valueText,
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: stage['color'],
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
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
