import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../theme/app_theme.dart';
import '../../input/filter_commons.dart';
import '../../input/filter_text_field.dart';
import '../../dropdown/filter_dropdown.dart';

class OnboardingFilterState {
  final String search;
  final String type;
  final String status;
  final String location;
  final String createdBy;
  final String createdRange;

  const OnboardingFilterState({
    required this.search,
    required this.type,
    required this.status,
    required this.location,
    required this.createdBy,
    required this.createdRange,
  });

  static const initial = OnboardingFilterState(
    search: '',
    type: 'All Types',
    status: 'All Status',
    location: 'All Locations',
    createdBy: 'All Users',
    createdRange: 'All Time',
  );

  int get activeCount {
    final checks = [
      search.trim().isNotEmpty,
      type != 'All Types',
      status != 'All Status',
      location != 'All Locations',
      createdBy != 'All Users',
      createdRange != 'All Time',
    ];
    return checks.where((v) => v).length;
  }

  OnboardingFilterState copyWith({
    String? search,
    String? type,
    String? status,
    String? location,
    String? createdBy,
    String? createdRange,
  }) {
    return OnboardingFilterState(
      search: search ?? this.search,
      type: type ?? this.type,
      status: status ?? this.status,
      location: location ?? this.location,
      createdBy: createdBy ?? this.createdBy,
      createdRange: createdRange ?? this.createdRange,
    );
  }
}

class OnboardingFilterBottomSheet extends StatefulWidget {
  final OnboardingFilterState initial;
  final ValueChanged<OnboardingFilterState> onApply;

  const OnboardingFilterBottomSheet({
    super.key,
    required this.initial,
    required this.onApply,
  });

  static void show(
    BuildContext context, {
    required OnboardingFilterState initial,
    required ValueChanged<OnboardingFilterState> onApply,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          OnboardingFilterBottomSheet(initial: initial, onApply: onApply),
    );
  }

  @override
  State<OnboardingFilterBottomSheet> createState() =>
      _OnboardingFilterBottomSheetState();
}

class _OnboardingFilterBottomSheetState
    extends State<OnboardingFilterBottomSheet> {
  late final TextEditingController _searchController;
  late String _type;
  late String _status;
  late String _location;
  late String _createdBy;
  late String _createdRange;

  static const _typeOptions = ["All Types", "Channel Partner", "CP Firm"];
  static const _statusOptions = [
    "All Status",
    "Pending Review",
    "Approved",
    "Rejected",
    "Active",
    "Inactive",
    "Blocked",
  ];
  static const _locationOptions = [
    "All Locations",
    "Mumbai, Maharashtra",
    "Delhi, Delhi",
    "Bangalore, Karnataka",
    "Pune, Maharashtra",
    "Chennai, Tamil Nadu",
    "Hyderabad, Telangana",
    "Kochi, Kerala",
    "Ahmedabad, Gujarat",
  ];
  static const _createdByOptions = [
    "All Users",
    "Priya Mehta",
    "Rahul Verma",
    "Amit Kumar",
    "Sneha Patel",
    "Deepa Krishnan",
    "Kiran Reddy",
    "Lakshmi Pillai",
    "Harsh Patel",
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
    _type = widget.initial.type;
    _status = widget.initial.status;
    _location = widget.initial.location;
    _createdBy = widget.initial.createdBy;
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
      _type != 'All Types',
      _status != 'All Status',
      _location != 'All Locations',
      _createdBy != 'All Users',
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
                        'Onboarding Filters',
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
                    hintText: 'Search by RERA, name, ID...',
                    controller: _searchController,
                  ),
                  const SizedBox(height: 16),

                  // Type
                  FilterDropdown(
                    icon: LucideIcons.building2,
                    label: 'Type',
                    accent: FilterAccent.violet,
                    value: _type,
                    options: _typeOptions,
                    onChange: (v) => setState(() => _type = v),
                  ),
                  const SizedBox(height: 16),

                  // Status
                  FilterDropdown(
                    icon: LucideIcons.flag,
                    label: 'Status',
                    accent: FilterAccent.emerald,
                    value: _status,
                    options: _statusOptions,
                    onChange: (v) => setState(() => _status = v),
                  ),
                  const SizedBox(height: 16),

                  // Location
                  FilterDropdown(
                    icon: LucideIcons.mapPin,
                    label: 'Location',
                    accent: FilterAccent.red,
                    value: _location,
                    options: _locationOptions,
                    onChange: (v) => setState(() => _location = v),
                  ),
                  const SizedBox(height: 16),

                  // Created By & Created Range (2 columns)
                  Row(
                    children: [
                      Expanded(
                        child: FilterDropdown(
                          icon: LucideIcons.user,
                          label: 'Created By',
                          accent: FilterAccent.amber,
                          value: _createdBy,
                          options: _createdByOptions,
                          onChange: (v) => setState(() => _createdBy = v),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilterDropdown(
                          icon: LucideIcons.calendar,
                          label: 'Created',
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
                        _type = 'All Types';
                        _status = 'All Status';
                        _location = 'All Locations';
                        _createdBy = 'All Users';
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
                        OnboardingFilterState(
                          search: _searchController.text,
                          type: _type,
                          status: _status,
                          location: _location,
                          createdBy: _createdBy,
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
