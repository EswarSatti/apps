import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../constants/sourcing_data.dart';
import '../../models/sourcing/sourcing_entities.dart';
import '../../theme/app_theme.dart';
import '../../widgets/sourcing/cancel_meeting_dialog.dart';
import '../../widgets/sourcing/complete_meeting_dialog.dart';
import '../../widgets/sourcing/meeting_list_card.dart';
import '../../widgets/sourcing/meetings_filter_bottom_sheet.dart';
import '../../widgets/sourcing/reschedule_meeting_dialog.dart';
import '../../widgets/sourcing/sourcing_widgets.dart';
import 'meeting_details_screen.dart';

class SourcingMeetingsScreen extends StatefulWidget {
  const SourcingMeetingsScreen({super.key});

  @override
  State<SourcingMeetingsScreen> createState() => _SourcingMeetingsScreenState();
}

class _SourcingMeetingsScreenState extends State<SourcingMeetingsScreen> {
  Map<String, dynamic> _filters = {
    'search': '',
    'status': 'All Status',
    'priority': 'All',
  };

  String? _expandedMeetingId;
  DateTime _selectedDate = DateTime(2025, 0, 22);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      body: SafeArea(
        bottom: false,
        child: Column(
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
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Column(
                        children: List.generate(_filteredMeetings.length, (
                          index,
                        ) {
                          final meeting = _filteredMeetings[index];
                          final isLast = index == _filteredMeetings.length - 1;
                          return _timelineRow(meeting: meeting, isLast: isLast);
                        }),
                      ),
                    ),
                  ],
                ),
              ),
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

  Widget _buildCalendarStrip() {
    final start = DateTime(2025, 0, 20);
    final days = List.generate(7, (index) => start.add(Duration(days: index)));

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: days.map((date) {
        final isSelected =
            date.day == _selectedDate.day && date.month == _selectedDate.month;
        final hasMeetings = _hasMeetingsOnDate(date);

        return InkWell(
          onTap: () => setState(() => _selectedDate = date),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: 45,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color.fromARGB(255, 16, 55, 147)
                  : AppTheme.cardOf(context),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected
                    ? const Color.fromARGB(255, 72, 115, 214)
                    : AppTheme.borderOf(context),
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: const Color(0xFF0F172A).withAlpha(70),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: Column(
              children: [
                Text(
                  _weekday(date.weekday),
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: isSelected
                        ? const Color(0xFF94A3B8)
                        : AppTheme.textSecondaryOf(context),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${date.day}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: isSelected
                        ? Colors.white
                        : AppTheme.textPrimaryOf(context),
                  ),
                ),
                if (hasMeetings)
                  Container(
                    margin: const EdgeInsets.only(top: 3),
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF60A5FA)
                          : const Color(0xFF10B981),
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildHeaderActions(BuildContext context) {
    final hasActiveFilters = _filters.values.any(
      (v) => v != '' && v != 'All Status' && v != 'All',
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SourcingCircleIconButton(
          icon: LucideIcons.slidersHorizontal,
          onTap: _openFilterPopup,
          size: 38,
          iconSize: 18,
          highlighted: hasActiveFilters,
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  bool _hasMeetingsOnDate(DateTime date) {
    return SourcingData.meetings.any((m) {
      final parsed = _parseDate(m.date);
      if (parsed == null) return false;
      return parsed.year == date.year &&
          parsed.month == date.month &&
          parsed.day == date.day;
    });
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

  String _meetingStatusLabel(MeetingStatus status) {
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
      initialFilters: _filters,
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
      final search = (_filters['search'] ?? '').toString().toLowerCase();
      final matchesSearch =
          search.isEmpty ||
          meeting.cpName.toLowerCase().contains(search) ||
          meeting.meetingId.toLowerCase().contains(search) ||
          meeting.location.toLowerCase().contains(search) ||
          meeting.mobile.toLowerCase().contains(search);

      final statusFilter = (_filters['status'] ?? 'All Status').toString();
      final matchesStatus =
          statusFilter == 'All Status' ||
          statusFilter == _meetingStatusLabel(meeting.status);

      return matchesSearch && matchesStatus;
    }).toList();
  }
}
