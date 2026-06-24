import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../constants/sourcing_data.dart';
import '../../../models/sourcing/sourcing_entities.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/sourcing/meetings/cancel_meeting_dialog.dart';
import '../../../widgets/sourcing/meetings/complete_meeting_dialog.dart';
import '../../../widgets/sourcing/meetings/meeting_list_card.dart';
import '../../../widgets/sourcing/meetings/meetings_filter_bottom_sheet.dart';
import '../../../widgets/sourcing/meetings/meetings_selection_bar.dart';
import '../../../widgets/sourcing/meetings/reschedule_meeting_dialog.dart';
import '../../../widgets/sourcing/sourcing_widgets.dart';
import '../../../widgets/button/header_button.dart';
import 'meeting_details_screen.dart';

class SourcingMeetingsScreen extends StatefulWidget {
  final String initialStatus;

  const SourcingMeetingsScreen({super.key, this.initialStatus = 'All'});

  @override
  State<SourcingMeetingsScreen> createState() => _SourcingMeetingsScreenState();
}

class _SourcingMeetingsScreenState extends State<SourcingMeetingsScreen> {
  MeetingsFilterState _filters = MeetingsFilterState.initial;
  late String _quickFilterStatus;
  final ScrollController _scrollController = ScrollController(
    initialScrollOffset: 21 * 56.0,
  );

  @override
  void initState() {
    super.initState();
    _quickFilterStatus = widget.initialStatus;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(SourcingMeetingsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialStatus != widget.initialStatus) {
      _quickFilterStatus = widget.initialStatus;
    }
  }

  String? _expandedMeetingId;
  DateTime _selectedDate = DateTime(2025, 1, 22);
  final Set<String> _selectedMeetingIds = {};
  bool get _isSelectionMode => _selectedMeetingIds.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
              children: [
                SourcingHeader(
                  title: 'Meetings',
                  subtitle: 'Manage broker field meetings',
                  icon: LucideIcons.calendarDays,
                  iconColor: AppTheme.blue500,
                  iconGradient: AppTheme.blueToIndigo,
                  trailing: _buildHeaderActions(context),
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.only(bottom: 110),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildCalendarStrip(),
                        ),
                        const SizedBox(height: 14),
                        _buildQuickFilterChips(),
                        const SizedBox(height: 14),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Column(
                            children: List.generate(_filteredMeetings.length, (
                              index,
                            ) {
                              final meeting = _filteredMeetings[index];
                              final isLast =
                                  index == _filteredMeetings.length - 1;
                              return _timelineRow(
                                meeting: meeting,
                                isLast: isLast,
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (_isSelectionMode)
              MeetingsSelectionBar(
                selectedCount: _selectedMeetingIds.length,
                onClear: () {
                  setState(() {
                    _selectedMeetingIds.clear();
                  });
                },
                onComplete: () {
                  if (_selectedMeetingIds.isEmpty) return;
                  final meetingId = _selectedMeetingIds.first;
                  final meeting = SourcingData.meetings.firstWhere(
                    (m) => m.id == meetingId,
                  );
                  setState(() {
                    _selectedMeetingIds.clear();
                  });
                  CompleteMeetingDialog.show(
                    context,
                    meeting: _meetingMap(meeting),
                    onComplete: (_) {},
                  );
                },
                onReschedule: () {
                  if (_selectedMeetingIds.isEmpty) return;
                  final meetingId = _selectedMeetingIds.first;
                  final meeting = SourcingData.meetings.firstWhere(
                    (m) => m.id == meetingId,
                  );
                  setState(() {
                    _selectedMeetingIds.clear();
                  });
                  RescheduleMeetingDialog.show(
                    context,
                    meeting: _meetingMap(meeting),
                    onReschedule: (_) {},
                  );
                },
                onCancel: () {
                  if (_selectedMeetingIds.isEmpty) return;
                  final meetingId = _selectedMeetingIds.first;
                  final meeting = SourcingData.meetings.firstWhere(
                    (m) => m.id == meetingId,
                  );
                  setState(() {
                    _selectedMeetingIds.clear();
                  });
                  CancelMeetingDialog.show(
                    context,
                    meeting: _meetingMap(meeting),
                    onCancel: (_) {},
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _timelineRow({
    required SourcingMeetingModel meeting,
    required bool isLast,
  }) {
    final cardSurface = AppTheme.cardOf(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 18,
          child: Column(
            children: [
              Container(
                width: 10,
                height: 10,
                margin: const EdgeInsets.only(top: 18),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _statusDotColor(meeting.status),
                  border: Border.all(color: cardSurface, width: 2),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withAlpha(25), blurRadius: 4),
                  ],
                ),
              ),
              if (!isLast)
                Container(
                  width: 2,
                  height: 118,
                  color: AppTheme.borderOf(context),
                ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: MeetingListCard(
            meeting: meeting,
            isExpanded: _expandedMeetingId == meeting.id,
            isSelected: _selectedMeetingIds.contains(meeting.id),
            isSelectionMode: _isSelectionMode,
            onLongPress: () {
              setState(() {
                if (_selectedMeetingIds.contains(meeting.id)) {
                  _selectedMeetingIds.remove(meeting.id);
                } else {
                  _selectedMeetingIds.add(meeting.id);
                }
              });
            },
            onTap: () {
              setState(() {
                if (_selectedMeetingIds.contains(meeting.id)) {
                  _selectedMeetingIds.remove(meeting.id);
                } else {
                  _selectedMeetingIds.add(meeting.id);
                }
              });
            },
            onToggleExpand: () => setState(() {
              _expandedMeetingId = _expandedMeetingId == meeting.id
                  ? null
                  : meeting.id;
            }),
            onOpenDetails: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => MeetingDetailsScreen(meeting: meeting),
              ),
            ),
            onReschedule: () => RescheduleMeetingDialog.show(
              context,
              meeting: _meetingMap(meeting),
              onReschedule: (_) {},
            ),
            onComplete: () => CompleteMeetingDialog.show(
              context,
              meeting: _meetingMap(meeting),
              onComplete: (_) {},
            ),
            onCancel: () => CancelMeetingDialog.show(
              context,
              meeting: _meetingMap(meeting),
              onCancel: (_) {},
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickFilterChips() {
    final statuses = ['All', 'Scheduled', 'Completed', 'Cancelled'];
    final isDark = AppTheme.isDark(context);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: statuses.map((status) {
          final isSelected = _quickFilterStatus == status;
          final bgColor = isSelected
              ? (isDark ? Colors.white : const Color(0xFF0F172A))
              : Colors.transparent;
          final textColor = isSelected
              ? (isDark ? const Color(0xFF0F172A) : Colors.white)
              : (isDark ? const Color(0xFF94A3B8) : const Color(0xFF475569));
          final borderColor = isSelected
              ? Colors.transparent
              : (isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0));

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () {
                setState(() {
                  _quickFilterStatus = status;
                });
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: borderColor),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCalendarStrip() {
    final start = DateTime(2025, 1, 1);
    final today = DateTime.now();
    final difference = today.difference(start).inDays + 1;
    final days = List.generate(
      difference > 0 ? difference : 90,
      (index) => start.add(Duration(days: index)),
    );
    final isDark = AppTheme.isDark(context);

    return SingleChildScrollView(
      controller: _scrollController,
      scrollDirection: Axis.horizontal,
      child: Row(
        children: days.map((date) {
          final isSelected =
              date.day == _selectedDate.day &&
              date.month == _selectedDate.month;
          final hasMeetings = _hasMeetingsOnDate(date);

          final containerBg = isSelected
              ? (isDark ? Colors.white : const Color(0xFF0F172A))
              : (isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9));

          final dayNameColor = isSelected
              ? (isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8))
              : (isDark ? const Color(0xFF94A3B8) : const Color(0xFF94A3B8));

          final dayNumberColor = isSelected
              ? (isDark ? const Color(0xFF0F172A) : Colors.white)
              : (isDark ? Colors.white : const Color(0xFF0F172A));

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () => setState(() => _selectedDate = date),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: 48,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: containerBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _weekday(date.weekday),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: dayNameColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${date.day}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: dayNumberColor,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: hasMeetings
                            ? (isSelected
                                  ? (isDark
                                        ? const Color(0xFF3B82F6)
                                        : const Color(0xFF60A5FA))
                                  : const Color(0xFF10B981))
                            : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildHeaderActions(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        HeaderFilterButton(
          icon: LucideIcons.filter,
          onTap: _openFilterPopup,
          activeCount: _filters.activeCount,
          iconColor: Colors.blue,
          iconSize: 18,
          width: 40,
          height: 40,
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  bool _hasMeetingsOnDate(DateTime date) {
    final targetYear = (date.year == 2024 && date.month == 12)
        ? 2025
        : date.year;
    final targetMonth = (date.year == 2024 && date.month == 12)
        ? 1
        : date.month;

    final hasHardcoded = SourcingData.meetings.any((m) {
      final parsed = _parseDate(m.date);
      if (parsed == null) return false;
      return parsed.year == targetYear &&
          parsed.month == targetMonth &&
          parsed.day == date.day;
    });

    if (hasHardcoded) return true;

    // Simulate meetings for other dates (every 3rd day) to show dots continuously up to the present date
    return date.day % 1 == 0;
  }

  DateTime? _parseDate(String value) {
    final reg = RegExp(r'([A-Za-z]{3})\s+(\d{1,2}),\s*(\d{4})');
    final match = reg.firstMatch(value);
    if (match == null) return null;
    final month = _monthNumber(match.group(1)!);
    final day = int.tryParse(match.group(2) ?? '');
    final year = int.tryParse(match.group(3) ?? '');
    if (month == null || day == null || year == null) return null;
    return DateTime(year, month, day);
  }

  int? _monthNumber(String shortMonth) {
    const months = {
      'Jan': 1,
      'Feb': 2,
      'Mar': 3,
      'Apr': 4,
      'May': 5,
      'Jun': 6,
      'Jul': 7,
      'Aug': 8,
      'Sep': 9,
      'Oct': 10,
      'Nov': 11,
      'Dec': 12,
    };
    return months[shortMonth];
  }

  String _weekday(int weekday) {
    const list = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    return list[weekday % 7];
  }

  Color _statusDotColor(MeetingStatus status) {
    switch (status) {
      case MeetingStatus.completed:
        return const Color(0xFF10B981);
      case MeetingStatus.scheduled:
        return const Color(0xFF3B82F6);
      case MeetingStatus.inProgress:
        return const Color(0xFFF59E0B);
      case MeetingStatus.cancelled:
        return const Color(0xFFEF4444);
    }
  }

  String _meetingStatusLabel(MeetingStatus? status) {
    if (status == null) return 'Unknown';
    switch (status) {
      case MeetingStatus.completed:
        return 'Completed';
      case MeetingStatus.inProgress:
        return 'In-Progress';
      case MeetingStatus.cancelled:
        return 'Cancelled';
      case MeetingStatus.scheduled:
        return 'Scheduled';
    }
  }

  Future<void> _openFilterPopup() async {
    MeetingsFilterBottomSheet.show(
      context,
      initial: _filters,
      onApply: (filters) {
        setState(() {
          _filters = filters;
        });
      },
    );
  }

  Map<String, dynamic> _meetingMap(SourcingMeetingModel m) {
    return {
      'id': m.id,
      'meetingId': m.meetingId,
      'cpName': m.cpName,
      'date': m.date,
      'time': m.time,
      'status': _meetingStatusLabel(
        m.status,
      ).toLowerCase().replaceAll(' ', '-'),
      'location': m.location,
      'fullAddress': m.fullAddress,
      'mobile': m.mobile,
      'email': m.email,
      'duration': m.duration,
      'description': m.description,
      'notes': m.notes,
      'reasons': m.reasons,
    };
  }

  List<SourcingMeetingModel> get _filteredMeetings {
    return SourcingData.meetings.where((meeting) {
      final search = _filters.search.toLowerCase();
      final matchesSearch =
          search.isEmpty ||
          meeting.cpName.toLowerCase().contains(search) ||
          meeting.meetingId.toLowerCase().contains(search) ||
          meeting.location.toLowerCase().contains(search) ||
          meeting.mobile.toLowerCase().contains(search);

      final statusFilter = _filters.status;
      final matchesStatus =
          statusFilter == 'All Status' ||
          statusFilter.toLowerCase().replaceAll('-', '') ==
              _meetingStatusLabel(
                meeting.status,
              ).toLowerCase().replaceAll('-', '');

      final matchesQuickFilter =
          _quickFilterStatus == 'All' ||
          _meetingStatusLabel(meeting.status).toLowerCase() ==
              _quickFilterStatus.toLowerCase();

      final cpFilter = _filters.cpName;
      final matchesCP = cpFilter == 'All CPs' || meeting.cpName == cpFilter;

      final scheduledFilter = _filters.scheduledBy;
      final matchesScheduled =
          scheduledFilter == 'All Users' ||
          meeting.scheduledBy == scheduledFilter;

      final locationFilter = _filters.location;
      final matchesLocation =
          locationFilter == 'All Locations' ||
          meeting.location.toLowerCase().contains(locationFilter.toLowerCase());

      final reasonFilter = _filters.reason;
      final matchesReason =
          reasonFilter == 'All Reasons' ||
          meeting.reasons.any(
            (r) => r.toLowerCase() == reasonFilter.toLowerCase(),
          );

      return matchesSearch &&
          matchesStatus &&
          matchesQuickFilter &&
          matchesCP &&
          matchesScheduled &&
          matchesLocation &&
          matchesReason;
    }).toList();
  }
}
