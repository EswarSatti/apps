import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../theme/app_theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _MiniDualLineChartPainter extends CustomPainter {
  _MiniDualLineChartPainter({
    required this.walkIns,
    required this.converted,
    required this.walkColor,
    required this.convertedColor,
  });

  final List<double> walkIns;
  final List<double> converted;
  final Color walkColor;
  final Color convertedColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (walkIns.isEmpty || converted.isEmpty) return;
    final maxV = math.max(walkIns.reduce(math.max), converted.reduce(math.max));
    if (maxV == 0) return;

    Offset point(List<double> src, int i) {
      final dx = (size.width / (src.length - 1)) * i;
      final ratio = src[i] / maxV;
      final dy = size.height - (ratio * (size.height - 10)) - 4;
      return Offset(dx, dy);
    }

    Path smoothPath(List<double> src) {
      final path = Path()..moveTo(point(src, 0).dx, point(src, 0).dy);
      for (int i = 1; i < src.length; i++) {
        final p0 = point(src, i - 1);
        final p1 = point(src, i);
        final c1 = Offset((p0.dx + p1.dx) / 2, p0.dy);
        final c2 = Offset((p0.dx + p1.dx) / 2, p1.dy);
        path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, p1.dx, p1.dy);
      }
      return path;
    }

    final walkPath = smoothPath(walkIns);
    final convertedPath = smoothPath(converted);

    final areaPath = Path.from(walkPath)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      areaPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [walkColor.withAlpha(70), walkColor.withAlpha(0)],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );

    canvas.drawPath(
      walkPath,
      Paint()
        ..color = walkColor
        ..strokeWidth = 2.3
        ..style = PaintingStyle.stroke,
    );
    canvas.drawPath(
      convertedPath,
      Paint()
        ..color = convertedColor
        ..strokeWidth = 2.3
        ..style = PaintingStyle.stroke,
    );

    for (int i = 0; i < walkIns.length; i++) {
      final w = point(walkIns, i);
      final c = point(converted, i);
      canvas.drawCircle(w, 3.2, Paint()..color = walkColor);
      canvas.drawCircle(c, 3.2, Paint()..color = convertedColor);
      canvas.drawCircle(w, 1.5, Paint()..color = Colors.white);
      canvas.drawCircle(c, 1.5, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant _MiniDualLineChartPainter oldDelegate) {
    return oldDelegate.walkIns != walkIns ||
        oldDelegate.converted != converted ||
        oldDelegate.walkColor != walkColor ||
        oldDelegate.convertedColor != convertedColor;
  }
}

class _SimpleDonutPainter extends CustomPainter {
  _SimpleDonutPainter({required this.sections, required this.colors});

  final List<double> sections;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    if (sections.isEmpty) return;
    final total = sections.fold<double>(0, (sum, val) => sum + val);
    if (total <= 0) return;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 4;
    final rect = Rect.fromCircle(center: center, radius: radius);
    final stroke = radius * 0.34;
    double start = -math.pi / 2;

    for (int i = 0; i < sections.length; i++) {
      final sweep = (sections[i] / total) * (2 * math.pi);
      final paint = Paint()
        ..color = colors[i % colors.length]
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(rect, start, sweep, false, paint);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _SimpleDonutPainter oldDelegate) {
    return oldDelegate.sections != sections || oldDelegate.colors != colors;
  }
}

class _DashboardScreenState extends State<DashboardScreen> {
  static const List<String> _quickFilters = [
    'Today',
    'Yesterday',
    'This Week',
    'Last Week',
    'Last 7 Days',
    'Last 15 Days',
    'Last 30 Days',
    'This Month',
  ];

  String _visitRange = 'Last 7 Days';
  String _walkInRange = 'Last 7 Days';
  String _leadRange = 'Last 7 Days';
  String _salesRange = 'Today';
  String _upcomingRange = 'Today';

  final List<Map<String, dynamic>> _siteVisitData = const [
    {'day': 'M', 'scheduled': 12, 'completed': 10, 'walkIns': 8},
    {'day': 'T', 'scheduled': 15, 'completed': 13, 'walkIns': 6},
    {'day': 'W', 'scheduled': 18, 'completed': 14, 'walkIns': 10},
    {'day': 'T', 'scheduled': 14, 'completed': 11, 'walkIns': 12},
    {'day': 'F', 'scheduled': 16, 'completed': 10, 'walkIns': 9},
    {'day': 'S', 'scheduled': 20, 'completed': 15, 'walkIns': 11},
    {'day': 'Su', 'scheduled': 17, 'completed': 12, 'walkIns': 10},
  ];

  final List<Map<String, dynamic>> _walkInData = const [
    {'time': '9', 'walkIns': 2, 'converted': 1},
    {'time': '11', 'walkIns': 8, 'converted': 6},
    {'time': '1', 'walkIns': 7, 'converted': 5},
    {'time': '3', 'walkIns': 11, 'converted': 9},
    {'time': '5', 'walkIns': 4, 'converted': 3},
  ];

  final List<Map<String, dynamic>> _leadSources = const [
    {'name': 'Walk-in', 'value': 145, 'color': Color(0xFF6366F1)},
    {'name': 'Website', 'value': 128, 'color': Color(0xFF10B981)},
    {'name': 'Facebook', 'value': 98, 'color': Color(0xFFF43F5E)},
    {'name': 'Instagram', 'value': 87, 'color': Color(0xFFF59E0B)},
    {'name': 'Google Ads', 'value': 76, 'color': Color(0xFF06B6D4)},
    {'name': 'Referral', 'value': 65, 'color': Color(0xFF8B5CF6)},
    {'name': '99acres', 'value': 54, 'color': Color(0xFFEA580C)},
    {'name': 'MagicBricks', 'value': 48, 'color': Color(0xFF0EA5E9)},
    {'name': 'Housing.com', 'value': 42, 'color': Color(0xFFDB2777)},
    {'name': 'WhatsApp', 'value': 38, 'color': Color(0xFF16A34A)},
    {'name': 'LinkedIn', 'value': 32, 'color': Color(0xFF6366F1)},
    {'name': 'YouTube', 'value': 28, 'color': Color(0xFF10B981)},
    {'name': 'Email Campaign', 'value': 24, 'color': Color(0xFFF43F5E)},
    {'name': 'SMS Campaign', 'value': 21, 'color': Color(0xFFF59E0B)},
    {'name': 'Broker Network', 'value': 18, 'color': Color(0xFF06B6D4)},
    {'name': 'Cold Calling', 'value': 15, 'color': Color(0xFF8B5CF6)},
    {'name': 'Events', 'value': 12, 'color': Color(0xFFEA580C)},
    {'name': 'Other', 'value': 10, 'color': Color(0xFF0EA5E9)},
  ];

  final List<Map<String, dynamic>> _salesTeam = const [
    {
      'name': 'Amit Sharma',
      'status': 'Available',
      'visits': 5,
      'avatar': 'AS',
      'withClient': null,
    },
    {
      'name': 'Priya Patel',
      'status': 'With Client',
      'visits': 7,
      'avatar': 'PP',
      'withClient': 'Rajesh Kumar',
    },
    {
      'name': 'Rahul Verma',
      'status': 'Available',
      'visits': 4,
      'avatar': 'RV',
      'withClient': null,
    },
    {
      'name': 'Neha Gupta',
      'status': 'Busy',
      'visits': 6,
      'avatar': 'NG',
      'withClient': null,
    },
    {
      'name': 'Vikram Singh',
      'status': 'Break',
      'visits': 3,
      'avatar': 'VS',
      'withClient': null,
    },
  ];

  final List<Map<String, String>> _upcomingVisits = const [
    {
      'name': 'Rajesh Kumar',
      'priority': 'High',
      'status': 'Confirmed',
      'date': 'Sat, Oct 25',
      'time': '10:30 AM',
      'phone': '+91 98765 43210',
      'property': '3 BHK Apartment',
      'assignedTo': 'Amit Sharma',
      'scheduledBy': 'Neha Patel',
    },
    {
      'name': 'Priya Patel',
      'priority': 'High',
      'status': 'Confirmed',
      'date': 'Sat, Oct 25',
      'time': '11:00 AM',
      'phone': '+91 98765 43211',
      'property': 'Office Space',
      'assignedTo': 'Neha Gupta',
      'scheduledBy': 'Rahul Singh',
    },
    {
      'name': 'Vikram Singh',
      'priority': 'Medium',
      'status': 'Pending',
      'date': 'Sat, Oct 25',
      'time': '2:00 PM',
      'phone': '+91 98765 43212',
      'property': 'Villa',
      'assignedTo': 'Rahul Verma',
      'scheduledBy': 'Priya Patel',
    },
  ];

  Future<void> _openDateFilterPopup({
    required String title,
    required String selected,
    required ValueChanged<String> onSelected,
  }) async {
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        String temp = selected;
        final isDark = AppTheme.isDark(context);
        return StatefulBuilder(
          builder: (context, setLocal) {
            return FractionallySizedBox(
              heightFactor: 0.84,
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.cardOf(context),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(26),
                  ),
                  border: Border.all(color: AppTheme.borderOf(context)),
                ),
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 42,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppTheme.borderOf(context),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: AppTheme.blueToIndigo,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            LucideIcons.calendarDays,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Select Date Range',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.textPrimaryOf(context),
                                ),
                              ),
                              Text(
                                title,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppTheme.textSecondaryOf(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFE4E6),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFFFECDD3),
                              ),
                            ),
                            child: const Icon(
                              LucideIcons.x,
                              size: 15,
                              color: AppTheme.rose500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'QUICK SELECT',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: GridView.builder(
                        itemCount: _quickFilters.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 2.5,
                            ),
                        itemBuilder: (context, index) {
                          final label = _quickFilters[index];
                          final selectedChip = temp == label;
                          return GestureDetector(
                            onTap: () => setLocal(() => temp = label),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              decoration: BoxDecoration(
                                gradient: selectedChip
                                    ? const LinearGradient(
                                        colors: AppTheme.blueToIndigo,
                                      )
                                    : null,
                                color: selectedChip
                                    ? null
                                    : (isDark
                                          ? const Color(0xFF1E293B)
                                          : const Color(0xFFF1F5F9)),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: selectedChip
                                      ? Colors.transparent
                                      : AppTheme.borderOf(context),
                                ),
                                boxShadow: selectedChip
                                    ? const [
                                        BoxShadow(
                                          color: Color(0x403B82F6),
                                          blurRadius: 8,
                                          offset: Offset(0, 4),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Center(
                                child: Text(
                                  label,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: selectedChip
                                        ? Colors.white
                                        : AppTheme.textPrimaryOf(context),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () =>
                                setLocal(() => temp = 'Last 7 Days'),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              side: BorderSide(
                                color: AppTheme.borderOf(context),
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'Reset',
                              style: TextStyle(
                                color: AppTheme.textPrimaryOf(context),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: AppTheme.emeraldToTeal,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ElevatedButton(
                              onPressed: () {
                                onSelected(temp);
                                Navigator.pop(context);
                              },
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 13,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Apply',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme.isDark(context);
    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 90),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 14),
              _buildHeroStats(context),
              const SizedBox(height: 14),
              _buildChartCard(
                context: context,
                title: 'Site Visit Metrics',
                subtitle: 'Scheduled vs completed vs walk-ins',
                icon: LucideIcons.barChart3,
                iconColor: AppTheme.blue500,
                filterLabel: _visitRange,
                onExpandTap: () => _showChartPopup(
                  title: 'Site Visit Metrics',
                  subtitle: 'Scheduled vs completed vs walk-ins',
                  icon: LucideIcons.barChart3,
                  iconColor: AppTheme.blue500,
                  child: _buildSiteVisitBars(context),
                ),
                onFilterTap: () => _openDateFilterPopup(
                  title: 'Site Visit Metrics',
                  selected: _visitRange,
                  onSelected: (value) => setState(() => _visitRange = value),
                ),
                child: _buildSiteVisitBars(context),
                legend: _buildLegendWrap([
                  ('Scheduled', const Color(0xFF8B5CF6)),
                  ('Completed', AppTheme.emerald500),
                  ('Walk-Ins', AppTheme.rose500),
                ]),
              ),
              const SizedBox(height: 12),
              _buildChartCard(
                context: context,
                title: 'Walk-in Analytics',
                subtitle: 'Hourly walk-in analytics & conversions',
                icon: LucideIcons.lineChart,
                iconColor: AppTheme.cyan500,
                filterLabel: _walkInRange,
                onExpandTap: () => _showChartPopup(
                  title: 'Walk-in Analytics',
                  subtitle: 'Hourly walk-in analytics & conversions',
                  icon: LucideIcons.lineChart,
                  iconColor: AppTheme.cyan500,
                  child: _buildWalkInLineArea(context),
                ),
                rightWidget: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDFF4EA),
                    border: Border.all(color: const Color(0xFF86EFAC)),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text(
                        '64',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                          color: Color(0xFF14532D),
                        ),
                      ),
                      SizedBox(width: 5),
                      Icon(
                        LucideIcons.arrowUpRight,
                        size: 12,
                        color: Color(0xFF16A34A),
                      ),
                      Text(
                        '15%',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 11,
                          color: Color(0xFF16A34A),
                        ),
                      ),
                    ],
                  ),
                ),
                onFilterTap: () => _openDateFilterPopup(
                  title: 'Walk-in Analytics',
                  selected: _walkInRange,
                  onSelected: (value) => setState(() => _walkInRange = value),
                ),
                child: _buildWalkInLineArea(context),
              ),
              const SizedBox(height: 12),
              _buildChartCard(
                context: context,
                title: 'Lead Source Analysis',
                subtitle: '${_leadSources.length} sources tracked',
                icon: LucideIcons.pieChart,
                iconColor: AppTheme.amber500,
                filterLabel: _leadRange,
                onExpandTap: () => _showChartPopup(
                  title: 'Lead Source Analysis',
                  subtitle: '${_leadSources.length} sources tracked',
                  icon: LucideIcons.pieChart,
                  iconColor: AppTheme.amber500,
                  child: _buildLeadSourcePanel(context),
                ),
                onFilterTap: () => _openDateFilterPopup(
                  title: 'Lead Source Analysis',
                  selected: _leadRange,
                  onSelected: (value) => setState(() => _leadRange = value),
                ),
                child: _buildLeadSourcePanel(context),
              ),
              const SizedBox(height: 12),
              _buildChartCard(
                context: context,
                title: 'Sales Team Status',
                subtitle: 'Real-time availability and performance',
                icon: LucideIcons.users,
                iconColor: AppTheme.blue500,
                filterLabel: _salesRange,
                onExpandTap: () => _showChartPopup(
                  title: 'Sales Team Status',
                  subtitle: 'Real-time availability and performance',
                  icon: LucideIcons.users,
                  iconColor: AppTheme.blue500,
                  child: _buildSalesTeamStatus(context),
                ),
                onFilterTap: () => _openDateFilterPopup(
                  title: 'Sales Team Status',
                  selected: _salesRange,
                  onSelected: (value) => setState(() => _salesRange = value),
                ),
                child: _buildSalesTeamStatus(context),
              ),
              const SizedBox(height: 12),
              _buildChartCard(
                context: context,
                title: 'Upcoming Site Visits',
                subtitle: '${_upcomingVisits.length} scheduled appointments',
                icon: LucideIcons.calendar,
                iconColor: AppTheme.blue500,
                filterLabel: _upcomingRange,
                onExpandTap: () => _showChartPopup(
                  title: 'Upcoming Site Visits',
                  subtitle: '${_upcomingVisits.length} scheduled appointments',
                  icon: LucideIcons.calendar,
                  iconColor: AppTheme.blue500,
                  child: _buildUpcomingVisits(context),
                ),
                onFilterTap: () => _openDateFilterPopup(
                  title: 'Upcoming Site Visits',
                  selected: _upcomingRange,
                  onSelected: (value) => setState(() => _upcomingRange = value),
                ),
                child: _buildUpcomingVisits(context),
              ),
              SizedBox(height: isDark ? 6 : 2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome back',
              style: TextStyle(
                fontSize: 10,
                color: AppTheme.textSecondaryOf(context),
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'Dashboard',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: AppTheme.textPrimaryOf(context),
              ),
            ),
          ],
        ),
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: AppTheme.blueToIndigo),
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                color: Color(0x403B82F6),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(
            LucideIcons.sparkles,
            color: Colors.white,
            size: 16,
          ),
        ),
      ],
    );
  }

  Widget _buildHeroStats(BuildContext context) {
    final stats = [
      (
        "Today's Scheduled",
        '17',
        LucideIcons.calendar,
        '+12%',
        true,
        const [Color(0xFFE0E7FF), Color(0xFFF5F3FF)],
      ),
      (
        'Visits Completed',
        '12',
        LucideIcons.trendingUp,
        '+8%',
        true,
        const [Color(0xFFD1FAE5), Color(0xFFECFDF5)],
      ),
      (
        'Walk-ins',
        '10',
        LucideIcons.users,
        '+15%',
        true,
        const [Color(0xFFDBEAFE), Color(0xFFEFF6FF)],
      ),
      (
        'Execs Available',
        '10/12',
        LucideIcons.users,
        '2 busy',
        false,
        const [Color(0xFFD1FAE5), Color(0xFFECFDF5)],
      ),
    ];

    return GridView.builder(
      itemCount: stats.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.46,
      ),
      itemBuilder: (context, index) {
        final stat = stats[index];
        final isExec = stat.$1 == 'Execs Available';
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: stat.$6,
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: AppTheme.borderOf(context).withAlpha(110),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      stat.$1,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(170),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      stat.$3,
                      size: 15,
                      color: const Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (isExec)
                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: '10',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF059669),
                        ),
                      ),
                      TextSpan(
                        text: '/12',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                )
              else
                Text(
                  stat.$2,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
              const Spacer(),
              Row(
                children: [
                  Icon(
                    stat.$5
                        ? LucideIcons.arrowUpRight
                        : LucideIcons.arrowDownRight,
                    size: 12,
                    color: stat.$5 ? AppTheme.emerald500 : AppTheme.blue500,
                  ),
                  const SizedBox(width: 2),
                  Text(
                    stat.$4,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: stat.$5 ? AppTheme.emerald500 : AppTheme.blue500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildChartCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required String filterLabel,
    required VoidCallback onFilterTap,
    required Widget child,
    Widget? rightWidget,
    Widget? legend,
    VoidCallback? onExpandTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.borderOf(context).withAlpha(120)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(AppTheme.isDark(context) ? 40 : 10),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: iconColor),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: AppTheme.textPrimaryOf(context),
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 10,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ),
                  ],
                ),
              ),
              if (rightWidget != null) rightWidget,
              if (rightWidget != null) const SizedBox(width: 8),
              _buildHeaderActionIcon(
                context,
                icon: LucideIcons.calendarDays,
                color: AppTheme.blue500,
                onTap: onFilterTap,
                tooltip: filterLabel,
              ),
              if (onExpandTap != null) ...[
                const SizedBox(width: 6),
                _buildHeaderActionIcon(
                  context,
                  icon: LucideIcons.maximize2,
                  color: AppTheme.textSecondaryOf(context),
                  onTap: onExpandTap,
                  tooltip: 'Expand',
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          child,
          if (legend != null) ...[const SizedBox(height: 8), legend],
        ],
      ),
    );
  }

  Widget _buildHeaderActionIcon(
    BuildContext context, {
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    required String tooltip,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: AppTheme.isDark(context)
                ? const Color(0xFF1E293B)
                : const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: AppTheme.borderOf(context)),
          ),
          child: Icon(icon, size: 14, color: color),
        ),
      ),
    );
  }

  Future<void> _showChartPopup({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required Widget child,
  }) async {
    await showDialog<void>(
      context: context,
      barrierColor: Colors.black.withAlpha(120),
      builder: (dialogContext) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 24,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.cardOf(dialogContext),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, size: 16, color: iconColor),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textPrimaryOf(dialogContext),
                            ),
                          ),
                          Text(
                            subtitle,
                            style: TextStyle(
                              fontSize: 10,
                              color: AppTheme.textSecondaryOf(dialogContext),
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildHeaderActionIcon(
                      dialogContext,
                      icon: LucideIcons.x,
                      color: AppTheme.rose500,
                      onTap: () => Navigator.of(dialogContext).pop(),
                      tooltip: 'Close',
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                child,
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSiteVisitBars(BuildContext context) {
    const maxY = 22.0;
    return SizedBox(
      height: 120,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: _siteVisitData.map((d) {
          double h(double v) => (v / maxY) * 82 + 10;
          return Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _bar(
                    8,
                    h((d['scheduled'] as num).toDouble()),
                    const Color(0xFF8B5CF6),
                  ),
                  const SizedBox(width: 2),
                  _bar(
                    8,
                    h((d['completed'] as num).toDouble()),
                    AppTheme.emerald500,
                  ),
                  const SizedBox(width: 2),
                  _bar(
                    8,
                    h((d['walkIns'] as num).toDouble()),
                    AppTheme.rose500,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                d['day'] as String,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textSecondaryOf(context),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _bar(double width, double height, Color color) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
      ),
    );
  }

  Widget _buildWalkInLineArea(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 86,
          child: CustomPaint(
            painter: _MiniDualLineChartPainter(
              walkIns: _walkInData
                  .map((e) => (e['walkIns'] as int).toDouble())
                  .toList(),
              converted: _walkInData
                  .map((e) => (e['converted'] as int).toDouble())
                  .toList(),
              walkColor: AppTheme.cyan500,
              convertedColor: AppTheme.violet500,
            ),
            child: const SizedBox.expand(),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: _walkInData
              .map(
                (point) => Expanded(
                  child: Text(
                    point['time'] as String,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.textSecondaryOf(context),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 10),
        _buildLegendWrap([
          ('Walk-ins', AppTheme.cyan500),
          ('Converted', AppTheme.violet500),
        ]),
      ],
    );
  }

  Widget _buildLeadSourcePanel(BuildContext context) {
    final total = _leadSources.fold<int>(
      0,
      (sum, item) => sum + (item['value'] as int),
    );
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppTheme.isDark(context)
                ? const Color(0xFF101826)
                : const Color(0xFFFAFAFB),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFEBDCCF)),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 84,
                height: 84,
                child: CustomPaint(
                  painter: _SimpleDonutPainter(
                    sections: _leadSources
                        .take(6)
                        .map((e) => (e['value'] as int).toDouble())
                        .toList(),
                    colors: _leadSources
                        .take(6)
                        .map((e) => e['color'] as Color)
                        .toList(),
                  ),
                  child: const Center(
                    child: Text(
                      '6+',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$total',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimaryOf(context),
                        height: 0.95,
                      ),
                    ),
                    Text(
                      'Total Leads',
                      style: TextStyle(
                        fontSize: 22,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: const Color(0xFF86EFAC)),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            LucideIcons.trendingUp,
                            size: 11,
                            color: Color(0xFF16A34A),
                          ),
                          SizedBox(width: 5),
                          Text(
                            '+18% vs last week',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF16A34A),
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
        const SizedBox(height: 10),
        SizedBox(
          height: 190,
          child: GridView.builder(
            itemCount: _leadSources.length,
            physics: const BouncingScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 2.3,
            ),
            itemBuilder: (context, index) {
              final source = _leadSources[index];
              final sourceColor = source['color'] as Color;
              final sourceValue = source['value'] as int;
              final percent = (sourceValue * 100 / total);

              return Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.isDark(context)
                      ? const Color(0xFF111827)
                      : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.borderOf(context)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [sourceColor, sourceColor.withAlpha(180)],
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          '$sourceValue',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            source['name'] as String,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textPrimaryOf(context),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(3),
                                  child: LinearProgressIndicator(
                                    minHeight: 4,
                                    value: percent / 100,
                                    backgroundColor: AppTheme.borderOf(context),
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      sourceColor,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${percent.toStringAsFixed(1)}%',
                                style: TextStyle(
                                  fontSize: 9,
                                  color: AppTheme.textSecondaryOf(context),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSalesTeamStatus(BuildContext context) {
    int countFor(String status) =>
        _salesTeam.where((m) => m['status'] == status).length;
    return Column(
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            _statusChip(
              'Available',
              countFor('Available'),
              AppTheme.emerald500,
            ),
            _statusChip(
              'With Client',
              countFor('With Client'),
              AppTheme.blue500,
            ),
            _statusChip('Busy', countFor('Busy'), AppTheme.amber500),
            _statusChip('Break', countFor('Break'), AppTheme.violet500),
          ],
        ),
        const SizedBox(height: 10),
        ..._salesTeam.map((member) {
          final status = member['status'] as String;
          final withClient = member['withClient'];
          final statusColor = _statusColor(status);
          return Container(
            padding: const EdgeInsets.symmetric(vertical: 9),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AppTheme.borderOf(context).withAlpha(80),
                ),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: _avatarGradient(member['avatar'] as String),
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      member['avatar'] as String,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              member['name'] as String,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textPrimaryOf(context),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: statusColor.withAlpha(28),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: statusColor.withAlpha(80),
                              ),
                            ),
                            child: Text(
                              status,
                              style: TextStyle(
                                fontSize: 8,
                                color: statusColor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (withClient != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          'With: $withClient',
                          style: TextStyle(
                            fontSize: 9,
                            color: AppTheme.textSecondaryOf(context),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: const Color(0xFFBFDBFE)),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        LucideIcons.eye,
                        size: 12,
                        color: AppTheme.blue500,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${member['visits']}',
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.blue600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildUpcomingVisits(BuildContext context) {
    return Column(
      children: _upcomingVisits.map((visit) {
        final highPriority = visit['priority'] == 'High';
        final confirmed = visit['status'] == 'Confirmed';
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(11),
          decoration: BoxDecoration(
            color: AppTheme.cardOf(context),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.borderOf(context)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      visit['name']!,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimaryOf(context),
                      ),
                    ),
                  ),
                  _tinyTag(
                    visit['priority']!,
                    highPriority
                        ? const Color(0xFFF43F5E)
                        : const Color(0xFF94A3B8),
                    Colors.white,
                  ),
                  const SizedBox(width: 5),
                  _tinyTag(
                    visit['status']!,
                    confirmed
                        ? const Color(0xFF0EA5E9)
                        : const Color(0xFF94A3B8),
                    Colors.white,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(
                    LucideIcons.calendar,
                    size: 12,
                    color: AppTheme.blue500,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    visit['date']!,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.blue600,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Icon(
                    LucideIcons.clock3,
                    size: 12,
                    color: AppTheme.blue500,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    visit['time']!,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.blue600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(
                    LucideIcons.phone,
                    size: 12,
                    color: AppTheme.textSecondaryOf(context),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    visit['phone']!,
                    style: TextStyle(
                      fontSize: 10,
                      color: AppTheme.textSecondaryOf(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: _visitInfo(context, 'Property', visit['property']!),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _visitInfo(
                      context,
                      'Assigned To',
                      visit['assignedTo']!,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    LucideIcons.clock3,
                    size: 12,
                    color: AppTheme.textSecondaryOf(context),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Scheduled by ',
                    style: TextStyle(
                      fontSize: 9,
                      color: AppTheme.textSecondaryOf(context),
                    ),
                  ),
                  Text(
                    visit['scheduledBy']!,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimaryOf(context),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: AppTheme.emeraldToTeal,
                      ),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(LucideIcons.phone, size: 12, color: Colors.white),
                        SizedBox(width: 4),
                        Text(
                          'Call Now',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _statusChip(String label, int count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            '$count',
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Color _statusColor(String status) {
    return switch (status) {
      'Available' => AppTheme.emerald500,
      'With Client' => AppTheme.blue500,
      'Busy' => AppTheme.amber500,
      'Break' => AppTheme.violet500,
      _ => const Color(0xFF64748B),
    };
  }

  List<Color> _avatarGradient(String initials) {
    final groups = [
      const [Color(0xFF3B82F6), Color(0xFF2563EB)],
      const [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
      const [Color(0xFF10B981), Color(0xFF0D9488)],
      const [Color(0xFFF59E0B), Color(0xFFD97706)],
      const [Color(0xFFF43F5E), Color(0xFFE11D48)],
    ];
    return groups[initials.codeUnitAt(0) % groups.length];
  }

  Widget _tinyTag(String label, Color bg, Color text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 8, fontWeight: FontWeight.w700, color: text),
      ),
    );
  }

  Widget _visitInfo(BuildContext context, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 8,
            color: AppTheme.textSecondaryOf(context),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 1),
        Text(
          value,
          style: TextStyle(
            fontSize: 10,
            color: AppTheme.textPrimaryOf(context),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildLegendWrap(List<(String, Color)> items) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: items
          .map(
            (item) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(
                color: item.$2.withAlpha(18),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: item.$2.withAlpha(80)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: item.$2,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    item.$1,
                    style: TextStyle(
                      fontSize: 10,
                      color: item.$2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
