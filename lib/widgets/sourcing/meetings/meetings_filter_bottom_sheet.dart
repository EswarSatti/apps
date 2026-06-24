import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../theme/app_theme.dart';
import '../../input/filter_commons.dart';
import '../../input/filter_text_field.dart';
import '../../dropdown/filter_dropdown.dart';

class MeetingsFilterState {
  final String search;
  final String project;
  final String status;
  final String cpName;
  final String scheduledBy;
  final String time;
  final String reason;
  final String location;
  final String createdRange;

  const MeetingsFilterState({
    required this.search,
    required this.project,
    required this.status,
    required this.cpName,
    required this.scheduledBy,
    required this.time,
    required this.reason,
    required this.location,
    required this.createdRange,
  });

  static const initial = MeetingsFilterState(
    search: '',
    project: 'All Projects',
    status: 'All Status',
    cpName: 'All CPs',
    scheduledBy: 'All Users',
    time: 'Any Time',
    reason: 'All Reasons',
    location: 'All Locations',
    createdRange: 'All Time',
  );

  int get activeCount {
    final checks = [
      search.trim().isNotEmpty,
      project != 'All Projects',
      status != 'All Status',
      cpName != 'All CPs',
      scheduledBy != 'All Users',
      time != 'Any Time',
      reason != 'All Reasons',
      location != 'All Locations',
      createdRange != 'All Time',
    ];
    return checks.where((v) => v).length;
  }

  MeetingsFilterState copyWith({
    String? search,
    String? project,
    String? status,
    String? cpName,
    String? scheduledBy,
    String? time,
    String? reason,
    String? location,
    String? createdRange,
  }) {
    return MeetingsFilterState(
      search: search ?? this.search,
      project: project ?? this.project,
      status: status ?? this.status,
      cpName: cpName ?? this.cpName,
      scheduledBy: scheduledBy ?? this.scheduledBy,
      time: time ?? this.time,
      reason: reason ?? this.reason,
      location: location ?? this.location,
      createdRange: createdRange ?? this.createdRange,
    );
  }
}

class MeetingsFilterBottomSheet extends StatefulWidget {
  final MeetingsFilterState initial;
  final ValueChanged<MeetingsFilterState> onApply;

  const MeetingsFilterBottomSheet({
    super.key,
    required this.initial,
    required this.onApply,
  });

  static void show(
    BuildContext context, {
    required MeetingsFilterState initial,
    required ValueChanged<MeetingsFilterState> onApply,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          MeetingsFilterBottomSheet(initial: initial, onApply: onApply),
    );
  }

  @override
  State<MeetingsFilterBottomSheet> createState() =>
      _MeetingsFilterBottomSheetState();
}

class _MeetingsFilterBottomSheetState extends State<MeetingsFilterBottomSheet> {
  late final TextEditingController _searchController;
  late String _project;
  late String _status;
  late String _cpName;
  late String _scheduledBy;
  late String _time;
  late String _reason;
  late String _location;
  late String _createdRange;

  static const _projectOptions = [
    "All Projects",
    "Skyline Residency",
    "Royal Gardens",
    "Green Valley",
    "Lakeview Heights",
    "Sunshine Apartments",
  ];
  static const _statusOptions = [
    "All Status",
    "Scheduled",
    "Completed",
    "In-Progress",
    "Rescheduled",
    "Cancelled",
  ];
  static const _cpNameOptions = [
    "All CPs",
    "Rajesh Kumar",
    "Priya Singh",
    "Anil Mehta",
    "Sunita Reddy",
    "Manoj Iyer",
  ];
  static const _scheduledByOptions = [
    "All Users",
    "Amit Sharma",
    "Sanjay Desai",
    "Rahul Joshi",
    "Neha Kulkarni",
    "Pooja Verma",
  ];
  static const _timeOptions = [
    "Any Time",
    "Morning (8–12)",
    "Afternoon (12–4)",
    "Evening (4–8)",
    "Night (8–12)",
  ];
  static const _reasonOptions = [
    "All Reasons",
    "Performance Review",
    "New Property Discussion",
    "Training Session",
    "Territory Planning",
    "Commission Discussion",
    "Issue Resolution",
  ];
  static const _locationOptions = [
    "All Locations",
    "Phoenix Market City",
    "Koregaon Park",
    "Viman Nagar",
    "Hinjewadi",
    "Baner",
  ];
  static const _createdRangeOptions = [
    "All Time",
    "Today",
    "This Week",
    "This Month",
    "Custom",
  ];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initial.search);
    _project = widget.initial.project;
    _status = widget.initial.status;
    _cpName = widget.initial.cpName;
    _scheduledBy = widget.initial.scheduledBy;
    _time = widget.initial.time;
    _reason = widget.initial.reason;
    _location = widget.initial.location;
    _createdRange = widget.initial.createdRange;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int get _activeCount {
    final checks = [
      _searchController.text.trim().isNotEmpty,
      _project != 'All Projects',
      _status != 'All Status',
      _cpName != 'All CPs',
      _scheduledBy != 'All Users',
      _time != 'Any Time',
      _reason != 'All Reasons',
      _location != 'All Locations',
      _createdRange != 'All Time',
    ];
    return checks.where((v) => v).length;
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final isDark = AppTheme.isDark(context);
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: AppTheme.backgroundOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.borderOf(context).withAlpha(100),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppTheme.borderOf(context).withAlpha(85),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    LucideIcons.slidersHorizontal,
                    size: 17,
                    color: AppTheme.textPrimaryOf(context),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Meeting Filters',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimaryOf(context),
                        ),
                      ),
                      if (_activeCount > 0)
                        Text(
                          '$_activeCount active filter${_activeCount > 1 ? "s" : ""}',
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.primary,
                          ),
                        ),
                    ],
                  ),
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppTheme.borderOf(context).withAlpha(82),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      LucideIcons.x,
                      size: 18,
                      color: AppTheme.textSecondaryOf(context),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                children: [
                  // Search
                  FilterTextField(
                    icon: LucideIcons.search,
                    label: 'Search',
                    accent: FilterAccent.slate,
                    hintText: 'Search name, ID, mobile...',
                    controller: _searchController,
                  ),
                  const SizedBox(height: 16),

                  // Project & Status
                  Row(
                    children: [
                      Expanded(
                        child: FilterDropdown(
                          icon: LucideIcons.building2,
                          label: 'Project',
                          accent: FilterAccent.blue,
                          value: _project,
                          options: _projectOptions,
                          onChange: (v) => setState(() => _project = v),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilterDropdown(
                          icon: LucideIcons.flag,
                          label: 'Status',
                          accent: FilterAccent.emerald,
                          value: _status,
                          options: _statusOptions,
                          onChange: (v) => setState(() => _status = v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // CP Name & Scheduled By
                  Row(
                    children: [
                      Expanded(
                        child: FilterDropdown(
                          icon: LucideIcons.users,
                          label: 'CP Name',
                          accent: FilterAccent.violet,
                          value: _cpName,
                          options: _cpNameOptions,
                          onChange: (v) => setState(() => _cpName = v),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilterDropdown(
                          icon: LucideIcons.user,
                          label: 'Scheduled By',
                          accent: FilterAccent.teal,
                          value: _scheduledBy,
                          options: _scheduledByOptions,
                          onChange: (v) => setState(() => _scheduledBy = v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Time & Reason
                  Row(
                    children: [
                      Expanded(
                        child: FilterDropdown(
                          icon: LucideIcons.clock,
                          label: 'Time',
                          accent: FilterAccent.amber,
                          value: _time,
                          options: _timeOptions,
                          onChange: (v) => setState(() => _time = v),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilterDropdown(
                          icon: LucideIcons.messageSquare,
                          label: 'Reason',
                          accent: FilterAccent.indigo,
                          value: _reason,
                          options: _reasonOptions,
                          onChange: (v) => setState(() => _reason = v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Location & Created Range
                  Row(
                    children: [
                      Expanded(
                        child: FilterDropdown(
                          icon: LucideIcons.mapPin,
                          label: 'Location',
                          accent: FilterAccent.red,
                          value: _location,
                          options: _locationOptions,
                          onChange: (v) => setState(() => _location = v),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilterDropdown(
                          icon: LucideIcons.calendar,
                          label: 'Created Range',
                          accent: FilterAccent.indigo,
                          value: _createdRange,
                          options: _createdRangeOptions,
                          onChange: (v) => setState(() => _createdRange = v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),

          // Footer
          Container(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 12,
              bottom: bottomPadding > 0 ? bottomPadding + 8 : 16,
            ),
            decoration: BoxDecoration(
              color: isDark
                  ? AppTheme.darkSurface.withAlpha(230)
                  : AppTheme.cardOf(context).withAlpha(248),
              border: Border(
                top: BorderSide(
                  color: AppTheme.borderOf(
                    context,
                  ).withAlpha(isDark ? 200 : 230),
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        _searchController.clear();
                        _project = 'All Projects';
                        _status = 'All Status';
                        _cpName = 'All CPs';
                        _scheduledBy = 'All Users';
                        _time = 'Any Time';
                        _reason = 'All Reasons';
                        _location = 'All Locations';
                        _createdRange = 'All Time';
                      });
                    },
                    icon: const Icon(LucideIcons.rotateCcw, size: 14),
                    label: const Text('Clear All'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                      side: BorderSide(
                        color: AppTheme.borderOf(context).withAlpha(160),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      foregroundColor: AppTheme.textSecondaryOf(context),
                      backgroundColor: AppTheme.cardOf(context),
                      textStyle: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onApply(
                        MeetingsFilterState(
                          search: _searchController.text,
                          project: _project,
                          status: _status,
                          cpName: _cpName,
                          scheduledBy: _scheduledBy,
                          time: _time,
                          reason: _reason,
                          location: _location,
                          createdRange: _createdRange,
                        ),
                      );
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.isDark(context)
                          ? AppTheme.primary
                          : const Color(0xFF1E335B),
                      foregroundColor: Colors.white,
                      minimumSize: const Size.fromHeight(48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                    child: Text(
                      _activeCount > 0
                          ? 'Apply ($_activeCount)'
                          : 'Apply Filters',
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
}
