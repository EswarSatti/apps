import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../theme/app_theme.dart';
import '../../widgets/logs_reports/logs_stats_grid.dart';
import '../../widgets/logs_reports/swipe_visit_card.dart';
import '../../widgets/logs_reports/logs_filter_sheet.dart';

class LogsReportsScreen extends StatefulWidget {
  const LogsReportsScreen({super.key});

  @override
  State<LogsReportsScreen> createState() => _LogsReportsScreenState();
}

class _LogsReportsScreenState extends State<LogsReportsScreen> {
  final List<Map<String, dynamic>> _visitLogs = [
    {
      "leadId": "LD2024001",
      "name": "Rajesh Kumar",
      "phone": "+91 98765 43210",
      "email": "rajesh.kumar@email.com",
      "visitDate": "19 Dec 2025",
      "checkIn": "10:30 AM",
      "checkOut": "11:45 AM",
      "purpose": "Site Visit",
      "executive": "Amit Sharma",
      "leadOwner": "Suresh Mehta",
      "status": "checked-out",
      "outcome": "hot-lead",
      "project": "Green Valley",
    },
    {
      "leadId": "LD2024002",
      "name": "Priya Patel",
      "phone": "+91 98765 43211",
      "email": "priya.patel@email.com",
      "visitDate": "19 Dec 2025",
      "checkIn": "11:00 AM",
      "checkOut": "-",
      "purpose": "Documentation",
      "executive": "Neha Gupta",
      "leadOwner": "Rahul Verma",
      "status": "checked-in",
      "outcome": "in-progress",
      "project": "Sky Heights",
    },
    {
      "leadId": "LD2024003",
      "name": "Vikram Singh",
      "phone": "+91 98765 43212",
      "email": "vikram.singh@email.com",
      "visitDate": "18 Dec 2025",
      "checkIn": "02:00 PM",
      "checkOut": "-",
      "purpose": "Site Visit",
      "executive": "Amit Sharma",
      "leadOwner": "Suresh Mehta",
      "status": "no-show",
      "outcome": "no-show",
      "project": "Palm Gardens",
    },
  ];

  Map<String, dynamic> _filters = {
    "searchQuery": "",
    "status": "all",
    "date": "all",
    "outcome": "all",
  };

  void _openFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: LogsFilterSheet(
            currentFilters: _filters,
            onApply: (newFilters) {
              setState(() {
                _filters = newFilters;
              });
            },
          ),
        );
      },
    );
  }

  void _removeFilter(String key) {
    setState(() {
      if (key == "searchQuery") {
        _filters["searchQuery"] = "";
      } else {
        _filters[key] = "all";
      }
    });
  }

  List<Map<String, dynamic>> _getFilteredLogs() {
    return _visitLogs.where((log) {
      final query = (_filters["searchQuery"] ?? "").toString().toLowerCase();
      final status = _filters["status"];

      bool matchesSearch =
          log["name"].toString().toLowerCase().contains(query) ||
          log["leadId"].toString().toLowerCase().contains(query) ||
          log["phone"].toString().contains(query);

      bool matchesStatus = status == "all" || log["status"] == status;
      // In a real app we'd filter outcome/date here too.

      return matchesSearch && matchesStatus;
    }).toList();
  }

  int _getActiveFilterCount() {
    int count = 0;
    if (_filters["status"] != "all") count++;
    if (_filters["date"] != "all") count++;
    if (_filters["outcome"] != "all") count++;
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final filteredLogs = _getFilteredLogs();
    final activeFiltersCount = _getActiveFilterCount();
    final isDark = AppTheme.isDark(context);

    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [const Color(0xFF020617), const Color(0xFF0B1220)]
                : [const Color(0xFFF8FAFC), Colors.white],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'TRACK & MANAGE',
                          style: TextStyle(
                            fontSize: 10,
                            color: AppTheme.textSecondaryOf(context),
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                          ),
                        ),
                        Text(
                          'Site Visit Logs',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimaryOf(context),
                          ),
                        ),
                      ],
                    ),
                    Stack(
                      children: [
                        GestureDetector(
                          onTap: _openFilterSheet,
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: AppTheme.blue600,
                              shape: BoxShape.circle,
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x402563EB),
                                  blurRadius: 10,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Icon(
                              LucideIcons.filter,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                        if (activeFiltersCount > 0)
                          Positioned(
                            top: -2,
                            right: -2,
                            child: Container(
                              width: 16,
                              height: 16,
                              decoration: const BoxDecoration(
                                color: Color(0xFFEF4444), // red-500
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  activeFiltersCount.toString(),
                                  style: TextStyle(
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                    color: isDark
                                        ? const Color(0xFF020617)
                                        : Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Stats Display
                const LogsStatsGrid(),
                const SizedBox(height: 18),

                // Active Filters Display
                if (activeFiltersCount > 0)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        if (_filters["status"] != "all")
                          _buildFilterBadge(
                            _toTitleCase(
                              _filters["status"].toString().replaceAll(
                                "-",
                                " ",
                              ),
                            ),
                            const Color(0xFFDBEAFE), // blue-100
                            const Color(0xFF1D4ED8), // blue-700
                            const Color(0xFFBFDBFE), // blue-200
                            () => _removeFilter("status"),
                          ),
                        if (_filters["date"] != "all")
                          _buildFilterBadge(
                            _filters["date"] == "today"
                                ? "Today"
                                : _filters["date"] == "week"
                                ? "This Week"
                                : "This Month",
                            const Color(0xFFF3E8FF), // purple-100
                            const Color(0xFF7E22CE), // purple-700
                            const Color(0xFFE9D5FF), // purple-200
                            () => _removeFilter("date"),
                          ),
                        if (_filters["outcome"] != "all")
                          _buildFilterBadge(
                            _toTitleCase(
                              _filters["outcome"].toString().replaceAll(
                                "-",
                                " ",
                              ),
                            ),
                            const Color(0xFFFFEDD5), // orange-100
                            const Color(0xFFC2410C), // orange-700
                            const Color(0xFFFED7AA), // orange-200
                            () => _removeFilter("outcome"),
                          ),
                      ],
                    ),
                  ),

                // Visit Log Cards with Swipe Actions
                ...filteredLogs.asMap().entries.map((entry) {
                  return SwipeVisitCard(
                    log: entry.value,
                    index: entry.key,
                    onCall: () {},
                    onEdit: () {},
                  );
                }),

                const SizedBox(
                  height: 80,
                ), // To make space for bottom navigation
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterBadge(
    String label,
    Color bg,
    Color text,
    Color border,
    VoidCallback onRemove,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: text,
            ),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: onRemove,
            child: Icon(LucideIcons.x, size: 12, color: text),
          ),
        ],
      ),
    );
  }

  String _toTitleCase(String text) {
    return text
        .split(' ')
        .where((part) => part.isNotEmpty)
        .map((part) => '${part[0].toUpperCase()}${part.substring(1)}')
        .join(' ');
  }
}
