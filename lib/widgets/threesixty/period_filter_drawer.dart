import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../theme/app_theme.dart';

class PeriodOption {
  final String label;
  final String value;
  final IconData icon;

  PeriodOption(this.label, this.value, this.icon);
}

List<PeriodOption> periodOptions = [
  PeriodOption("Today", "today", LucideIcons.clock),
  PeriodOption("Yesterday", "yesterday", LucideIcons.clock),
  PeriodOption("Last 7 Days", "7days", LucideIcons.trendingUp),
  PeriodOption("Last Week", "lastweek", LucideIcons.calendar),
  PeriodOption("This Week", "thisweek", LucideIcons.calendar),
  PeriodOption("Last 15 Days", "15days", LucideIcons.trendingUp),
  PeriodOption("Last 30 Days", "30days", LucideIcons.calendar),
  PeriodOption("Last 60 Days", "60days", LucideIcons.calendar),
  PeriodOption("Last 90 Days", "90days", LucideIcons.calendar),
  PeriodOption("This Month", "thismonth", LucideIcons.calendar),
  PeriodOption("Last Month", "lastmonth", LucideIcons.calendar),
  PeriodOption("This Quarter", "thisquarter", LucideIcons.calendarRange),
  PeriodOption("Last Quarter", "lastquarter", LucideIcons.calendarRange),
  PeriodOption("This Year", "thisyear", LucideIcons.calendarRange),
  PeriodOption("Last Year", "lastyear", LucideIcons.calendarRange),
  PeriodOption("Custom Range", "custom", LucideIcons.calendar),
  PeriodOption("All Time", "alltime", LucideIcons.calendarRange),
];

Future<void> showPeriodFilterDrawer({
  required BuildContext context,
  required String activeFilter,
  DateTimeRange? dateRange,
  required Function(String, DateTimeRange?) onSave,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return _PeriodFilterDrawerSheet(
        initialFilter: activeFilter,
        initialRange: dateRange,
        onSave: onSave,
      );
    },
  );
}

class _PeriodFilterDrawerSheet extends StatefulWidget {
  final String initialFilter;
  final DateTimeRange? initialRange;
  final Function(String, DateTimeRange?) onSave;

  const _PeriodFilterDrawerSheet({
    required this.initialFilter,
    required this.initialRange,
    required this.onSave,
  });

  @override
  State<_PeriodFilterDrawerSheet> createState() =>
      _PeriodFilterDrawerSheetState();
}

class _PeriodFilterDrawerSheetState extends State<_PeriodFilterDrawerSheet> {
  late String _tempFilter;
  DateTimeRange? _tempRange;
  bool _showCalendar = false;

  @override
  void initState() {
    super.initState();
    _tempFilter = widget.initialFilter;
    _tempRange = widget.initialRange;
  }

  void _handleSelect(String value) {
    if (value == 'custom') {
      setState(() {
        _tempFilter = value;
        _showCalendar = true;
      });
    } else {
      widget.onSave(value, null);
      Navigator.pop(context);
    }
  }

  void _handleSaveCustom() {
    if (_tempRange != null) {
      widget.onSave('custom', _tempRange);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 20,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drawer handle
          Center(
            child: Container(
              margin: EdgeInsets.only(top: 12, bottom: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.borderOf(context),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          // Header
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(
              children: [
                if (_showCalendar)
                  GestureDetector(
                    onTap: () => setState(() => _showCalendar = false),
                    child: Container(
                      padding: EdgeInsets.all(8),
                      margin: EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: AppTheme.backgroundOf(context),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        LucideIcons.arrowLeft,
                        size: 16,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ),
                  )
                else
                  Container(
                    width: 40,
                    height: 40,
                    margin: EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: AppTheme.cyanToBlue,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.blue500.withAlpha(50),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      LucideIcons.calendar,
                      size: 20,
                      color: Colors.white,
                    ),
                  ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _showCalendar ? "Pick Date Range" : "Select Period",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimaryOf(context),
                        ),
                      ),
                      SizedBox(height: 2),
                      Row(
                        children: [
                          Icon(
                            LucideIcons.sparkles,
                            size: 12,
                            color: AppTheme.textSecondaryOf(
                              context,
                            ).withAlpha(153),
                          ),
                          SizedBox(width: 4),
                          Text(
                            "Choose a timeframe for your analytics",
                            style: TextStyle(
                              fontSize: 11,
                              color: AppTheme.textSecondaryOf(
                                context,
                              ).withAlpha(200),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.rose500.withAlpha(25),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      LucideIcons.x,
                      size: 16,
                      color: AppTheme.rose500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8),

          // Body
          Expanded(
            child: _showCalendar ? _buildCalendarView() : _buildOptionsGrid(),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionsGrid() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: periodOptions.map((option) {
                final isActive = _tempFilter == option.value;
                final isCustom = option.value == 'custom';
                final halfWidth =
                    (MediaQuery.of(context).size.width - 40 - 8) / 2;

                return GestureDetector(
                  onTap: () => _handleSelect(option.value),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 200),
                    width: halfWidth,
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppTheme.blue500.withAlpha(25)
                          : (isCustom && !isActive
                                ? AppTheme.blue500.withAlpha(12)
                                : AppTheme.backgroundOf(context)),
                      border: Border.all(
                        color: isActive
                            ? AppTheme.blue500.withAlpha(100)
                            : (isCustom && !isActive
                                  ? AppTheme.blue500.withAlpha(50)
                                  : Colors.transparent),
                        width: isActive ? 2 : 2,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: AppTheme.blue500.withAlpha(
                              isActive ? 38 : 25,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            option.icon,
                            size: 14,
                            color: isActive
                                ? AppTheme.blue500
                                : AppTheme.blue500.withAlpha(200),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            option.label,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: isActive
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                              color: isActive
                                  ? AppTheme.blue500
                                  : AppTheme.textPrimaryOf(context),
                            ),
                          ),
                        ),
                        if (isActive)
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: AppTheme.blue500,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              LucideIcons.check,
                              size: 12,
                              color: Colors.white,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        // Sticky Footer
        Container(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 12,
            bottom: MediaQuery.of(context).padding.bottom + 16,
          ),
          decoration: BoxDecoration(
            color: AppTheme.cardOf(context),
            border: Border(
              top: BorderSide(color: AppTheme.borderOf(context).withAlpha(128)),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () {
                    widget.onSave('thismonth', null);
                    Navigator.pop(context);
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: AppTheme.backgroundOf(context),
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Clear',
                    style: TextStyle(
                      color: AppTheme.textSecondaryOf(context),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: TextButton(
                  onPressed: () {
                    if (_tempFilter != 'custom') {
                      widget.onSave(_tempFilter, null);
                    }
                    Navigator.pop(context);
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: AppTheme.blue500,
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Save',
                    style: TextStyle(
                      color: Colors.white,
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
    );
  }

  Widget _buildCalendarView() {
    return Column(
      children: [
        if (_tempRange != null)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.blue500.withAlpha(12),
                border: Border.all(color: AppTheme.blue500.withAlpha(38)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    LucideIcons.calendarRange,
                    size: 14,
                    color: AppTheme.blue500,
                  ),
                  SizedBox(width: 8),
                  Text(
                    "${_tempRange!.start.day}/${_tempRange!.start.month}/${_tempRange!.start.year} → ${_tempRange!.end.day}/${_tempRange!.end.month}/${_tempRange!.end.year}",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.blue500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // In a real app we would embed a Calendar widget like calendar_date_picker2 or table_calendar here.
                // For layout purposes, we'll embed the native Flutter date range picker button
                SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () async {
                    final range = await showDateRangePicker(
                      context: context,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                      initialDateRange: _tempRange,
                    );
                    if (range != null) {
                      setState(() {
                        _tempRange = range;
                      });
                    }
                  },
                  icon: Icon(LucideIcons.calendar),
                  label: Text("Select Dates using Picker"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.blue500,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Sticky Footer
        Container(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 12,
            bottom: MediaQuery.of(context).padding.bottom + 16,
          ),
          decoration: BoxDecoration(
            color: AppTheme.cardOf(context),
            border: Border(
              top: BorderSide(color: AppTheme.borderOf(context).withAlpha(128)),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      _tempRange = null;
                    });
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: AppTheme.backgroundOf(context),
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Clear',
                    style: TextStyle(
                      color: AppTheme.textSecondaryOf(context),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: TextButton(
                  onPressed: _tempRange == null ? null : _handleSaveCustom,
                  style: TextButton.styleFrom(
                    backgroundColor: _tempRange == null
                        ? AppTheme.borderOf(context)
                        : AppTheme.blue500,
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Save',
                    style: TextStyle(
                      color: Colors.white,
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
    );
  }
}
