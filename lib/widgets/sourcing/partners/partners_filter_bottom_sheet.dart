import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../theme/app_theme.dart';
import '../../input/filter_commons.dart';
import '../../input/filter_text_field.dart';
import '../../input/filter_date_input_field.dart';
import '../../dropdown/filter_dropdown.dart';
import '../../dropdown/filter_multi_select_dropdown.dart';
import '../../dropdown/filter_user_multi_select_dropdown.dart';

class PartnersFilterState {
  final String search;
  final String status;
  final String dateRange;
  final String type;
  final List<String> projects;
  final List<String> cpFirms;
  final List<String> assignmentRoles;
  final List<String> assignedUsers;
  final List<String> owners;
  final String pincode;
  final String siteVisitCount;
  final List<String> brokerPlans;
  final List<String> createdBy;
  final String createdRange;
  final List<String> modifiedBy;
  final String modifiedRange;

  const PartnersFilterState({
    required this.search,
    required this.status,
    required this.dateRange,
    required this.type,
    required this.projects,
    required this.cpFirms,
    required this.assignmentRoles,
    required this.assignedUsers,
    required this.owners,
    required this.pincode,
    required this.siteVisitCount,
    required this.brokerPlans,
    required this.createdBy,
    required this.createdRange,
    required this.modifiedBy,
    required this.modifiedRange,
  });

  static const initial = PartnersFilterState(
    search: '',
    status: 'All Status',
    dateRange: 'All Time',
    type: 'All Types',
    projects: [],
    cpFirms: [],
    assignmentRoles: [],
    assignedUsers: [],
    owners: [],
    pincode: '',
    siteVisitCount: 'Any',
    brokerPlans: [],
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
      type != 'All Types',
      projects.isNotEmpty,
      cpFirms.isNotEmpty,
      assignmentRoles.isNotEmpty,
      assignedUsers.isNotEmpty,
      owners.isNotEmpty,
      pincode.trim().isNotEmpty,
      siteVisitCount != 'Any',
      brokerPlans.isNotEmpty,
      createdBy.isNotEmpty,
      createdRange.isNotEmpty,
      modifiedBy.isNotEmpty,
      modifiedRange.isNotEmpty,
    ];
    return checks.where((v) => v).length;
  }

  PartnersFilterState copyWith({
    String? search,
    String? status,
    String? dateRange,
    String? type,
    List<String>? projects,
    List<String>? cpFirms,
    List<String>? assignmentRoles,
    List<String>? assignedUsers,
    List<String>? owners,
    String? pincode,
    String? siteVisitCount,
    List<String>? brokerPlans,
    List<String>? createdBy,
    String? createdRange,
    List<String>? modifiedBy,
    String? modifiedRange,
  }) {
    return PartnersFilterState(
      search: search ?? this.search,
      status: status ?? this.status,
      dateRange: dateRange ?? this.dateRange,
      type: type ?? this.type,
      projects: projects ?? this.projects,
      cpFirms: cpFirms ?? this.cpFirms,
      assignmentRoles: assignmentRoles ?? this.assignmentRoles,
      assignedUsers: assignedUsers ?? this.assignedUsers,
      owners: owners ?? this.owners,
      pincode: pincode ?? this.pincode,
      siteVisitCount: siteVisitCount ?? this.siteVisitCount,
      brokerPlans: brokerPlans ?? this.brokerPlans,
      createdBy: createdBy ?? this.createdBy,
      createdRange: createdRange ?? this.createdRange,
      modifiedBy: modifiedBy ?? this.modifiedBy,
      modifiedRange: modifiedRange ?? this.modifiedRange,
    );
  }
}

class PartnersFilterBottomSheet extends StatefulWidget {
  final PartnersFilterState initial;
  final ValueChanged<PartnersFilterState> onApply;

  const PartnersFilterBottomSheet({
    super.key,
    required this.initial,
    required this.onApply,
  });

  @override
  State<PartnersFilterBottomSheet> createState() =>
      _PartnersFilterBottomSheetState();
}

class _PartnersFilterBottomSheetState extends State<PartnersFilterBottomSheet> {
  late final TextEditingController _searchController;
  late final TextEditingController _pincodeController;
  late String _status;
  late String _dateRange;
  late String _type;
  late List<String> _projects;
  late List<String> _cpFirms;
  late List<String> _assignmentRoles;
  late List<String> _assignedUsers;
  late List<String> _owners;
  late String _siteVisitCount;
  late List<String> _brokerPlans;
  late List<String> _createdBy;
  late String _createdRange;
  late List<String> _modifiedBy;
  late String _modifiedRange;

  static const _statusOptions = [
    "All Status",
    "Active",
    "Inactive",
    "Blocked",
    "Pending",
  ];
  static const _dateRangeOptions = [
    "All Time",
    "Today",
    "This Week",
    "This Month",
  ];
  static const _partnerTypeOptions = [
    "All Types",
    "Freelancer",
    "Associates",
    "Firm",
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

  static const _projectsList = [
    "Vishwajeet Paradise",
    "Vishwajeet Empire",
    "Vishwajeet Heights",
    "Vishwajeet Town",
    "GBK Group",
    "GRK Crown",
    "Skyline Residency",
  ];

  static const _cpFirmsList = [
    "Builspace Infratech",
    "Amoya Consulting LLP",
    "Dream Asset Realty",
    "Key Mansions Pvt Ltd",
    "Sumit Test Firm",
  ];

  static const _assignmentRolesList = [
    "Owner",
    "Co-Owner",
    "Manager",
    "Executive",
  ];
  static const _brokerPlansList = [
    "Standard",
    "Premium",
    "Enterprise",
    "Custom",
  ];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initial.search);
    _pincodeController = TextEditingController(text: widget.initial.pincode);
    _status = widget.initial.status;
    _dateRange = widget.initial.dateRange;
    _type = widget.initial.type;
    _projects = List<String>.from(widget.initial.projects);
    _cpFirms = List<String>.from(widget.initial.cpFirms);
    _assignmentRoles = List<String>.from(widget.initial.assignmentRoles);
    _assignedUsers = List<String>.from(widget.initial.assignedUsers);
    _owners = List<String>.from(widget.initial.owners);
    _siteVisitCount = widget.initial.siteVisitCount;
    _brokerPlans = List<String>.from(widget.initial.brokerPlans);
    _createdBy = List<String>.from(widget.initial.createdBy);
    _createdRange = widget.initial.createdRange;
    _modifiedBy = List<String>.from(widget.initial.modifiedBy);
    _modifiedRange = widget.initial.modifiedRange;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }

  int get _activeCount {
    final checks = [
      _searchController.text.trim().isNotEmpty,
      _status != 'All Status',
      _dateRange != 'All Time',
      _type != 'All Types',
      _projects.isNotEmpty,
      _cpFirms.isNotEmpty,
      _assignmentRoles.isNotEmpty,
      _assignedUsers.isNotEmpty,
      _owners.isNotEmpty,
      _pincodeController.text.trim().isNotEmpty,
      _siteVisitCount != 'Any',
      _brokerPlans.isNotEmpty,
      _createdBy.isNotEmpty,
      _createdRange.isNotEmpty,
      _modifiedBy.isNotEmpty,
      _modifiedRange.isNotEmpty,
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
                        'Channel Partner Filters',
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
                    hintText: 'Name, Broker ID, email...',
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

                  // Partner Type
                  FilterDropdown(
                    icon: LucideIcons.briefcase,
                    label: 'Partner Type',
                    accent: FilterAccent.violet,
                    value: _type,
                    options: _partnerTypeOptions,
                    onChange: (v) => setState(() => _type = v),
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

                  // CP Firm
                  FilterMultiSelectDropdown(
                    icon: LucideIcons.building2,
                    label: 'CP Firm',
                    accent: FilterAccent.teal,
                    options: _cpFirmsList,
                    selected: _cpFirms,
                    onChange: (v) => setState(() => _cpFirms = v),
                    placeholder: 'Select CP firms',
                    searchable: true,
                  ),
                  const SizedBox(height: 16),

                  // Assignment Role
                  FilterMultiSelectDropdown(
                    icon: LucideIcons.userCog,
                    label: 'Assignment Role',
                    accent: FilterAccent.indigo,
                    options: _assignmentRolesList,
                    selected: _assignmentRoles,
                    onChange: (v) => setState(() => _assignmentRoles = v),
                    placeholder: 'Select roles',
                  ),
                  const SizedBox(height: 16),

                  // Assigned Users
                  FilterUserMultiSelectDropdown(
                    icon: LucideIcons.users,
                    label: 'Assigned Users',
                    accent: FilterAccent.amber,
                    users: defaultUsersList,
                    selected: _assignedUsers,
                    onChange: (v) => setState(() => _assignedUsers = v),
                  ),
                  const SizedBox(height: 16),

                  // Owner
                  FilterUserMultiSelectDropdown(
                    icon: LucideIcons.user,
                    label: 'Owner',
                    accent: FilterAccent.violet,
                    users: defaultUsersList,
                    selected: _owners,
                    onChange: (v) => setState(() => _owners = v),
                  ),
                  const SizedBox(height: 16),

                  // Pincode & Site Visit Count
                  Row(
                    children: [
                      Expanded(
                        child: FilterTextField(
                          icon: LucideIcons.mapPin,
                          label: 'Pincode',
                          accent: FilterAccent.rose,
                          hintText: 'Pincode',
                          controller: _pincodeController,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilterDropdown(
                          icon: LucideIcons.activity,
                          label: 'Site Visit Count',
                          accent: FilterAccent.sky,
                          value: _siteVisitCount,
                          options: _countRangeOptions,
                          onChange: (v) => setState(() => _siteVisitCount = v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Broker Plan
                  FilterMultiSelectDropdown(
                    icon: LucideIcons.package,
                    label: 'Broker Plan',
                    accent: FilterAccent.emerald,
                    options: _brokerPlansList,
                    selected: _brokerPlans,
                    onChange: (v) => setState(() => _brokerPlans = v),
                    placeholder: 'Select plans',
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
                        _pincodeController.clear();
                        _status = 'All Status';
                        _dateRange = 'All Time';
                        _type = 'All Types';
                        _projects = [];
                        _cpFirms = [];
                        _assignmentRoles = [];
                        _assignedUsers = [];
                        _owners = [];
                        _siteVisitCount = 'Any';
                        _brokerPlans = [];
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
                        PartnersFilterState(
                          search: _searchController.text,
                          status: _status,
                          dateRange: _dateRange,
                          type: _type,
                          projects: _projects,
                          cpFirms: _cpFirms,
                          assignmentRoles: _assignmentRoles,
                          assignedUsers: _assignedUsers,
                          owners: _owners,
                          pincode: _pincodeController.text,
                          siteVisitCount: _siteVisitCount,
                          brokerPlans: _brokerPlans,
                          createdBy: _createdBy,
                          createdRange: _createdRange,
                          modifiedBy: _modifiedBy,
                          modifiedRange: _modifiedRange,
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
