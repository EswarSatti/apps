import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../theme/app_theme.dart';
import '../../input/filter_commons.dart';
import '../../input/filter_text_field.dart';
import '../../input/filter_date_input_field.dart';
import '../../dropdown/filter_dropdown.dart';
import '../../dropdown/filter_multi_select_dropdown.dart';
import '../../dropdown/filter_user_multi_select_dropdown.dart';

class SourcingLeadFilterState {
  final String search;
  final String sortField;
  final bool sortAscending;
  final List<String> stages;
  final List<String> projects;
  final List<String> activities;
  final List<String> statuses;
  final List<String> sources;
  final List<String> subSources;
  final List<String> owners;
  final List<String> createdBy;
  final List<String> channelPartners;
  final List<String> sourcingExecutives;
  final List<String> modifiedBy;
  final String lastActivityDate;
  final String followUpRange;
  final String createdRange;
  final String modifiedRange;

  const SourcingLeadFilterState({
    this.search = '',
    this.sortField = 'Lead ID',
    this.sortAscending = false,
    this.stages = const [],
    this.projects = const [],
    this.activities = const [],
    this.statuses = const [],
    this.sources = const [],
    this.subSources = const [],
    this.owners = const [],
    this.createdBy = const [],
    this.channelPartners = const [],
    this.sourcingExecutives = const [],
    this.modifiedBy = const [],
    this.lastActivityDate = '',
    this.followUpRange = '',
    this.createdRange = '',
    this.modifiedRange = '',
  });

  int get activeCount {
    int count = 0;
    if (stages.isNotEmpty) count++;
    if (projects.isNotEmpty) count++;
    if (activities.isNotEmpty) count++;
    if (statuses.isNotEmpty) count++;
    if (sources.isNotEmpty) count++;
    if (subSources.isNotEmpty) count++;
    if (owners.isNotEmpty) count++;
    if (createdBy.isNotEmpty) count++;
    if (channelPartners.isNotEmpty) count++;
    if (sourcingExecutives.isNotEmpty) count++;
    if (modifiedBy.isNotEmpty) count++;
    if (lastActivityDate.isNotEmpty) count++;
    if (followUpRange.isNotEmpty) count++;
    if (createdRange.isNotEmpty) count++;
    if (modifiedRange.isNotEmpty) count++;
    return count;
  }

  SourcingLeadFilterState copyWith({
    String? search,
    String? sortField,
    bool? sortAscending,
    List<String>? stages,
    List<String>? projects,
    List<String>? activities,
    List<String>? statuses,
    List<String>? sources,
    List<String>? subSources,
    List<String>? owners,
    List<String>? createdBy,
    List<String>? channelPartners,
    List<String>? sourcingExecutives,
    List<String>? modifiedBy,
    String? lastActivityDate,
    String? followUpRange,
    String? createdRange,
    String? modifiedRange,
  }) {
    return SourcingLeadFilterState(
      search: search ?? this.search,
      sortField: sortField ?? this.sortField,
      sortAscending: sortAscending ?? this.sortAscending,
      stages: stages ?? this.stages,
      projects: projects ?? this.projects,
      activities: activities ?? this.activities,
      statuses: statuses ?? this.statuses,
      sources: sources ?? this.sources,
      subSources: subSources ?? this.subSources,
      owners: owners ?? this.owners,
      createdBy: createdBy ?? this.createdBy,
      channelPartners: channelPartners ?? this.channelPartners,
      sourcingExecutives: sourcingExecutives ?? this.sourcingExecutives,
      modifiedBy: modifiedBy ?? this.modifiedBy,
      lastActivityDate: lastActivityDate ?? this.lastActivityDate,
      followUpRange: followUpRange ?? this.followUpRange,
      createdRange: createdRange ?? this.createdRange,
      modifiedRange: modifiedRange ?? this.modifiedRange,
    );
  }
}

class LeadsFilterBottomSheet extends StatefulWidget {
  final SourcingLeadFilterState initialFilters;
  final ValueChanged<SourcingLeadFilterState> onApply;

  const LeadsFilterBottomSheet({
    super.key,
    required this.initialFilters,
    required this.onApply,
  });

  @override
  State<LeadsFilterBottomSheet> createState() => _LeadsFilterBottomSheetState();
}

class _LeadsFilterBottomSheetState extends State<LeadsFilterBottomSheet> {
  late final TextEditingController _searchController;
  late String _sortField;
  late bool _sortAscending;
  late List<String> _stages;
  late List<String> _projects;
  late List<String> _activities;
  late List<String> _statuses;
  late List<String> _sources;
  late List<String> _subSources;
  late List<String> _owners;
  late List<String> _createdBy;
  late List<String> _channelPartners;
  late List<String> _sourcingExecutives;
  late List<String> _modifiedBy;
  late String _lastActivityDate;
  late String _followUpRange;
  late String _createdRange;
  late String _modifiedRange;

  // Constants lists from ReactJS LeadsFilterDrawer
  static const _stagesList = [
    "Fresh",
    "Hot",
    "Warm",
    "Cold",
    "Prospect",
    "Booked",
    "Dead",
    "Invalid",
    "Non Contact",
  ];
  static const _projectsList = [
    "Vishwajeet Paradise",
    "Vishwajeet Empire",
    "Vishwajeet Heights",
    "Vishwajeet Town",
    "Vishwajeet Precious",
    "Vishwajeet Myspace",
    "GBK Group",
    "GRK Crown",
    "Skyline Residency",
  ];
  static const _activityList = [
    "Incoming Call",
    "Outgoing Call",
    "Missed Call",
    "WhatsApp",
    "Email",
    "SMS",
    "Site Visit",
    "Meeting",
  ];
  static const _statusList = [
    "Site Visit Scheduled",
    "Site Visit Done",
    "Booking Done",
    "Follow Up",
    "Not Interested",
    "Negotiation",
    "Document Pending",
  ];
  static const _sourceList = [
    "SMS Campaign",
    "Website",
    "Meta",
    "Facebook",
    "Hoarding",
    "Walk-in",
    "Channel Partner",
    "IVR",
    "ChatBot",
  ];
  static const _subSourceList = [
    "SMS Campaign",
    "Paradise",
    "GBK Group",
    "Facebook",
    "Self Hoarding",
    "Forest Naka",
    "Google Ads",
    "Instagram",
  ];
  static const _channelPartnersList = [
    "Anagh Kalambe",
    "Sonali Broker",
    "Mouryas Hyderabad",
    "Chetan K",
    "Test Gaurav",
    "Builspace Infratech",
    "Amoya Consulting LLP",
    "Dream Asset Realty",
  ];

  static const List<FilterUser> leadUsers = [
    FilterUser(name: "Sneha Koli", initials: "SK", color: Color(0xFFF43F5E)),
    FilterUser(name: "Aachal Patil", initials: "AP", color: Color(0xFF14B8A6)),
    FilterUser(name: "Kasturi Mala", initials: "KM", color: Color(0xFFEC4899)),
    FilterUser(
      name: "Kirtika Sawant",
      initials: "KS",
      color: Color(0xFFF59E0B),
    ),
    FilterUser(
      name: "Harshala Kolhe",
      initials: "HK",
      color: Color(0xFF8B5CF6),
    ),
    FilterUser(
      name: "Manisha Bukane",
      initials: "MB",
      color: Color(0xFF06B6D4),
    ),
    FilterUser(
      name: "Palvinder Kaur Khalsa",
      initials: "PKK",
      color: Color(0xFF10B981),
    ),
    FilterUser(
      name: "Shekhar Gadekar",
      initials: "SG",
      color: Color(0xFF3B82F6),
    ),
    FilterUser(name: "System", initials: "SY", color: Color(0xFF6B7280)),
  ];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: widget.initialFilters.search,
    );
    _sortField = widget.initialFilters.sortField;
    _sortAscending = widget.initialFilters.sortAscending;
    _stages = List<String>.from(widget.initialFilters.stages);
    _projects = List<String>.from(widget.initialFilters.projects);
    _activities = List<String>.from(widget.initialFilters.activities);
    _statuses = List<String>.from(widget.initialFilters.statuses);
    _sources = List<String>.from(widget.initialFilters.sources);
    _subSources = List<String>.from(widget.initialFilters.subSources);
    _owners = List<String>.from(widget.initialFilters.owners);
    _createdBy = List<String>.from(widget.initialFilters.createdBy);
    _channelPartners = List<String>.from(widget.initialFilters.channelPartners);
    _sourcingExecutives = List<String>.from(
      widget.initialFilters.sourcingExecutives,
    );
    _modifiedBy = List<String>.from(widget.initialFilters.modifiedBy);
    _lastActivityDate = widget.initialFilters.lastActivityDate;
    _followUpRange = widget.initialFilters.followUpRange;
    _createdRange = widget.initialFilters.createdRange;
    _modifiedRange = widget.initialFilters.modifiedRange;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int get _activeCount {
    int count = 0;
    if (_stages.isNotEmpty) count++;
    if (_projects.isNotEmpty) count++;
    if (_activities.isNotEmpty) count++;
    if (_statuses.isNotEmpty) count++;
    if (_sources.isNotEmpty) count++;
    if (_subSources.isNotEmpty) count++;
    if (_owners.isNotEmpty) count++;
    if (_createdBy.isNotEmpty) count++;
    if (_channelPartners.isNotEmpty) count++;
    if (_sourcingExecutives.isNotEmpty) count++;
    if (_modifiedBy.isNotEmpty) count++;
    if (_lastActivityDate.isNotEmpty) count++;
    if (_followUpRange.isNotEmpty) count++;
    if (_createdRange.isNotEmpty) count++;
    if (_modifiedRange.isNotEmpty) count++;
    return count;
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
                        'Filters',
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
                    hintText: 'Search leads, phone, ID...',
                    controller: _searchController,
                  ),
                  const SizedBox(height: 16),

                  // Sort Field
                  FilterDropdown(
                    icon: LucideIcons.arrowUpDown,
                    label: 'Sort Field',
                    accent: FilterAccent.violet,
                    value: _sortField,
                    options: const [
                      'Lead ID',
                      'Name',
                      'Stage',
                      'Created Date',
                      'Modified Date',
                    ],
                    onChange: (v) => setState(() => _sortField = v),
                  ),
                  const SizedBox(height: 16),

                  // Sort Direction
                  FilterDropdown(
                    icon: LucideIcons.arrowUpDown,
                    label: 'Sort Direction',
                    accent: FilterAccent.violet,
                    value: _sortAscending ? 'Ascending' : 'Descending',
                    options: const ['Ascending', 'Descending'],
                    onChange: (v) =>
                        setState(() => _sortAscending = v == 'Ascending'),
                  ),
                  const SizedBox(height: 16),

                  // Lead Stage
                  FilterMultiSelectDropdown(
                    icon: LucideIcons.flame,
                    label: 'Lead Stage',
                    accent: FilterAccent.red,
                    options: _stagesList,
                    selected: _stages,
                    onChange: (v) => setState(() => _stages = v),
                    placeholder: 'All stages',
                  ),
                  const SizedBox(height: 16),

                  // Project
                  FilterMultiSelectDropdown(
                    icon: LucideIcons.folderOpen,
                    label: 'Project',
                    accent: FilterAccent.blue,
                    options: _projectsList,
                    selected: _projects,
                    onChange: (v) => setState(() => _projects = v),
                    placeholder: 'All projects',
                    searchable: true,
                  ),
                  const SizedBox(height: 16),

                  // Activity Type
                  FilterMultiSelectDropdown(
                    icon: LucideIcons.activity,
                    label: 'Activity Type',
                    accent: FilterAccent.emerald,
                    options: _activityList,
                    selected: _activities,
                    onChange: (v) => setState(() => _activities = v),
                    placeholder: 'All activities',
                  ),
                  const SizedBox(height: 16),

                  // Status
                  FilterMultiSelectDropdown(
                    icon: LucideIcons.checkCircle,
                    label: 'Status',
                    accent: FilterAccent.sky,
                    options: _statusList,
                    selected: _statuses,
                    onChange: (v) => setState(() => _statuses = v),
                    placeholder: 'All statuses',
                  ),
                  const SizedBox(height: 16),

                  // Lead Source
                  FilterMultiSelectDropdown(
                    icon: LucideIcons.megaphone,
                    label: 'Lead Source',
                    accent: FilterAccent.teal,
                    options: _sourceList,
                    selected: _sources,
                    onChange: (v) => setState(() => _sources = v),
                    placeholder: 'All sources',
                    searchable: true,
                  ),
                  const SizedBox(height: 16),

                  // Sub-Source
                  FilterMultiSelectDropdown(
                    icon: LucideIcons.megaphone,
                    label: 'Sub-Source',
                    accent: FilterAccent.teal,
                    options: _subSourceList,
                    selected: _subSources,
                    onChange: (v) => setState(() => _subSources = v),
                    placeholder: 'All sub-sources',
                    searchable: true,
                  ),
                  const SizedBox(height: 16),

                  // Lead Owner
                  FilterUserMultiSelectDropdown(
                    icon: LucideIcons.users,
                    label: 'Lead Owner',
                    accent: FilterAccent.amber,
                    users: leadUsers,
                    selected: _owners,
                    onChange: (v) => setState(() => _owners = v),
                  ),
                  const SizedBox(height: 16),

                  // Created By
                  FilterUserMultiSelectDropdown(
                    icon: LucideIcons.users,
                    label: 'Created By',
                    accent: FilterAccent.amber,
                    users: leadUsers,
                    selected: _createdBy,
                    onChange: (v) => setState(() => _createdBy = v),
                  ),
                  const SizedBox(height: 16),

                  // Channel Partner
                  FilterMultiSelectDropdown(
                    icon: LucideIcons.users,
                    label: 'Channel Partner',
                    accent: FilterAccent.rose,
                    options: _channelPartnersList,
                    selected: _channelPartners,
                    onChange: (v) => setState(() => _channelPartners = v),
                    placeholder: 'All channel partners',
                    searchable: true,
                  ),
                  const SizedBox(height: 16),

                  // Sourcing Executive
                  FilterUserMultiSelectDropdown(
                    icon: LucideIcons.userCheck,
                    label: 'Sourcing Executive',
                    accent: FilterAccent.violet,
                    users: leadUsers,
                    selected: _sourcingExecutives,
                    onChange: (v) => setState(() => _sourcingExecutives = v),
                  ),
                  const SizedBox(height: 16),

                  // Modified By
                  FilterUserMultiSelectDropdown(
                    icon: LucideIcons.users,
                    label: 'Modified By',
                    accent: FilterAccent.amber,
                    users: leadUsers,
                    selected: _modifiedBy,
                    onChange: (v) => setState(() => _modifiedBy = v),
                  ),
                  const SizedBox(height: 16),

                  // Date Filters Group 1
                  Row(
                    children: [
                      Expanded(
                        child: FilterDateInputField(
                          icon: LucideIcons.calendar,
                          label: 'Last Activity',
                          accent: FilterAccent.indigo,
                          value: _lastActivityDate,
                          onChange: (v) =>
                              setState(() => _lastActivityDate = v),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilterDateInputField(
                          icon: LucideIcons.calendar,
                          label: 'Follow-Up Range',
                          accent: FilterAccent.indigo,
                          value: _followUpRange,
                          onChange: (v) => setState(() => _followUpRange = v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Date Filters Group 2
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
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _searchController.clear();
                        _sortField = 'Lead ID';
                        _sortAscending = false;
                        _stages = [];
                        _projects = [];
                        _activities = [];
                        _statuses = [];
                        _sources = [];
                        _subSources = [];
                        _owners = [];
                        _createdBy = [];
                        _channelPartners = [];
                        _sourcingExecutives = [];
                        _modifiedBy = [];
                        _lastActivityDate = '';
                        _followUpRange = '';
                        _createdRange = '';
                        _modifiedRange = '';
                      });
                    },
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
                    child: const Text('Reset'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onApply(
                        SourcingLeadFilterState(
                          search: _searchController.text,
                          sortField: _sortField,
                          sortAscending: _sortAscending,
                          stages: _stages,
                          projects: _projects,
                          activities: _activities,
                          statuses: _statuses,
                          sources: _sources,
                          subSources: _subSources,
                          owners: _owners,
                          createdBy: _createdBy,
                          channelPartners: _channelPartners,
                          sourcingExecutives: _sourcingExecutives,
                          modifiedBy: _modifiedBy,
                          lastActivityDate: _lastActivityDate,
                          followUpRange: _followUpRange,
                          createdRange: _createdRange,
                          modifiedRange: _modifiedRange,
                        ),
                      );
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(
                        0xFFFE3856,
                      ), // Sourcing Leads Primary red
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
