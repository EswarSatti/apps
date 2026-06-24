import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../theme/app_theme.dart';
import '../../input/filter_commons.dart';
import '../../input/filter_text_field.dart';
import '../../input/filter_date_input_field.dart';
import '../../dropdown/filter_dropdown.dart';
import '../../dropdown/filter_multi_select_dropdown.dart';
import '../../dropdown/filter_user_multi_select_dropdown.dart';

class CpFirmsFilterState {
  final String search;
  final String status;
  final String dateRange;
  final List<String> projects;
  final String activeBrokers;
  final String siteVisitCount;
  final String visitRate;
  final String bookingCount;
  final List<String> createdBy;
  final String createdRange;
  final List<String> modifiedBy;
  final String modifiedRange;

  const CpFirmsFilterState({
    required this.search,
    required this.status,
    required this.dateRange,
    required this.projects,
    required this.activeBrokers,
    required this.siteVisitCount,
    required this.visitRate,
    required this.bookingCount,
    required this.createdBy,
    required this.createdRange,
    required this.modifiedBy,
    required this.modifiedRange,
  });

  static const initial = CpFirmsFilterState(
    search: '',
    status: 'All Status',
    dateRange: 'All Time',
    projects: [],
    activeBrokers: 'Any',
    siteVisitCount: 'Any',
    visitRate: 'Any',
    bookingCount: 'Any',
    createdBy: [],
    createdRange: '',
    modifiedBy: [],
    modifiedRange: '',
  );

  int get activeCount {
    final checks = [
      search.trim().isNotEmpty,
      status != 'All Status',
      dateRange != 'All Time',
      projects.isNotEmpty,
      activeBrokers != 'Any',
      siteVisitCount != 'Any',
      visitRate != 'Any',
      bookingCount != 'Any',
      createdBy.isNotEmpty,
      createdRange.isNotEmpty,
      modifiedBy.isNotEmpty,
      modifiedRange.isNotEmpty,
    ];
    return checks.where((v) => v).length;
  }

  CpFirmsFilterState copyWith({
    String? search,
    String? status,
    String? dateRange,
    List<String>? projects,
    String? activeBrokers,
    String? siteVisitCount,
    String? visitRate,
    String? bookingCount,
    List<String>? createdBy,
    String? createdRange,
    List<String>? modifiedBy,
    String? modifiedRange,
  }) {
    return CpFirmsFilterState(
      search: search ?? this.search,
      status: status ?? this.status,
      dateRange: dateRange ?? this.dateRange,
      projects: projects ?? this.projects,
      activeBrokers: activeBrokers ?? this.activeBrokers,
      siteVisitCount: siteVisitCount ?? this.siteVisitCount,
      visitRate: visitRate ?? this.visitRate,
      bookingCount: bookingCount ?? this.bookingCount,
      createdBy: createdBy ?? this.createdBy,
      createdRange: createdRange ?? this.createdRange,
      modifiedBy: modifiedBy ?? this.modifiedBy,
      modifiedRange: modifiedRange ?? this.modifiedRange,
    );
  }
}

class CpFirmsFilterBottomSheet extends StatefulWidget {
  final CpFirmsFilterState initial;
  final ValueChanged<CpFirmsFilterState> onApply;

  const CpFirmsFilterBottomSheet({
    super.key,
    required this.initial,
    required this.onApply,
  });

  @override
  State<CpFirmsFilterBottomSheet> createState() =>
      _CpFirmsFilterBottomSheetState();
}

class _CpFirmsFilterBottomSheetState extends State<CpFirmsFilterBottomSheet> {
  late final TextEditingController _searchController;
  late String _status;
  late String _dateRange;
  late List<String> _projects;
  late String _activeBrokers;
  late String _siteVisitCount;
  late String _visitRate;
  late String _bookingCount;
  late List<String> _createdBy;
  late String _createdRange;
  late List<String> _modifiedBy;
  late String _modifiedRange;

  static const _statusOptions = ["All Status", "Active", "Inactive", "Blocked"];
  static const _dateRangeOptions = [
    "All Time",
    "Today",
    "This Week",
    "This Month",
  ];
  static const _countRangeOptions = [
    "Any",
    "0",
    "1-5",
    "6-10",
    "11-25",
    "26-50",
    "50+",
  ];
  static const _rateRangeOptions = [
    "Any",
    "0-25%",
    "25-50%",
    "50-75%",
    "75-100%",
  ];

  static const _projectsList = [
    "Vishwajeet Paradise",
    "Vishwajeet Empire",
    "Vishwajeet Heights",
    "Vishwajeet Town",
    "GBK Group",
    "GRK Crown",
    "Skyline Residency",
  ];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initial.search);
    _status = widget.initial.status;
    _dateRange = widget.initial.dateRange;
    _projects = List<String>.from(widget.initial.projects);
    _activeBrokers = widget.initial.activeBrokers;
    _siteVisitCount = widget.initial.siteVisitCount;
    _visitRate = widget.initial.visitRate;
    _bookingCount = widget.initial.bookingCount;
    _createdBy = List<String>.from(widget.initial.createdBy);
    _createdRange = widget.initial.createdRange;
    _modifiedBy = List<String>.from(widget.initial.modifiedBy);
    _modifiedRange = widget.initial.modifiedRange;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int get _activeCount {
    final checks = [
      _searchController.text.trim().isNotEmpty,
      _status != 'All Status',
      _dateRange != 'All Time',
      _projects.isNotEmpty,
      _activeBrokers != 'Any',
      _siteVisitCount != 'Any',
      _visitRate != 'Any',
      _bookingCount != 'Any',
      _createdBy.isNotEmpty,
      _createdRange.isNotEmpty,
      _modifiedBy.isNotEmpty,
      _modifiedRange.isNotEmpty,
    ];
    return checks.where((v) => v).length;
  }

  @override
  Widget build(BuildContext context) {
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
                  child: const Icon(
                    LucideIcons.slidersHorizontal,
                    size: 17,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CP Firm Filters',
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
                    child: const Icon(
                      LucideIcons.x,
                      size: 18,
                      color: Color(0xFF6B7280),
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
                    hintText: 'Firm name, ID, RERA, contact...',
                    controller: _searchController,
                  ),
                  const SizedBox(height: 16),

                  // Status
                  FilterDropdown(
                    icon: LucideIcons.circleDot,
                    label: 'Status',
                    accent: FilterAccent.emerald,
                    value: _status,
                    options: _statusOptions,
                    onChange: (v) => setState(() => _status = v),
                  ),
                  const SizedBox(height: 16),

                  // Select Projects
                  FilterMultiSelectDropdown(
                    icon: LucideIcons.folderOpen,
                    label: 'Select Projects',
                    accent: FilterAccent.blue,
                    options: _projectsList,
                    selected: _projects,
                    onChange: (v) => setState(() => _projects = v),
                    placeholder: 'All projects',
                    searchable: true,
                  ),
                  const SizedBox(height: 16),

                  // Active Brokers & Site Visit Count
                  Row(
                    children: [
                      Expanded(
                        child: FilterDropdown(
                          icon: LucideIcons.users,
                          label: 'Active Brokers',
                          accent: FilterAccent.teal,
                          value: _activeBrokers,
                          options: _countRangeOptions,
                          onChange: (v) => setState(() => _activeBrokers = v),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilterDropdown(
                          icon: LucideIcons.activity,
                          label: 'Site Visit Count',
                          accent: FilterAccent.indigo,
                          value: _siteVisitCount,
                          options: _countRangeOptions,
                          onChange: (v) => setState(() => _siteVisitCount = v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Visit Rate & Booking Count
                  Row(
                    children: [
                      Expanded(
                        child: FilterDropdown(
                          icon: LucideIcons.trendingUp,
                          label: 'Visit Rate',
                          accent: FilterAccent.amber,
                          value: _visitRate,
                          options: _rateRangeOptions,
                          onChange: (v) => setState(() => _visitRate = v),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilterDropdown(
                          icon: LucideIcons.checkSquare,
                          label: 'Booking Count',
                          accent: FilterAccent.rose,
                          value: _bookingCount,
                          options: _countRangeOptions,
                          onChange: (v) => setState(() => _bookingCount = v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Created By
                  FilterUserMultiSelectDropdown(
                    icon: LucideIcons.user,
                    label: 'Created By',
                    accent: FilterAccent.amber,
                    users: defaultUsersList,
                    selected: _createdBy,
                    onChange: (v) => setState(() => _createdBy = v),
                  ),
                  const SizedBox(height: 16),

                  // Modified By
                  FilterUserMultiSelectDropdown(
                    icon: LucideIcons.user,
                    label: 'Modified By',
                    accent: FilterAccent.indigo,
                    users: defaultUsersList,
                    selected: _modifiedBy,
                    onChange: (v) => setState(() => _modifiedBy = v),
                  ),
                  const SizedBox(height: 16),

                  // Created Range & Modified Range
                  Row(
                    children: [
                      Expanded(
                        child: FilterDateInputField(
                          icon: LucideIcons.calendar,
                          label: 'Created Range',
                          accent: FilterAccent.indigo,
                          value: _createdRange,
                          onChange: (v) => setState(() => _createdRange = v),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilterDateInputField(
                          icon: LucideIcons.calendar,
                          label: 'Modified Range',
                          accent: FilterAccent.indigo,
                          value: _modifiedRange,
                          onChange: (v) => setState(() => _modifiedRange = v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Date Range
                  FilterDropdown(
                    icon: LucideIcons.calendarClock,
                    label: 'Date Range',
                    accent: FilterAccent.slate,
                    value: _dateRange,
                    options: _dateRangeOptions,
                    onChange: (v) => setState(() => _dateRange = v),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),

          // Footer
          Container(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom > 0
                  ? MediaQuery.of(context).padding.bottom + 8
                  : 16,
              top: 12,
              left: 16,
              right: 16,
            ),
            decoration: BoxDecoration(
              color: AppTheme.isDark(context)
                  ? AppTheme.darkSurface.withAlpha(230)
                  : AppTheme.cardOf(context).withAlpha(248),
              border: Border(
                top: BorderSide(
                  color: AppTheme.borderOf(context)
                      .withAlpha(AppTheme.isDark(context) ? 200 : 230),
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
                        _status = 'All Status';
                        _dateRange = 'All Time';
                        _projects = [];
                        _activeBrokers = 'Any';
                        _siteVisitCount = 'Any';
                        _visitRate = 'Any';
                        _bookingCount = 'Any';
                        _createdBy = [];
                        _createdRange = '';
                        _modifiedBy = [];
                        _modifiedRange = '';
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
                      foregroundColor: const Color(0xFF6B7280),
                      backgroundColor: Colors.transparent,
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
                        CpFirmsFilterState(
                          search: _searchController.text,
                          status: _status,
                          dateRange: _dateRange,
                          projects: _projects,
                          activeBrokers: _activeBrokers,
                          siteVisitCount: _siteVisitCount,
                          visitRate: _visitRate,
                          bookingCount: _bookingCount,
                          createdBy: _createdBy,
                          createdRange: _createdRange,
                          modifiedBy: _modifiedBy,
                          modifiedRange: _modifiedRange,
                        ),
                      );
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E335B),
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
