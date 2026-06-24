import 'package:flutter/material.dart';
import 'package:acro_builder/models/sourcing/sourcing_entities.dart';
import 'package:acro_builder/theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

class SourcingLeadTasksCalendar extends StatefulWidget {
  final List<SourcingLeadTask> tasks;

  const SourcingLeadTasksCalendar({super.key, required this.tasks});

  @override
  State<SourcingLeadTasksCalendar> createState() =>
      _SourcingLeadTasksCalendarState();
}

class _SourcingLeadTasksCalendarState extends State<SourcingLeadTasksCalendar> {
  String _viewMode = 'day'; // 'day', 'week', 'month'
  DateTime _refDate = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  // Parse date "Mar 21, 2026" + time "4:18 PM" -> DateTime
  DateTime? _parseTaskDate(String dateStr, String timeStr) {
    if (dateStr.isEmpty) return null;
    try {
      final cleanDate = dateStr.replaceAll(',', '').trim();
      final parts = cleanDate.split(RegExp(r'\s+'));
      if (parts.length < 3) return null;
      final monthStr = parts[0].toLowerCase().substring(0, 3);
      final day = int.parse(parts[1]);
      final year = int.parse(parts[2]);

      const months = {
        'jan': 1,
        'feb': 2,
        'mar': 3,
        'apr': 4,
        'may': 5,
        'jun': 6,
        'jul': 7,
        'aug': 8,
        'sep': 9,
        'oct': 10,
        'nov': 11,
        'dec': 12,
      };
      final month = months[monthStr] ?? 1;

      int hour = 12;
      int minute = 0;
      if (timeStr.isNotEmpty) {
        final cleanTime = timeStr.trim().toLowerCase();
        final isPm = cleanTime.contains('pm');
        final isAm = cleanTime.contains('am');
        final timeParts = cleanTime
            .replaceAll(RegExp(r'[ap]m'), '')
            .trim()
            .split(':');
        if (timeParts.isNotEmpty) {
          hour = int.parse(timeParts[0]);
          if (timeParts.length > 1) {
            minute = int.parse(timeParts[1]);
          }
          if (isPm && hour < 12) hour += 12;
          if (isAm && hour == 12) hour = 0;
        }
      }
      return DateTime(year, month, day, hour, minute);
    } catch (e) {
      return null;
    }
  }

  // Get parsed items helper
  List<Map<String, dynamic>> _getEnrichedTasks() {
    return widget.tasks.map((t) {
      return {
        'task': t,
        'dateTime': _parseTaskDate(t.dueDate, t.dueTime) ?? DateTime.now(),
      };
    }).toList();
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  DateTime _startOfWeek(DateTime d) {
    return d.subtract(Duration(days: d.weekday % 7));
  }

  List<Map<String, dynamic>> _tasksOnDate(DateTime d) {
    final enriched = _getEnrichedTasks();
    final list = enriched
        .where((item) => _isSameDay(item['dateTime'] as DateTime, d))
        .toList();
    list.sort(
      (a, b) =>
          (a['dateTime'] as DateTime).compareTo(b['dateTime'] as DateTime),
    );
    return list;
  }

  void _navigate(int dir) {
    setState(() {
      if (_viewMode == 'day') {
        _refDate = _refDate.add(Duration(days: dir));
        _selectedDay = _refDate;
      } else if (_viewMode == 'week') {
        _refDate = _refDate.add(Duration(days: dir * 7));
      } else {
        _refDate = DateTime(_refDate.year, _refDate.month + dir, 1);
      }
    });
  }

  void _goToday() {
    setState(() {
      final now = DateTime.now();
      _refDate = now;
      _selectedDay = now;
    });
  }

  String _formatHeader() {
    const monthNames = [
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
    const dayNames = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];

    if (_viewMode == 'day') {
      return '${dayNames[_refDate.weekday % 7]}, ${_refDate.day} ${monthNames[_refDate.month - 1]} ${_refDate.year}';
    } else if (_viewMode == 'week') {
      final s = _startOfWeek(_refDate);
      final e = s.add(const Duration(days: 6));
      return '${s.day} ${monthNames[s.month - 1]} - ${e.day} ${monthNames[e.month - 1]}';
    } else {
      const monthLongNames = [
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December',
      ];
      return '${monthLongNames[_refDate.month - 1]} ${_refDate.year}';
    }
  }

  Map<String, dynamic> _getCategoryConfig(String cat) {
    switch (cat.toLowerCase()) {
      case 'overdue':
        return {
          'color': Colors.red,
          'bg': Colors.red.withAlpha(15),
          'bar': Colors.red,
        };
      case 'completed':
        return {
          'color': Colors.green,
          'bg': Colors.green.withAlpha(15),
          'bar': Colors.green,
        };
      default:
        return {
          'color': Colors.amber.shade700,
          'bg': Colors.amber.shade700.withAlpha(15),
          'bar': Colors.amber.shade700,
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. Toggle Selector (Day / Week / Month)
        _buildViewSelector(isDark),
        const SizedBox(height: 12),

        // 2. Date Navigator
        _buildDateNavigator(isDark),
        const SizedBox(height: 12),

        // 3. Body View
        if (_viewMode == 'day') _buildDayView(isDark),
        if (_viewMode == 'week') _buildWeekView(isDark),
        if (_viewMode == 'month') _buildMonthView(isDark),
      ],
    );
  }

  Widget _buildViewSelector(bool isDark) {
    final activeColor = Colors.blue;
    final inactiveColor = isDark ? Colors.white70 : Colors.grey.shade600;
    final containerBg = isDark
        ? const Color(0xFF0F172A)
        : Colors.grey.withAlpha(15);

    Widget toggleButton(String mode, String label) {
      final isActive = _viewMode == mode;
      return Expanded(
        child: GestureDetector(
          onTap: () => setState(() => _viewMode = mode),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: isActive
                  ? (isDark ? const Color(0xFF1E293B) : Colors.white)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              boxShadow: isActive
                  ? [
                      BoxShadow(
                        color: Colors.black.withAlpha(15),
                        blurRadius: 3,
                        offset: const Offset(0, 1),
                      ),
                    ]
                  : null,
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: isActive ? activeColor : inactiveColor,
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: containerBg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          toggleButton('day', 'Day'),
          toggleButton('week', 'Week'),
          toggleButton('month', 'Month'),
        ],
      ),
    );
  }

  Widget _buildDateNavigator(bool isDark) {
    final borderColor = AppTheme.borderOf(context).withAlpha(100);

    return Row(
      children: [
        // Today button
        ElevatedButton(
          onPressed: _goToday,
          style: ElevatedButton.styleFrom(
            backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
            foregroundColor: isDark ? Colors.white : Colors.black87,
            side: BorderSide(color: borderColor),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            minimumSize: Size.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          child: const Text(
            'Today',
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(width: 8),
        // Prev button
        GestureDetector(
          onTap: () => _navigate(-1),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E293B) : Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: borderColor),
            ),
            child: Icon(
              LucideIcons.chevronLeft,
              size: 14,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
        ),
        const SizedBox(width: 8),
        // Indicator range
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [Colors.blue.withAlpha(25), Colors.blue.withAlpha(10)]
                    : [const Color(0xFFEFF6FF), const Color(0xFFEEF2F6)],
              ),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: isDark
                    ? Colors.blue.withAlpha(40)
                    : const Color(0xFFDBEAFE),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(LucideIcons.calendar, size: 12, color: Colors.blue),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    _formatHeader(),
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        // Next button
        GestureDetector(
          onTap: () => _navigate(1),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E293B) : Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: borderColor),
            ),
            child: Icon(
              LucideIcons.chevronRight,
              size: 14,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(String message) {
    final textSecondary = AppTheme.textSecondaryOf(context);
    final borderColor = AppTheme.borderOf(context).withAlpha(100);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(10),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor.withAlpha(40)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            LucideIcons.calendar,
            size: 24,
            color: textSecondary.withAlpha(80),
          ),
          const SizedBox(height: 6),
          Text(message, style: TextStyle(fontSize: 10, color: textSecondary)),
        ],
      ),
    );
  }

  Widget _buildTaskCard(SourcingLeadTask task, bool isDark) {
    final cardColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary = AppTheme.textPrimaryOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);
    final borderColor = AppTheme.borderOf(context).withAlpha(100);

    final cfg = _getCategoryConfig(task.category);
    final Color themeColor = cfg['color'];

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(isDark ? 30 : 10),
            blurRadius: 3,
            offset: const Offset(0, 1.5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 3, color: cfg['bar']),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 1.5,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? Colors.white10
                                  : Colors.grey.withAlpha(15),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              task.type,
                              style: TextStyle(
                                color: textSecondary,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 1.5,
                            ),
                            decoration: BoxDecoration(
                              color: themeColor.withAlpha(20),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              task.status,
                              style: TextStyle(
                                color: themeColor,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        task.title,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (task.desc.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          task.desc,
                          style: TextStyle(fontSize: 9, color: textSecondary),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      const SizedBox(height: 6),
                      Divider(height: 1, color: borderColor.withAlpha(40)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(LucideIcons.clock, size: 10, color: themeColor),
                          const SizedBox(width: 4),
                          Text(
                            task.dueTime,
                            style: TextStyle(fontSize: 9, color: textSecondary),
                          ),
                          if (task.assignee.isNotEmpty) ...[
                            const SizedBox(width: 10),
                            Icon(
                              LucideIcons.userCircle,
                              size: 10,
                              color: Colors.purple.shade300,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              task.assignee,
                              style: TextStyle(
                                fontSize: 9,
                                color: textSecondary,
                              ),
                            ),
                          ],
                          if (task.reminderDate.isNotEmpty) ...[
                            const Spacer(),
                            const Icon(
                              LucideIcons.bell,
                              size: 10,
                              color: Colors.orange,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              task.reminderTime,
                              style: const TextStyle(
                                fontSize: 9,
                                color: Colors.orange,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDayView(bool isDark) {
    final dayItems = _tasksOnDate(_refDate);
    if (dayItems.isEmpty) {
      return _buildEmptyState('No tasks scheduled today');
    }

    final Map<int, List<SourcingLeadTask>> grouped = {};
    for (final item in dayItems) {
      final dt = item['dateTime'] as DateTime;
      grouped
          .putIfAbsent(dt.hour, () => [])
          .add(item['task'] as SourcingLeadTask);
    }

    final sortedHours = grouped.keys.toList()..sort();
    final nowHour = DateTime.now().hour;
    final isViewingToday = _isSameDay(_refDate, DateTime.now());

    return Column(
      children: sortedHours.map((hour) {
        final tasks = grouped[hour]!;
        final isCurrentHour = isViewingToday && hour == nowHour;
        final isPastHour = isViewingToday && hour < nowHour;

        final displayHour = hour % 12 == 0 ? 12 : hour % 12;
        final meridiem = hour < 12 ? 'AM' : 'PM';

        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Time pill
              Column(
                children: [
                  Container(
                    width: 56,
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: isCurrentHour
                          ? Colors.blue
                          : isPastHour
                          ? Colors.grey.withAlpha(20)
                          : (isDark ? const Color(0xFF1E293B) : Colors.white),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isCurrentHour
                            ? Colors.blueAccent
                            : isDark
                            ? Colors.white12
                            : Colors.grey.withAlpha(40),
                      ),
                      boxShadow: isCurrentHour
                          ? [
                              BoxShadow(
                                color: Colors.blue.withAlpha(40),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$displayHour',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: isCurrentHour
                                ? Colors.white
                                : isDark
                                ? Colors.white
                                : Colors.black87,
                            height: 1.0,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          meridiem,
                          style: TextStyle(
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                            color: isCurrentHour
                                ? Colors.white.withAlpha(200)
                                : isDark
                                ? Colors.white70
                                : Colors.grey.shade600,
                            height: 1.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isCurrentHour) ...[
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.withAlpha(15),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.blue.withAlpha(40)),
                      ),
                      child: const Text(
                        'NOW',
                        style: TextStyle(
                          fontSize: 7,
                          fontWeight: FontWeight.w800,
                          color: Colors.blue,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(width: 10),
              // Tasks list
              Expanded(
                child: Column(
                  children: tasks
                      .map((t) => _buildTaskCard(t, isDark))
                      .toList(),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildWeekView(bool isDark) {
    final start = _startOfWeek(_refDate);
    final textSecondary = AppTheme.textSecondaryOf(context);
    final textPrimary = AppTheme.textPrimaryOf(context);
    final borderColor = AppTheme.borderOf(context).withAlpha(100);

    final List<DateTime> days = List.generate(
      7,
      (i) => start.add(Duration(days: i)),
    );

    final dayNames = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];

    return Column(
      children: days.map((d) {
        final dayTasks = _tasksOnDate(d);
        final isToday = _isSameDay(d, DateTime.now());

        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: isToday
                ? (isDark ? Colors.blue.withAlpha(20) : const Color(0xFFEFF6FF))
                : (isDark ? const Color(0xFF1E293B) : Colors.white),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isToday
                  ? Colors.blue.withAlpha(100)
                  : borderColor.withAlpha(50),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Day Header Row
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isToday
                      ? (isDark
                            ? Colors.blue.withAlpha(30)
                            : const Color(0xFFDBEAFE).withAlpha(120))
                      : (isDark
                            ? Colors.white.withAlpha(5)
                            : Colors.grey.withAlpha(10)),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          dayNames[d.weekday % 7],
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: isToday ? Colors.blue : textSecondary,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${d.day}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            fontFamily: GoogleFonts.roboto().fontFamily,
                            color: isToday ? Colors.blue : textPrimary,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: dayTasks.isNotEmpty
                            ? Colors.blue.withAlpha(20)
                            : (isDark
                                  ? Colors.white12
                                  : Colors.grey.withAlpha(20)),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '${dayTasks.length} task${dayTasks.length == 1 ? '' : 's'}',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: dayTasks.isNotEmpty
                              ? Colors.blue
                              : textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Day Task Chips List
              if (dayTasks.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(6),
                  child: Column(
                    children: [
                      ...dayTasks.take(4).map((item) {
                        final t = item['task'] as SourcingLeadTask;
                        final cfg = _getCategoryConfig(t.category);

                        return Container(
                          margin: const EdgeInsets.only(bottom: 4),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF0F172A) : cfg['bg'],
                            border: Border.all(
                              color: isDark
                                  ? Colors.white10
                                  : (cfg['color'] as Color).withAlpha(50),
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 4,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: cfg['color'],
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                t.dueTime,
                                style: TextStyle(
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                  color: textSecondary,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  t.title,
                                  style: TextStyle(
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                    color: cfg['color'],
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                      if (dayTasks.length > 4)
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedDay = d;
                              _refDate = d;
                              _viewMode = 'day';
                            });
                          },
                          child: Container(
                            width: double.infinity,
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: const Text(
                              'Show more tasks',
                              style: TextStyle(
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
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
      }).toList(),
    );
  }

  Widget _buildMonthView(bool isDark) {
    final textSecondary = AppTheme.textSecondaryOf(context);
    final borderColor = AppTheme.borderOf(context).withAlpha(100);

    final firstDayOfMonth = DateTime(_refDate.year, _refDate.month, 1);
    final startPad = firstDayOfMonth.weekday % 7;
    final daysInMonth = DateTime(_refDate.year, _refDate.month + 1, 0).day;

    final List<DateTime?> cells = [];
    for (int i = 0; i < startPad; i++) {
      cells.add(null);
    }
    for (int d = 1; d <= daysInMonth; d++) {
      cells.add(DateTime(_refDate.year, _refDate.month, d));
    }
    while (cells.length % 7 != 0) {
      cells.add(null);
    }

    final dayNamesShort = ["S", "M", "T", "W", "T", "F", "S"];
    final dayItems = _tasksOnDate(_selectedDay);

    const monthNames = [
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
    const weekDayNames = [
      "Sunday",
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Column headers (Days Short)
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisExtent: 24,
          ),
          itemCount: 7,
          itemBuilder: (context, index) {
            return Center(
              child: Text(
                dayNamesShort[index],
                style: TextStyle(
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                  color: textSecondary,
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 4),
        // Days Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 3,
            crossAxisSpacing: 3,
            mainAxisExtent: 42,
          ),
          itemCount: cells.length,
          itemBuilder: (context, index) {
            final d = cells[index];
            if (d == null) return const SizedBox();

            final isSel = _isSameDay(d, _selectedDay);
            final isToday = _isSameDay(d, DateTime.now());
            final dt = _tasksOnDate(d);

            return GestureDetector(
              onTap: () => setState(() => _selectedDay = d),
              child: Container(
                decoration: BoxDecoration(
                  color: isSel
                      ? Colors.blue
                      : isToday
                      ? Colors.blue.withAlpha(15)
                      : (isDark ? const Color(0xFF1E293B) : Colors.white),
                  border: Border.all(
                    color: isSel
                        ? Colors.blue
                        : isToday
                        ? Colors.blue.withAlpha(50)
                        : dt.isNotEmpty
                        ? borderColor.withAlpha(60)
                        : borderColor.withAlpha(20),
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
                padding: const EdgeInsets.all(2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      '${d.day}',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: isSel
                            ? Colors.white
                            : isToday
                            ? Colors.blue.shade700
                            : dt.isNotEmpty
                            ? AppTheme.textPrimaryOf(context)
                            : textSecondary,
                        height: 1.0,
                      ),
                    ),
                    const Spacer(),
                    // Dots
                    if (dt.isNotEmpty)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          ...dt.take(2).map((item) {
                            final t = item['task'] as SourcingLeadTask;
                            final cfg = _getCategoryConfig(t.category);
                            return Container(
                              width: 3.5,
                              height: 3.5,
                              margin: const EdgeInsets.symmetric(
                                horizontal: 0.5,
                              ),
                              decoration: BoxDecoration(
                                color: isSel ? Colors.white : cfg['color'],
                                shape: BoxShape.circle,
                              ),
                            );
                          }),
                          if (dt.length > 2)
                            Padding(
                              padding: const EdgeInsets.only(left: 1),
                              child: Text(
                                '+${dt.length - 2}',
                                style: TextStyle(
                                  fontSize: 6,
                                  fontWeight: FontWeight.bold,
                                  color: isSel ? Colors.white : textSecondary,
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
        ),
        const SizedBox(height: 12),
        // Day Details Title
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${weekDayNames[_selectedDay.weekday % 7]}, ${_selectedDay.day} ${monthNames[_selectedDay.month - 1]}',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: textSecondary,
              ),
            ),
            Text(
              '${dayItems.length} task${dayItems.length == 1 ? '' : 's'}',
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
                color: textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        // Tasks for selected day
        if (dayItems.isEmpty)
          _buildEmptyState('No tasks on this day')
        else
          Column(
            children: dayItems
                .map(
                  (item) =>
                      _buildTaskCard(item['task'] as SourcingLeadTask, isDark),
                )
                .toList(),
          ),
      ],
    );
  }
}
