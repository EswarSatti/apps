import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../models/sourcing/sourcing_entities.dart';
import '../../../theme/app_theme.dart';
import '../../../services/sourcing_action_service.dart';
import '../../../widgets/sourcing/leads/lead_tasks_calendar.dart';
import '../../../widgets/navHeader/header_card.dart' as nav;

class SourcingLeadProfileScreen extends StatefulWidget {
  final SourcingLeadModel lead;

  const SourcingLeadProfileScreen({super.key, required this.lead});

  @override
  State<SourcingLeadProfileScreen> createState() =>
      _SourcingLeadProfileScreenState();
}

class _SourcingLeadProfileScreenState extends State<SourcingLeadProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Set<String> _openSections = {'basic', 'property'};
  bool _markPermanentAsResidential = false;

  // Mutable data lists for mock interactions
  List<SourcingLeadNote> _notesList = [];
  List<SourcingLeadDoc> _docsList = [];
  List<SourcingLeadTask> _tasksList = [];

  // Activities tab states
  bool _activitiesFiltersOpen = false;
  String _activitiesSearch = '';
  String _activitiesPeriod = 'All Time';

  // Tasks tab states
  String _tasksView = 'list'; // 'list' or 'calendar'
  DateTime _selectedCalendarDate = DateTime.now();

  // Notes inline editing state
  String? _editingNoteId;
  final TextEditingController _noteEditTitleController =
      TextEditingController();
  final TextEditingController _noteEditTextController = TextEditingController();
  String _noteEditPriority = 'LOW';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _notesList = List.from(widget.lead.notes);
    _docsList = List.from(widget.lead.documents);
    _tasksList = List.from(widget.lead.tasks);
  }

  @override
  void didUpdateWidget(covariant SourcingLeadProfileScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.lead != widget.lead) {
      _notesList = List.from(widget.lead.notes);
      _docsList = List.from(widget.lead.documents);
      _tasksList = List.from(widget.lead.tasks);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _noteEditTitleController.dispose();
    _noteEditTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lead = widget.lead;
    final isDark = AppTheme.isDark(context);

    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 100),
                child: Column(
                  children: [
                    // Header Card component
                    nav.HeaderCard(
                      screenTitle: 'Lead Details',
                      entityName: '${lead.firstName} ${lead.lastName}',
                      entityId: lead.id,
                      statusText: lead.stage,
                      statusTextColor: _getStageTheme(lead.stage, false).text,
                      statusBgColor: _getStageTheme(lead.stage, false).bg,
                      statusBorderColor: _getStageTheme(
                        lead.stage,
                        false,
                      ).border,
                      badgeText: 'Lead',
                      badgeIcon: LucideIcons.user,
                      phone: [
                        lead.phone,
                        lead.altPhone,
                      ].where((p) => p.isNotEmpty).join(', '),
                      phoneDecoration: TextDecoration.none,
                      phoneColor: AppTheme.textPrimaryOfReverse(context),
                      email: lead.email,
                      address: [
                        lead.residentialAddress,
                        lead.city,
                        lead.state,
                        lead.country,
                      ].where((s) => s.isNotEmpty).join(', '),
                      footerText: 'Last activity: ${lead.lastActivity}',
                      footerDotColor: const Color(
                        0xFF10B981,
                      ), // Green dot for active status/last activity
                      subBadgeText: lead.leadStatus,
                      subBadgeIconColor: const Color(
                        0xFF94A3B8,
                      ), // Muted grey dot/border
                      // subBadgeBgColor: const Color(0xFF1E293B).withAlpha(120),
                      subBadgeBorderColor: const Color(0xFF334155),
                      topRightWidget: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha(15),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.white.withAlpha(30)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(
                              LucideIcons.lock,
                              size: 12,
                              color: Colors.white70,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'View Only',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                      customActions: [
                        nav.HeaderCard.actionIconButton(
                          icon: LucideIcons.bot,
                          label: 'AI Call',
                          color: const Color(0xFFA855F7), // Purple color
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('AI Call initiated'),
                              ),
                            );
                          },
                        ),
                        nav.HeaderCard.actionIconButton(
                          icon: LucideIcons.phone,
                          label: 'Call',
                          color: const Color(0xFF10B981), // Green color
                          onTap: () => SourcingActionService.makeCall(
                            context,
                            lead.phone,
                          ),
                        ),
                        nav.HeaderCard.actionIconButton(
                          icon: LucideIcons.mail,
                          label: 'Email',
                          color: const Color(0xFF3B82F6), // Blue color
                          onTap: () => SourcingActionService.sendMail(
                            context,
                            email: lead.email,
                          ),
                        ),
                        nav.HeaderCard.actionIconButton(
                          icon: LucideIcons.messageSquare,
                          label: 'SMS',
                          color: const Color(0xFFF59E0B), // Yellow/Amber color
                          onTap: () => SourcingActionService.sendSms(
                            context,
                            lead.phone,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppTheme.cardOf(context),
                        border: Border(
                          bottom: BorderSide(
                            color: AppTheme.borderOf(context).withAlpha(50),
                            width: 1,
                          ),
                        ),
                      ),
                      child: TabBar(
                        controller: _tabController,
                        labelColor: const Color(0xFF2563EB),
                        unselectedLabelColor: const Color(0xFF64748B),
                        labelStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                        unselectedLabelStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        indicatorColor: const Color(0xFF2563EB),
                        indicatorSize: TabBarIndicatorSize.tab,
                        indicatorWeight: 3.0,
                        dividerColor: Colors.transparent,
                        isScrollable: true,
                        tabAlignment: TabAlignment.start,
                        physics: const ClampingScrollPhysics(),
                        tabs: const [
                          Tab(text: 'Activities'),
                          Tab(text: 'Details'),
                          Tab(text: 'Tasks'),
                          Tab(text: 'Notes'),
                          Tab(text: 'Docs'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    AnimatedBuilder(
                      animation: _tabController,
                      builder: (context, _) {
                        final index = _tabController.index.clamp(0, 4);
                        return AnimatedSize(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeInOut,
                          alignment: Alignment.topCenter,
                          child: KeyedSubtree(
                            key: ValueKey(index),
                            child: _buildLeadTabContent(index, lead, isDark),
                          ),
                        );
                      },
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

  Widget _buildLeadTabContent(int index, SourcingLeadModel lead, bool isDark) {
    switch (index) {
      case 0:
        return _buildActivitiesTab(lead, isDark);
      case 1:
        return _buildDetailsTab(lead, isDark);
      case 2:
        return _buildTasksTab(lead, isDark);
      case 3:
        return _buildNotesTab(lead, isDark);
      case 4:
        return _buildDocsTab(lead, isDark);
      default:
        return _buildActivitiesTab(lead, isDark);
    }
  }

  // ── Helper: Parse Date String for Calendar Events ──
  DateTime? _parseTaskDate(String dateStr) {
    try {
      final clean = dateStr.replaceAll(',', '').trim();
      final parts = clean.split(' ');
      if (parts.length < 3) return null;
      final monthStr = parts[0].toLowerCase().substring(0, 3);
      final day = int.parse(parts[1]);
      final year = int.parse(parts[2]);
      final months = [
        'jan',
        'feb',
        'mar',
        'apr',
        'may',
        'jun',
        'jul',
        'aug',
        'sep',
        'oct',
        'nov',
        'dec',
      ];
      final month = months.indexOf(monthStr) + 1;
      if (month == 0) return null;
      return DateTime(year, month, day);
    } catch (_) {
      return null;
    }
  }

  // ── Tab 1: Activities Tab Timeline ──
  Widget _buildActivitiesTab(SourcingLeadModel lead, bool isDark) {
    final cardColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary = AppTheme.textPrimaryOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);
    final borderColor = AppTheme.borderOf(context).withAlpha(100);

    final periods = [
      "Today",
      "Yesterday",
      "This Week",
      "Last Week",
      "Last 7 Days",
      "This Month",
      "Last Month",
      "Last 30 Days",
      "Last 90 Days",
      "All Time",
    ];

    final filteredActivities = lead.activities.where((act) {
      if (_activitiesSearch.isNotEmpty) {
        final query = _activitiesSearch.toLowerCase();
        final matchTitle = act.title.toLowerCase().contains(query);
        final matchDesc = act.desc.toLowerCase().contains(query);
        final matchBy = act.by.toLowerCase().contains(query);
        if (!matchTitle && !matchDesc && !matchBy) return false;
      }
      if (_activitiesPeriod != 'All Time') {
        if (_activitiesPeriod == 'Today') {
          return act.type == 'stage_change';
        } else if (_activitiesPeriod == 'Yesterday') {
          return act.type == 'call';
        }
      }
      return true;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.blue.withAlpha(20),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Center(
                      child: Icon(
                        LucideIcons.clipboardList,
                        size: 14,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Activities',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: textPrimary,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.white12
                          : Colors.grey.withAlpha(20),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '${filteredActivities.length}',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () => setState(
                  () => _activitiesFiltersOpen = !_activitiesFiltersOpen,
                ),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color:
                        _activitiesFiltersOpen ||
                            _activitiesSearch.isNotEmpty ||
                            _activitiesPeriod != 'All Time'
                        ? Colors.blue
                        : Colors.blue.withAlpha(15),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color:
                          _activitiesFiltersOpen ||
                              _activitiesSearch.isNotEmpty ||
                              _activitiesPeriod != 'All Time'
                          ? Colors.blueAccent
                          : Colors.blue.withAlpha(40),
                    ),
                  ),
                  child: Icon(
                    LucideIcons.filter,
                    size: 14,
                    color:
                        _activitiesFiltersOpen ||
                            _activitiesSearch.isNotEmpty ||
                            _activitiesPeriod != 'All Time'
                        ? Colors.white
                        : Colors.blue,
                  ),
                ),
              ),
            ],
          ),
        ),

        if (_activitiesFiltersOpen)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 36,
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: borderColor),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      children: [
                        Icon(
                          LucideIcons.search,
                          size: 14,
                          color: textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: TextField(
                            onChanged: (val) =>
                                setState(() => _activitiesSearch = val),
                            style: TextStyle(fontSize: 12, color: textPrimary),
                            controller: TextEditingController(
                              text: _activitiesSearch,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Search activities...',
                              hintStyle: TextStyle(
                                fontSize: 12,
                                color: textSecondary.withAlpha(120),
                              ),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                        if (_activitiesSearch.isNotEmpty)
                          GestureDetector(
                            onTap: () => setState(() => _activitiesSearch = ''),
                            child: Icon(
                              LucideIcons.x,
                              size: 14,
                              color: textSecondary,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                PopupMenuButton<String>(
                  initialValue: _activitiesPeriod,
                  onSelected: (val) => setState(() => _activitiesPeriod = val),
                  itemBuilder: (context) {
                    return periods.map((p) {
                      return PopupMenuItem<String>(
                        value: p,
                        child: Text(p, style: const TextStyle(fontSize: 12)),
                      );
                    }).toList();
                  },
                  child: Container(
                    height: 36,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: _activitiesPeriod != 'All Time'
                          ? Colors.blue.withAlpha(20)
                          : cardColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: _activitiesPeriod != 'All Time'
                            ? Colors.blue
                            : borderColor,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          LucideIcons.calendarDays,
                          size: 14,
                          color: _activitiesPeriod != 'All Time'
                              ? Colors.blue
                              : textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _activitiesPeriod,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: _activitiesPeriod != 'All Time'
                                ? Colors.blue
                                : textPrimary,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          LucideIcons.chevronDown,
                          size: 10,
                          color: _activitiesPeriod != 'All Time'
                              ? Colors.blue
                              : textSecondary,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

        filteredActivities.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        LucideIcons.clock,
                        size: 36,
                        color: textSecondary.withAlpha(80),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _activitiesSearch.isNotEmpty
                            ? 'No activities match your filters'
                            : 'No activities recorded yet.',
                        style: TextStyle(fontSize: 12, color: textSecondary),
                      ),
                    ],
                  ),
                ),
              )
            : ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                itemCount: filteredActivities.length,
                itemBuilder: (context, idx) {
                  final act = filteredActivities[idx];
                  Color dotColor = Colors.grey;
                  if (act.color == 'blue') dotColor = Colors.blue;
                  if (act.color == 'slate') {
                    dotColor = const Color(0xFF94A3B8);
                  }
                  if (act.color == 'cyan') dotColor = Colors.cyan;
                  if (act.color == 'violet') dotColor = Colors.purple;
                  if (act.color == 'emerald') dotColor = AppTheme.emerald500;

                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          width: 16,
                          child: Column(
                            children: [
                              const SizedBox(height: 14),
                              Container(
                                width: 12,
                                height: 12,
                                decoration: BoxDecoration(
                                  color: dotColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppTheme.backgroundOf(context),
                                    width: 2,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  width: 2,
                                  color: borderColor.withAlpha(50),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: cardColor,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: borderColor),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withAlpha(
                                    isDark ? 30 : 10,
                                  ),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (act.type == 'stage_change')
                                  RichText(
                                    text: TextSpan(
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: textPrimary,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: '${act.title} : ',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        TextSpan(text: act.desc),
                                      ],
                                    ),
                                  )
                                else if (act.type == 'call') ...[
                                  Text(
                                    act.title,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    act.desc,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: textSecondary,
                                    ),
                                  ),
                                ] else if (act.type == 'outbound_call') ...[
                                  RichText(
                                    text: TextSpan(
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: textPrimary,
                                      ),
                                      children: const [
                                        TextSpan(
                                          text: 'Outbound Call : ',
                                          style: TextStyle(
                                            color: Colors.cyan,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        TextSpan(text: 'Status : '),
                                        TextSpan(
                                          text: 'Busy',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    act.desc,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: textSecondary,
                                    ),
                                  ),
                                ] else if (act.type == 'capture')
                                  RichText(
                                    text: TextSpan(
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: textPrimary,
                                      ),
                                      children: [
                                        const TextSpan(
                                          text: 'Fresh Lead : ',
                                          style: TextStyle(
                                            color: AppTheme.emerald500,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        TextSpan(text: act.desc),
                                      ],
                                    ),
                                  )
                                else
                                  Text(
                                    act.desc,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: textPrimary,
                                    ),
                                  ),
                                const SizedBox(height: 10),
                                Divider(
                                  height: 1,
                                  color: borderColor.withAlpha(50),
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 12,
                                  runSpacing: 6,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          LucideIcons.userCircle,
                                          size: 9,
                                          color: Colors.purple.shade300,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          act.by,
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: textSecondary,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          LucideIcons.calendar,
                                          size: 9,
                                          color: Colors.blue.shade300,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          act.date,
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: textSecondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          LucideIcons.clock,
                                          size: 8,
                                          color: Colors.amber.shade400,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          act.time,
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: textSecondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                if (act.due != null) ...[
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      const Icon(
                                        LucideIcons.alertCircle,
                                        size: 8,
                                        color: Colors.red,
                                      ),
                                      const SizedBox(width: 2),
                                      Text(
                                        act.due!,
                                        style: const TextStyle(
                                          fontSize: 8,
                                          color: Colors.red,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ],
    );
  }

  // ── Tab 2: Lead Details Tab (Categories of Info) ──
  Widget _buildDetailsTab(SourcingLeadModel lead, bool isDark) {
    final sections = [
      DetailSection(
        key: 'basic',
        label: 'Basic Information',
        icon: LucideIcons.info,
        color: const Color(0xFF3B82F6),
        bgColor: const Color(0xFFEFF6FF),
        fields: [
          DetailField(
            label: 'First Name',
            value: lead.firstName,
            icon: LucideIcons.user,
            iconColor: const Color(0xFF3B82F6),
          ),
          DetailField(
            label: 'Last Name',
            value: lead.lastName,
            icon: LucideIcons.user,
            iconColor: const Color(0xFF3B82F6),
          ),
          DetailField(
            label: 'Mobile Number',
            value: lead.phone,
            icon: LucideIcons.phone,
            iconColor: const Color(0xFF10B981),
          ),
          DetailField(
            label: 'Alt. Mobile',
            value: lead.altPhone,
            icon: LucideIcons.phone,
            iconColor: const Color(0xFF10B981),
          ),
          DetailField(
            label: 'Email',
            value: lead.email,
            span: 2,
            icon: LucideIcons.mail,
            iconColor: const Color(0xFF3B82F6),
          ),
          DetailField(
            label: 'Alt. Email',
            value: lead.altEmail,
            span: 2,
            icon: LucideIcons.mail,
            iconColor: const Color(0xFF3B82F6),
          ),
          DetailField(
            label: 'Gender',
            value: lead.gender.isEmpty ? '--' : lead.gender,
            icon: LucideIcons.users,
            iconColor: const Color(0xFFEC4899),
          ),
          DetailField(
            label: 'DOB',
            value: lead.dob.isEmpty ? '--' : lead.dob,
            icon: LucideIcons.calendar,
            iconColor: const Color(0xFFEF4444),
          ),
          DetailField(
            label: 'Marital Status',
            value: lead.maritalStatus.isEmpty ? '--' : lead.maritalStatus,
            icon: LucideIcons.heart,
            iconColor: const Color(0xFFA855F7),
          ),
          DetailField(
            label: 'Nationality',
            value: lead.nationality.isEmpty ? '--' : lead.nationality,
            icon: LucideIcons.globe,
            iconColor: const Color(0xFF6366F1),
          ),
        ],
      ),
      DetailSection(
        key: 'kyc',
        label: 'KYC Information',
        icon: LucideIcons.shieldAlert,
        color: const Color(0xFF8B5CF6),
        bgColor: const Color(0xFFF5F3FF),
        fields: [
          DetailField(
            label: 'PAN Number',
            value: lead.panNumber,
            icon: LucideIcons.creditCard,
            iconColor: const Color(0xFF8B5CF6),
          ),
          DetailField(
            label: 'Aadhaar Number',
            value: lead.aadhaarNumber,
            icon: LucideIcons.shield,
            iconColor: const Color(0xFF8B5CF6),
          ),
        ],
      ),
      DetailSection(
        key: 'property',
        label: 'Property Information',
        icon: LucideIcons.building,
        color: const Color(0xFF10B981),
        bgColor: const Color(0xFFECFDF5),
        fields: [
          DetailField(
            label: 'Project',
            value: lead.project,
            icon: LucideIcons.building,
            iconColor: const Color(0xFF10B981),
          ),
          DetailField(
            label: 'Source',
            value: lead.source,
            icon: LucideIcons.zap,
            iconColor: const Color(0xFFF59E0B),
          ),
          DetailField(
            label: 'Sub Source',
            value: lead.subSource,
            span: 2,
            icon: LucideIcons.zap,
            iconColor: const Color(0xFFF59E0B),
          ),
          DetailField(
            label: 'Budget',
            value: lead.budget,
            icon: LucideIcons.creditCard,
            iconColor: const Color(0xFF10B981),
          ),
          DetailField(
            label: 'Project Type',
            value: lead.projectType,
            icon: LucideIcons.list,
            iconColor: const Color(0xFF10B981),
          ),
          DetailField(
            label: 'Unit Type',
            value: lead.unitType,
            icon: LucideIcons.hash,
            iconColor: const Color(0xFF3B82F6),
          ),
          DetailField(
            label: 'Unit Area (Sq.Ft)',
            value: lead.unitArea,
            icon: LucideIcons.hash,
            iconColor: const Color(0xFF3B82F6),
          ),
          DetailField(
            label: 'Preferred Location',
            value: lead.preferredLocation,
            icon: LucideIcons.mapPin,
            iconColor: const Color(0xFFEF4444),
          ),
          DetailField(
            label: 'Reason for Buying',
            value: lead.reasonForBuying,
            icon: LucideIcons.info,
            iconColor: const Color(0xFFA855F7),
          ),
          DetailField(
            label: 'Purchase Timeframe',
            value: lead.purchaseTimeframe,
            icon: LucideIcons.clock,
            iconColor: const Color(0xFFF59E0B),
          ),
          DetailField(
            label: 'Expected Possession',
            value: lead.expectedPossession,
            icon: LucideIcons.calendar,
            iconColor: const Color(0xFF6366F1),
          ),
        ],
      ),
      DetailSection(
        key: 'address',
        label: 'Address Information',
        icon: LucideIcons.mapPin,
        color: const Color(0xFF06B6D4),
        bgColor: const Color(0xFFECFEFF),
        fields: [
          DetailField(
            label: 'Residential Address',
            value: lead.residentialAddress,
            span: 2,
            icon: LucideIcons.home,
            iconColor: const Color(0xFF06B6D4),
          ),
          DetailField(
            label: 'Permanent Address',
            value: _markPermanentAsResidential
                ? (lead.residentialAddress.isNotEmpty
                      ? lead.residentialAddress
                      : lead.permanentAddress)
                : lead.permanentAddress,
            span: 2,
            icon: LucideIcons.home,
            iconColor: const Color(0xFF06B6D4),
          ),
          DetailField(
            label: 'Pin Code',
            value: lead.pinCode,
            icon: LucideIcons.hash,
            iconColor: const Color(0xFF3B82F6),
          ),
          DetailField(
            label: 'City',
            value: lead.city,
            icon: LucideIcons.building,
            iconColor: const Color(0xFF10B981),
          ),
          DetailField(
            label: 'State',
            value: lead.state,
            icon: LucideIcons.map,
            iconColor: const Color(0xFF14B8A6),
          ),
          DetailField(
            label: 'Country',
            value: lead.country,
            icon: LucideIcons.globe,
            iconColor: const Color(0xFF6366F1),
          ),
        ],
      ),
      DetailSection(
        key: 'company',
        label: 'Company Information',
        icon: LucideIcons.briefcase,
        color: const Color(0xFFF59E0B),
        bgColor: const Color(0xFFFEF3C7),
        fields: [
          DetailField(
            label: 'Profession',
            value: lead.profession,
            icon: LucideIcons.briefcase,
            iconColor: const Color(0xFFF59E0B),
          ),
          DetailField(
            label: 'Industry',
            value: lead.industry,
            icon: LucideIcons.building,
            iconColor: const Color(0xFFF59E0B),
          ),
          DetailField(
            label: 'Monthly Income',
            value: lead.income,
            icon: LucideIcons.creditCard,
            iconColor: const Color(0xFF10B981),
          ),
          DetailField(
            label: 'Organization',
            value: lead.organization,
            icon: LucideIcons.building,
            iconColor: const Color(0xFF6366F1),
          ),
          DetailField(
            label: 'Designation',
            value: lead.designation,
            icon: LucideIcons.user,
            iconColor: const Color(0xFFA855F7),
          ),
          DetailField(
            label: 'Company Website',
            value: lead.companyWebsite,
            icon: LucideIcons.globe,
            iconColor: const Color(0xFF3B82F6),
          ),
          DetailField(
            label: 'Company Address',
            value: lead.companyAddress,
            span: 2,
            icon: LucideIcons.mapPin,
            iconColor: const Color(0xFFEF4444),
          ),
        ],
      ),
      DetailSection(
        key: 'additional',
        label: 'Additional Information',
        icon: LucideIcons.info,
        color: const Color(0xFF64748B),
        bgColor: const Color(0xFFF8FAFC),
        fields: [
          DetailField(
            label: 'Lead Owner',
            value: lead.leadOwner,
            icon: LucideIcons.user,
            iconColor: const Color(0xFF3B82F6),
          ),
          DetailField(
            label: 'Created By',
            value: lead.createdBy,
            icon: LucideIcons.user,
            iconColor: const Color(0xFF10B981),
          ),
          DetailField(
            label: 'Created On',
            value: lead.createdOn,
            icon: LucideIcons.calendar,
            iconColor: const Color(0xFFF59E0B),
          ),
          DetailField(
            label: 'Modified By',
            value: lead.modifiedBy,
            icon: LucideIcons.user,
            iconColor: const Color(0xFFA855F7),
          ),
          DetailField(
            label: 'Modified On',
            value: lead.modifiedOn,
            span: 2,
            icon: LucideIcons.clock,
            iconColor: const Color(0xFFEF4444),
          ),
        ],
      ),
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      itemCount: sections.length,
      itemBuilder: (context, idx) {
        /* if (idx == sections.length) {
          return Container(
            margin: const EdgeInsets.only(top: 8, bottom: 24),
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Update Details',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
          );
        } */

        final sec = sections[idx];
        final isOpen = _openSections.contains(sec.key);

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: AppTheme.cardOf(context),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  setState(() {
                    if (isOpen) {
                      _openSections.remove(sec.key);
                    } else {
                      _openSections.add(sec.key);
                    }
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: isDark ? sec.color.withAlpha(30) : sec.bgColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          sec.icon,
                          size: 14,
                          color: isDark ? sec.color.withAlpha(220) : sec.color,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          sec.label,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimaryOf(context),
                          ),
                        ),
                      ),
                      Icon(
                        isOpen
                            ? LucideIcons.chevronUp
                            : LucideIcons.chevronDown,
                        size: 16,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ],
                  ),
                ),
              ),
              if (isOpen) ...[
                Divider(
                  height: 1,
                  thickness: 1,
                  color: isDark
                      ? const Color(0xFF334155)
                      : const Color(0xFFE2E8F0),
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (sec.key == 'address') ...[
                        Row(
                          children: [
                            SizedBox(
                              width: 10,
                              height: 10,
                              child: Checkbox(
                                value: _markPermanentAsResidential,
                                onChanged: (val) {
                                  setState(() {
                                    _markPermanentAsResidential = val ?? false;
                                  });
                                },
                                activeColor: Colors.blue,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                side: BorderSide(
                                  color: Colors.grey.shade400,
                                  width: 1,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _markPermanentAsResidential =
                                      !_markPermanentAsResidential;
                                });
                              },
                              child: Text(
                                'Mark Permanent same as Residential',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: AppTheme.textSecondaryOf(context),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                      ],
                      Wrap(
                        spacing: 0,
                        runSpacing: 12,
                        children: sec.fields.map((field) {
                          final isFullWidth = field.span == 2;
                          final item = Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        if (field.icon != null) ...[
                                          Container(
                                            width: 14,
                                            height: 14,
                                            decoration: BoxDecoration(
                                              color:
                                                  (field.iconColor ??
                                                          Colors.blue)
                                                      .withAlpha(20),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            alignment: Alignment.center,
                                            child: Icon(
                                              field.icon,
                                              size: 8,
                                              color:
                                                  field.iconColor ??
                                                  Colors.blue,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                        ],

                                        Text(
                                          field.label,
                                          style: TextStyle(
                                            fontSize: 9,
                                            fontWeight: FontWeight.w500,
                                            color: isDark
                                                ? const Color(0xFF94A3B8)
                                                : const Color(0xFF64748B),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    Row(
                                      children: [
                                        SizedBox(width: 20),
                                        Text(
                                          field.value.isEmpty
                                              ? '--'
                                              : field.value,
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: AppTheme.textPrimaryOf(
                                              context,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );

                          if (isFullWidth) {
                            return SizedBox(
                              width: double.infinity,
                              child: item,
                            );
                          } else {
                            return FractionallySizedBox(
                              widthFactor: 0.5,
                              child: Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: item,
                              ),
                            );
                          }
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  // ── Helper dialog: Create Task Bottom Sheet ──
  // ignore: unused_element
  void _showAddTaskDialog() {
    final cardColor = AppTheme.cardOf(context);
    final textPrimary = AppTheme.textPrimaryOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);

    String subject = '';
    String taskType = 'Follow Up - Warm Lead';
    String owner = 'Chetan Kalambe';
    String leadName = '${widget.lead.firstName} ${widget.lead.lastName}';
    String description = '';
    String reminder = '15 minutes';
    String organiser = 'Chetan Kalambe';

    DateTime start = DateTime.now();
    DateTime end = DateTime.now().add(const Duration(days: 1));

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              decoration: BoxDecoration(
                color: AppTheme.backgroundOf(context),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: textSecondary.withAlpha(80),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Create Task',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: textPrimary,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Icon(
                            LucideIcons.x,
                            size: 20,
                            color: textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    Text(
                      'Subject *',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: textSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      onChanged: (v) => subject = v,
                      style: TextStyle(fontSize: 12, color: textPrimary),
                      decoration: InputDecoration(
                        hintText: 'Enter task subject',
                        filled: true,
                        fillColor: cardColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Task Type *',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: textSecondary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: cardColor,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: taskType,
                                    isExpanded: true,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: textPrimary,
                                    ),
                                    onChanged: (v) {
                                      if (v != null) {
                                        setModalState(() => taskType = v);
                                      }
                                    },
                                    items:
                                        [
                                              'Follow Up - Cold Lead',
                                              'Follow Up - Warm Lead',
                                              'Follow Up - Hot Lead',
                                              'Site Visit',
                                              'Document Collection',
                                              'Payment Follow Up',
                                            ]
                                            .map(
                                              (t) => DropdownMenuItem(
                                                value: t,
                                                child: Text(t),
                                              ),
                                            )
                                            .toList(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Owner *',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: textSecondary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextField(
                                controller: TextEditingController(text: owner),
                                onChanged: (v) => owner = v,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: textPrimary,
                                ),
                                decoration: InputDecoration(
                                  hintText: 'Owner name',
                                  filled: true,
                                  fillColor: cardColor,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 10,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    Text(
                      'Lead *',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: textSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: TextEditingController(text: leadName),
                      onChanged: (v) => leadName = v,
                      style: TextStyle(fontSize: 12, color: textPrimary),
                      decoration: InputDecoration(
                        hintText: 'Lead name',
                        filled: true,
                        fillColor: cardColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    Text(
                      'Schedule *',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: textSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () async {
                              final d = await showDatePicker(
                                context: context,
                                initialDate: start,
                                firstDate: DateTime(2025),
                                lastDate: DateTime(2030),
                              );
                              if (d != null) setModalState(() => start = d);
                            },
                            child: Text(
                              'Start: ${start.day}/${start.month}/${start.year}',
                              style: const TextStyle(fontSize: 11),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'To',
                          style: TextStyle(fontSize: 11, color: textSecondary),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () async {
                              final d = await showDatePicker(
                                context: context,
                                initialDate: end,
                                firstDate: DateTime(2025),
                                lastDate: DateTime(2030),
                              );
                              if (d != null) setModalState(() => end = d);
                            },
                            child: Text(
                              'End: ${end.day}/${end.month}/${end.year}',
                              style: const TextStyle(fontSize: 11),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    Text(
                      'Description',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: textSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      onChanged: (v) => description = v,
                      maxLines: 3,
                      style: TextStyle(fontSize: 12, color: textPrimary),
                      decoration: InputDecoration(
                        hintText: 'Enter task description...',
                        filled: true,
                        fillColor: cardColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.all(12),
                      ),
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Reminder',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: textSecondary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: cardColor,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: reminder,
                                    isExpanded: true,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: textPrimary,
                                    ),
                                    onChanged: (v) {
                                      if (v != null) {
                                        setModalState(() => reminder = v);
                                      }
                                    },
                                    items:
                                        [
                                              '5 minutes',
                                              '10 minutes',
                                              '15 minutes',
                                              '30 minutes',
                                              '1 hour',
                                              '2 hours',
                                            ]
                                            .map(
                                              (t) => DropdownMenuItem(
                                                value: t,
                                                child: Text(t),
                                              ),
                                            )
                                            .toList(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Organiser *',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: textSecondary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextField(
                                controller: TextEditingController(
                                  text: organiser,
                                ),
                                onChanged: (v) => organiser = v,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: textPrimary,
                                ),
                                decoration: InputDecoration(
                                  hintText: 'Organiser name',
                                  filled: true,
                                  fillColor: cardColor,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 10,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                              color: textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: () {
                            if (subject.trim().isEmpty) return;
                            final monthNames = [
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
                            final dateStr =
                                '${monthNames[start.month - 1]} ${start.day}, ${start.year}';
                            final newTask = SourcingLeadTask(
                              id: DateTime.now().millisecondsSinceEpoch
                                  .toString(),
                              type: taskType.split(' - ').first,
                              title: subject,
                              desc: description,
                              status: 'Pending',
                              dueDate: dateStr,
                              dueTime: '10:00 AM',
                              reminderDate: reminder.isNotEmpty ? dateStr : '',
                              reminderTime: reminder.isNotEmpty
                                  ? '09:45 AM'
                                  : '',
                              assignee: owner,
                              category: 'upcoming',
                            );
                            setState(() {
                              _tasksList.add(newTask);
                            });
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber.shade600,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Save',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ── Helper widget: Calendar View grid ──
  // ignore: unused_element
  Widget _buildCalendarView(bool isDark) {
    final textPrimary = AppTheme.textPrimaryOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);
    final cardColor = AppTheme.cardOf(context);
    final borderColor = AppTheme.borderOf(context).withAlpha(100);

    final year = _selectedCalendarDate.year;
    final month = _selectedCalendarDate.month;

    final monthNames = [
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

    final firstDayOfMonth = DateTime(year, month, 1);
    final totalDays = DateTime(year, month + 1, 0).day;
    final startWeekday = firstDayOfMonth.weekday % 7;

    final List<Widget> dayCells = [];

    final weekdays = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    for (var w in weekdays) {
      dayCells.add(
        Center(
          child: Text(
            w,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: textSecondary,
            ),
          ),
        ),
      );
    }

    for (int i = 0; i < startWeekday; i++) {
      dayCells.add(const SizedBox());
    }

    for (int day = 1; day <= totalDays; day++) {
      final cellDate = DateTime(year, month, day);
      final isSelected =
          cellDate.day == _selectedCalendarDate.day &&
          cellDate.month == _selectedCalendarDate.month &&
          cellDate.year == _selectedCalendarDate.year;

      final hasTasks = _tasksList.any((t) {
        final td = _parseTaskDate(t.dueDate);
        return td != null &&
            td.day == day &&
            td.month == month &&
            td.year == year;
      });

      dayCells.add(
        GestureDetector(
          onTap: () {
            setState(() {
              _selectedCalendarDate = cellDate;
            });
          },
          child: Container(
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.blue.withAlpha(40)
                  : hasTasks
                  ? Colors.amber.withAlpha(20)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              border: isSelected
                  ? Border.all(color: Colors.blue, width: 1.5)
                  : hasTasks
                  ? Border.all(color: Colors.amber.withAlpha(120), width: 1)
                  : null,
            ),
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$day',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: isSelected || hasTasks
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: isSelected
                        ? Colors.blue
                        : hasTasks
                        ? Colors.amber.shade700
                        : textPrimary,
                  ),
                ),
                if (hasTasks)
                  Container(
                    width: 3,
                    height: 3,
                    margin: const EdgeInsets.only(top: 2),
                    decoration: const BoxDecoration(
                      color: Colors.amber,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    }

    final selectedTasks = _tasksList.where((t) {
      final td = _parseTaskDate(t.dueDate);
      return td != null &&
          td.day == _selectedCalendarDate.day &&
          td.month == _selectedCalendarDate.month &&
          td.year == _selectedCalendarDate.year;
    }).toList();

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: borderColor),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => setState(
                  () => _selectedCalendarDate = DateTime(year, month - 1, 1),
                ),
                child: Icon(
                  LucideIcons.chevronLeft,
                  size: 16,
                  color: textSecondary,
                ),
              ),
              Text(
                '${monthNames[month - 1]} $year',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
              ),
              GestureDetector(
                onTap: () => setState(
                  () => _selectedCalendarDate = DateTime(year, month + 1, 1),
                ),
                child: Icon(
                  LucideIcons.chevronRight,
                  size: 16,
                  color: textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: borderColor),
          ),
          child: GridView.count(
            crossAxisCount: 7,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: dayCells,
          ),
        ),
        const SizedBox(height: 16),

        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Tasks for ${monthNames[month - 1]} ${_selectedCalendarDate.day}, $year',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: textSecondary,
            ),
          ),
        ),
        const SizedBox(height: 8),

        if (selectedTasks.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: borderColor),
            ),
            child: Center(
              child: Text(
                'No tasks scheduled for this day.',
                style: TextStyle(fontSize: 10, color: textSecondary),
              ),
            ),
          )
        else
          ...selectedTasks.map((t) => _buildTaskItem(t, isDark)),
      ],
    );
  }

  // ── Helper widget: Single Task Card Item ──
  Widget _buildTaskItem(SourcingLeadTask task, bool isDark) {
    final cardColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary = AppTheme.textPrimaryOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);
    final borderColor = AppTheme.borderOf(context).withAlpha(100);

    final isDone = task.status.toLowerCase() == 'done';
    final isOverdue = task.category.toLowerCase() == 'overdue';

    Color themeColor = Colors.amber; //Colors.blue;
    if (isDone) themeColor = Colors.green;
    if (isOverdue) themeColor = Colors.red;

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
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 3, color: themeColor),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white12
                                : Colors.grey.withAlpha(15),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            task.type,
                            style: TextStyle(
                              color: textSecondary,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: themeColor.withAlpha(20),
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: themeColor.withAlpha(60)),
                          ),
                          child: Text(
                            task.status,
                            style: TextStyle(
                              color: themeColor,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    Text(
                      task.title,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                      ),
                    ),
                    if (task.desc.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        task.desc,
                        style: TextStyle(fontSize: 12, color: textSecondary),
                      ),
                    ],
                    const SizedBox(height: 10),
                    Divider(height: 1, color: borderColor.withAlpha(40)),
                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Icon(LucideIcons.calendar, size: 10, color: themeColor),
                        const SizedBox(width: 6),
                        Text(
                          task.dueDate,
                          style: TextStyle(fontSize: 9, color: textSecondary),
                        ),
                        const SizedBox(width: 14),
                        Icon(LucideIcons.clock, size: 10, color: themeColor),
                        const SizedBox(width: 6),
                        Text(
                          task.dueTime,
                          style: TextStyle(fontSize: 9, color: textSecondary),
                        ),
                        const SizedBox(width: 14),
                        Icon(
                          LucideIcons.userCircle,
                          size: 10,
                          color: Colors.purple.shade300,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          task.assignee,
                          style: TextStyle(
                            fontSize: 9,
                            color: textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),

                    if (task.reminderDate.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            LucideIcons.bell,
                            size: 10,
                            color: Colors.orange,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Reminder: ${task.reminderDate}, ${task.reminderTime}',
                            style: const TextStyle(
                              fontSize: 9,
                              color: Colors.orange,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Helper widget: Grouped Task Section list ──
  Widget _buildTaskSection(
    String label,
    int count,
    List<SourcingLeadTask> tasks,
    String status,
    bool isDark,
  ) {
    final cardColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary = AppTheme.textPrimaryOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);
    final borderColor = AppTheme.borderOf(context).withAlpha(100);

    Color themeColor = Colors.amber;
    // Colors.blue;
    IconData sectionIcon = LucideIcons.timer;
    if (status == 'overdue') {
      themeColor = Colors.red;
      sectionIcon = LucideIcons.alertCircle;
    } else if (status == 'completed') {
      themeColor = Colors.green;
      sectionIcon = LucideIcons.checkCircle;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(sectionIcon, size: 16, color: themeColor),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: textPrimary,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: themeColor.withAlpha(20),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                '$count',
                style: TextStyle(
                  color: themeColor,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (tasks.isEmpty)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: cardColor.withAlpha(50),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: borderColor.withAlpha(50)),
            ),
            child: Center(
              child: Text(
                'No $label tasks',
                style: TextStyle(fontSize: 10, color: textSecondary),
              ),
            ),
          )
        else
          Column(
            children: tasks.map((t) => _buildTaskItem(t, isDark)).toList(),
          ),
        const SizedBox(height: 8),
      ],
    );
  }

  // ── Tab 3: Tasks Tab ──
  Widget _buildTasksTab(SourcingLeadModel lead, bool isDark) {
    final textPrimary = AppTheme.textPrimaryOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);
    final isList = _tasksView == 'list';

    final overdue = _tasksList
        .where((t) => t.category.toLowerCase() == 'overdue')
        .toList();
    final upcoming = _tasksList
        .where((t) => t.category.toLowerCase() == 'upcoming')
        .toList();
    final completed = _tasksList
        .where((t) => t.category.toLowerCase() == 'completed')
        .toList();

    return Stack(
      children: [
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: Colors.amber.withAlpha(20),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Center(
                          child: Icon(
                            LucideIcons.listTodo,
                            size: 14,
                            color: Colors.amber,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Tasks',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: textPrimary,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white12
                              : Colors.grey.withAlpha(20),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${_tasksList.length}',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  /*  GestureDetector(
                    onTap: _showAddTaskDialog,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.amber.withAlpha(20),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.amber.withAlpha(60)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(LucideIcons.plus, size: 12, color: Colors.amber),
                          SizedBox(width: 4),
                          Text(
                            'Add Task',
                            style: TextStyle(fontSize: 10, color: Colors.amber, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                */
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF0F172A)
                      : Colors.grey.withAlpha(15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _tasksView = 'list'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          decoration: BoxDecoration(
                            color: isList
                                ? (isDark
                                      ? const Color(0xFF1E293B)
                                      : Colors.white)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(6),
                            boxShadow: isList
                                ? [
                                    BoxShadow(
                                      color: Colors.black.withAlpha(20),
                                      blurRadius: 2,
                                    ),
                                  ]
                                : null,
                          ),
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                LucideIcons.layoutList,
                                size: 12,
                                color: isList ? Colors.blue : textSecondary,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'List',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: isList ? Colors.blue : textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _tasksView = 'calendar'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          decoration: BoxDecoration(
                            color: !isList
                                ? (isDark
                                      ? const Color(0xFF1E293B)
                                      : Colors.white)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(6),
                            boxShadow: !isList
                                ? [
                                    BoxShadow(
                                      color: Colors.black.withAlpha(20),
                                      blurRadius: 2,
                                    ),
                                  ]
                                : null,
                          ),
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                LucideIcons.calendarDays,
                                size: 12,
                                color: !isList ? Colors.blue : textSecondary,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Calendar',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: !isList ? Colors.blue : textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: isList
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTaskSection(
                          'Overdue',
                          overdue.length,
                          overdue,
                          'overdue',
                          isDark,
                        ),
                        _buildTaskSection(
                          'Upcoming',
                          upcoming.length,
                          upcoming,
                          'upcoming',
                          isDark,
                        ),
                        _buildTaskSection(
                          'Completed',
                          completed.length,
                          completed,
                          'completed',
                          isDark,
                        ),
                      ],
                    )
                  : SourcingLeadTasksCalendar(tasks: _tasksList),
            ),
          ],
        ),

        /*         Positioned(
          bottom: 16,
          right: 16,
          child: FloatingActionButton(
            onPressed: _showAddTaskDialog,
            backgroundColor: Colors.amber.shade600,
            mini: true,
            child: const Icon(LucideIcons.plus, color: Colors.white),
          ),
        ), */
      ],
    );
  }

  // ── Helper dialog: Create Note Bottom Sheet ──
  // ignore: unused_element
  void _showAddNoteDialog() {
    final textPrimary = AppTheme.textPrimaryOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);
    final cardColor = AppTheme.cardOf(context);

    String priority = 'MEDIUM';
    String title = '';
    String text = '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              decoration: BoxDecoration(
                color: AppTheme.backgroundOf(context),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: textSecondary.withAlpha(80),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Add Note',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: textPrimary,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Icon(
                          LucideIcons.x,
                          size: 20,
                          color: textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  Text(
                    'Priority Type *',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildPriorityRadio(
                        'HIGH',
                        'High',
                        Colors.red,
                        priority,
                        (v) => setModalState(() => priority = v),
                      ),
                      const SizedBox(width: 16),
                      _buildPriorityRadio(
                        'MEDIUM',
                        'Medium',
                        Colors.amber,
                        priority,
                        (v) => setModalState(() => priority = v),
                      ),
                      const SizedBox(width: 16),
                      _buildPriorityRadio(
                        'LOW',
                        'Low',
                        Colors.blue,
                        priority,
                        (v) => setModalState(() => priority = v),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  Text(
                    'Title (Optional)',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    onChanged: (v) => title = v,
                    style: TextStyle(fontSize: 12, color: textPrimary),
                    decoration: InputDecoration(
                      hintText: 'Enter note title',
                      filled: true,
                      fillColor: cardColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  Text(
                    'Description *',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    onChanged: (v) => text = v,
                    maxLines: 4,
                    style: TextStyle(fontSize: 12, color: textPrimary),
                    decoration: InputDecoration(
                      hintText: 'Write your note here...',
                      filled: true,
                      fillColor: cardColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.all(12),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: () {
                        if (text.trim().isEmpty) return;
                        final now = DateTime.now();
                        final amPm = now.hour >= 12 ? 'PM' : 'AM';
                        final hr = now.hour > 12
                            ? now.hour - 12
                            : (now.hour == 0 ? 12 : now.hour);
                        final min = now.minute.toString().padLeft(2, '0');
                        final timeStr =
                            '${hr.toString().padLeft(2, '0')}:$min $amPm';
                        final dateStr =
                            '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';

                        final newNote = SourcingLeadNote(
                          id: DateTime.now().millisecondsSinceEpoch.toString(),
                          title: title,
                          text: text,
                          priority: priority,
                          by: 'You',
                          date: dateStr,
                          time: timeStr,
                        );
                        setState(() {
                          _notesList.add(newNote);
                        });
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple.shade600,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(LucideIcons.plus, size: 14),
                          SizedBox(width: 4),
                          Text(
                            'Save',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildPriorityRadio(
    String value,
    String label,
    Color color,
    String groupValue,
    ValueChanged<String> onChanged,
  ) {
    final isSelected = value == groupValue;
    return GestureDetector(
      onTap: () => onChanged(value),
      child: Row(
        children: [
          Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? Colors.purple : Colors.grey,
                width: 1.5,
              ),
            ),
            padding: const EdgeInsets.all(2.5),
            child: isSelected
                ? Container(
                    decoration: const BoxDecoration(
                      color: Colors.purple,
                      shape: BoxShape.circle,
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 11)),
        ],
      ),
    );
  }

  // ── Tab 4: Notes Tab ──
  Widget _buildNotesTab(SourcingLeadModel lead, bool isDark) {
    final cardColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary = AppTheme.textPrimaryOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);
    final borderColor = AppTheme.borderOf(context).withAlpha(100);

    return Stack(
      children: [
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: Colors.purple.withAlpha(20),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Center(
                          child: Icon(
                            LucideIcons.fileText,
                            size: 14,
                            color: Colors.purple,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Notes',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: textPrimary,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white12
                              : Colors.grey.withAlpha(20),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${_notesList.length}',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  /*                   GestureDetector(
                    onTap: _showAddNoteDialog,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.purple.withAlpha(20),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.purple.withAlpha(60)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(
                            LucideIcons.plus,
                            size: 12,
                            color: Colors.purple,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Add Note',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.purple,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ), */
                ],
              ),
            ),

            _notesList.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            LucideIcons.stickyNote,
                            size: 36,
                            color: textSecondary.withAlpha(80),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'No notes created yet.',
                            style: TextStyle(
                              fontSize: 12,
                              color: textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    itemCount: _notesList.length,
                    itemBuilder: (context, idx) {
                      final note = _notesList[idx];
                      final isEditing = _editingNoteId == note.id;

                      Color priorityColor = Colors.blue;
                      if (note.priority == 'HIGH') priorityColor = Colors.red;
                      if (note.priority == 'MEDIUM') {
                        priorityColor = Colors.amber;
                      }

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: borderColor),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(isDark ? 30 : 10),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 4,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      priorityColor.withAlpha(150),
                                      priorityColor,
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: isEditing
                                    ? Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          TextField(
                                            controller:
                                                _noteEditTitleController,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: textPrimary,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            decoration: InputDecoration(
                                              hintText: 'Title (optional)',
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              contentPadding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 6,
                                                  ),
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          TextField(
                                            controller: _noteEditTextController,
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: textSecondary,
                                            ),
                                            maxLines: 3,
                                            decoration: InputDecoration(
                                              hintText: 'Note details...',
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              contentPadding:
                                                  const EdgeInsets.all(10),
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              Text(
                                                'Priority: ',
                                                style: TextStyle(
                                                  fontSize: 9,
                                                  color: textSecondary,
                                                ),
                                              ),
                                              const SizedBox(width: 4),
                                              _buildEditPriorityButton(
                                                'HIGH',
                                                Colors.red,
                                                () => setState(
                                                  () => _noteEditPriority =
                                                      'HIGH',
                                                ),
                                              ),
                                              const SizedBox(width: 4),
                                              _buildEditPriorityButton(
                                                'MEDIUM',
                                                Colors.amber,
                                                () => setState(
                                                  () => _noteEditPriority =
                                                      'MEDIUM',
                                                ),
                                              ),
                                              const SizedBox(width: 4),
                                              _buildEditPriorityButton(
                                                'LOW',
                                                Colors.blue,
                                                () => setState(
                                                  () =>
                                                      _noteEditPriority = 'LOW',
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              ElevatedButton(
                                                onPressed: () {
                                                  if (_noteEditTextController
                                                      .text
                                                      .trim()
                                                      .isEmpty) {
                                                    return;
                                                  }
                                                  setState(() {
                                                    final updatedNote =
                                                        SourcingLeadNote(
                                                          id: note.id,
                                                          title:
                                                              _noteEditTitleController
                                                                  .text,
                                                          text:
                                                              _noteEditTextController
                                                                  .text,
                                                          priority:
                                                              _noteEditPriority,
                                                          by: note.by,
                                                          date: note.date,
                                                          time: note.time,
                                                        );
                                                    _notesList[idx] =
                                                        updatedNote;
                                                    _editingNoteId = null;
                                                  });
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      Colors.green.shade600,
                                                  foregroundColor: Colors.white,
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 12,
                                                        vertical: 6,
                                                      ),
                                                  minimumSize: Size.zero,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          6,
                                                        ),
                                                  ),
                                                ),
                                                child: Row(
                                                  children: const [
                                                    Icon(
                                                      LucideIcons.check,
                                                      size: 10,
                                                    ),
                                                    SizedBox(width: 4),
                                                    Text(
                                                      'Save',
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              TextButton(
                                                onPressed: () => setState(
                                                  () => _editingNoteId = null,
                                                ),
                                                style: TextButton.styleFrom(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 12,
                                                        vertical: 6,
                                                      ),
                                                  minimumSize: Size.zero,
                                                ),
                                                child: Text(
                                                  'Cancel',
                                                  style: TextStyle(
                                                    color: textSecondary,
                                                    fontSize: 10,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      )
                                    : Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: note.title.isNotEmpty
                                                    ? Text(
                                                        note.title,
                                                        style: TextStyle(
                                                          fontSize: 13,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: textPrimary,
                                                        ),
                                                      )
                                                    : const SizedBox(),
                                              ),
                                              /*                                               Row(
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      setState(() {
                                                        _editingNoteId =
                                                            note.id;
                                                        _noteEditTitleController
                                                                .text =
                                                            note.title;
                                                        _noteEditTextController
                                                                .text =
                                                            note.text;
                                                        _noteEditPriority =
                                                            note.priority;
                                                      });
                                                    },
                                                    child: Icon(
                                                      LucideIcons.edit2,
                                                      size: 14,
                                                      color:
                                                          Colors.blue.shade600,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 12),
                                                  GestureDetector(
                                                    onTap: () => setState(
                                                      () => _notesList.removeAt(
                                                        idx,
                                                      ),
                                                    ),
                                                    child: const Icon(
                                                      LucideIcons.trash2,
                                                      size: 14,
                                                      color: Colors.redAccent,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                             */
                                            ],
                                          ),
                                          if (note.title.isNotEmpty)
                                            const SizedBox(height: 8),
                                          Text(
                                            note.text,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: textSecondary,
                                              height: 1.4,
                                            ),
                                          ),
                                        ],
                                      ),
                              ),
                              if (!isEditing) ...[
                                Divider(
                                  height: 1,
                                  color: borderColor.withAlpha(50),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 10,
                                  ),
                                  color: isDark
                                      ? Colors.white.withAlpha(5)
                                      : Colors.grey.withAlpha(10),
                                  child: Row(
                                    children: [
                                      Icon(
                                        LucideIcons.userCircle,
                                        size: 10,
                                        color: Colors.purple.shade300,
                                      ),
                                      const SizedBox(width: 4),
                                      Flexible(
                                        child: Text(
                                          note.by,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 9,
                                            color: textSecondary,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Icon(
                                        LucideIcons.calendar,
                                        size: 10,
                                        color: Colors.blue.shade300,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        note.date,
                                        style: TextStyle(
                                          fontSize: 9,
                                          color: textSecondary,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Icon(
                                        LucideIcons.clock,
                                        size: 10,
                                        color: Colors.amber.shade400,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        note.time,
                                        style: TextStyle(
                                          fontSize: 9,
                                          color: textSecondary,
                                        ),
                                      ),
                                      const Spacer(),
                                      Container(
                                        width: 7,
                                        height: 7,
                                        decoration: BoxDecoration(
                                          color: priorityColor,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        note.priority,
                                        style: TextStyle(
                                          color: priorityColor,
                                          fontSize: 9,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ],
        ),

        /*         Positioned(
          bottom: 16,
          right: 16,
          child: FloatingActionButton(
            onPressed: _showAddNoteDialog,
            backgroundColor: Colors.purple.shade600,
            mini: true,
            child: const Icon(LucideIcons.plus, color: Colors.white),
          ),
        ), */
      ],
    );
  }

  Widget _buildEditPriorityButton(
    String value,
    Color color,
    VoidCallback onTap,
  ) {
    final isSelected = _noteEditPriority == value;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? color.withAlpha(20) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.grey.withAlpha(50),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 8,
                color: isSelected ? color : AppTheme.textSecondaryOf(context),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Helper dialog: Upload Document Bottom Sheet ──
  // ignore: unused_element
  void _showUploadDocDialog() {
    final textPrimary = AppTheme.textPrimaryOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);
    final cardColor = AppTheme.cardOf(context);

    String docName = 'Identity_Proof_Doc.pdf';
    String category = 'Legal Documents';
    String description = '';
    String docType = 'pdf';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              decoration: BoxDecoration(
                color: AppTheme.backgroundOf(context),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: textSecondary.withAlpha(80),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Upload Documents',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: textPrimary,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Icon(
                          LucideIcons.x,
                          size: 20,
                          color: textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  Text(
                    'Upload File *',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.blue.shade300,
                        style: BorderStyle.solid,
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          LucideIcons.image,
                          size: 32,
                          color: textSecondary.withAlpha(100),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Drag and drop files here',
                          style: TextStyle(fontSize: 11, color: textSecondary),
                        ),
                        const SizedBox(height: 8),
                        GestureDetector(
                          onTap: () {
                            setModalState(() {
                              docName = 'Govt_Aadhaar_Scan.png';
                              docType = 'image';
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Govt_Aadhaar_Scan.png selected!',
                                ),
                              ),
                            );
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(
                                LucideIcons.upload,
                                size: 12,
                                color: Colors.blue,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Browse File',
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (docName.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.blue.withAlpha(15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              docName,
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  Text(
                    'Document Category *',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: category,
                        isExpanded: true,
                        style: TextStyle(fontSize: 12, color: textPrimary),
                        onChanged: (v) {
                          if (v != null) setModalState(() => category = v);
                        },
                        items:
                            [
                                  'Legal Documents',
                                  'Financial Documents',
                                  'Property Documents',
                                  'Identity Proof',
                                  'Other',
                                ]
                                .map(
                                  (t) => DropdownMenuItem(
                                    value: t,
                                    child: Text(t),
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  Text(
                    'Description (Optional)',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    onChanged: (v) => description = v,
                    maxLines: 2,
                    style: TextStyle(fontSize: 12, color: textPrimary),
                    decoration: InputDecoration(
                      hintText: 'Enter document description...',
                      filled: true,
                      fillColor: cardColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.all(10),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: () {
                        if (docName.isEmpty) return;
                        final now = DateTime.now();
                        final monthNames = [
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
                        final amPm = now.hour >= 12 ? 'PM' : 'AM';
                        final hr = now.hour > 12
                            ? now.hour - 12
                            : (now.hour == 0 ? 12 : now.hour);
                        final min = now.minute.toString().padLeft(2, '0');

                        final newDoc = SourcingLeadDoc(
                          id: DateTime.now().millisecondsSinceEpoch.toString(),
                          name: docName,
                          type: docType,
                          category: category,
                          description: description,
                          size: '850 KB',
                          uploadedBy: 'You',
                          date:
                              '${now.day} ${monthNames[now.month - 1]} ${now.year}, ${hr.toString().padLeft(2, '0')}:$min $amPm',
                        );
                        setState(() {
                          _docsList.add(newDoc);
                        });
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF059669),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Upload',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ── Tab 5: Documents Tab ──
  Widget _buildDocsTab(SourcingLeadModel lead, bool isDark) {
    final cardColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary = AppTheme.textPrimaryOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);
    final borderColor = AppTheme.borderOf(context).withAlpha(100);

    return Stack(
      children: [
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: AppTheme.emerald500.withAlpha(20),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Center(
                          child: Icon(
                            LucideIcons.fileUp,
                            size: 14,
                            color: AppTheme.emerald500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Documents',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: textPrimary,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white12
                              : Colors.grey.withAlpha(20),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${_docsList.length}',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  /*                   GestureDetector(
                    onTap: _showUploadDocDialog,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.emerald500.withAlpha(20),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: AppTheme.emerald500.withAlpha(60),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(
                            LucideIcons.upload,
                            size: 12,
                            color: AppTheme.emerald500,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Upload Doc',
                            style: TextStyle(
                              fontSize: 10,
                              color: AppTheme.emerald500,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                */
                ],
              ),
            ),

            _docsList.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            LucideIcons.paperclip,
                            size: 36,
                            color: textSecondary.withAlpha(80),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'No documents uploaded yet.',
                            style: TextStyle(
                              fontSize: 12,
                              color: textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    itemCount: _docsList.length,
                    itemBuilder: (context, idx) {
                      final doc = _docsList[idx];
                      final isPdf = doc.type.toLowerCase() == 'pdf';
                      final typeLabel = isPdf ? 'PDF' : 'PNG';

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: borderColor),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(isDark ? 30 : 10),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(
                                16,
                                16,
                                16,
                                10,
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    '${idx + 1}',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontFamily: 'monospace',
                                      color: textSecondary,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: isPdf
                                          ? Colors.red.withAlpha(20)
                                          : Colors.blue.withAlpha(20),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    alignment: Alignment.center,
                                    child: Icon(
                                      isPdf
                                          ? LucideIcons.fileText
                                          : LucideIcons.image,
                                      color: isPdf ? Colors.red : Colors.blue,
                                      size: 16,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      doc.name,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: textPrimary,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? Colors.white10
                                          : Colors.grey.withAlpha(15),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      typeLabel,
                                      style: TextStyle(
                                        color: textSecondary,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.only(
                                left: 58,
                                right: 16,
                                bottom: 12,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (doc.category.isNotEmpty) ...[
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.blue.withAlpha(15),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: Colors.blue.withAlpha(30),
                                        ),
                                      ),
                                      child: Text(
                                        doc.category,
                                        style: const TextStyle(
                                          color: Colors.blue,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                  ],
                                  if (doc.description.isNotEmpty)
                                    Text(
                                      doc.description,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: textSecondary,
                                        height: 1.3,
                                      ),
                                    ),
                                ],
                              ),
                            ),

                            Divider(
                              height: 1,
                              color: borderColor.withAlpha(50),
                            ),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),
                              color: isDark
                                  ? Colors.white.withAlpha(5)
                                  : Colors.grey.withAlpha(10),
                              child: Row(
                                children: [
                                  Icon(
                                    LucideIcons.userCircle,
                                    size: 10,
                                    color: Colors.purple.shade300,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    doc.uploadedBy,
                                    style: TextStyle(
                                      fontSize: 9,
                                      color: textSecondary,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Icon(
                                    LucideIcons.calendar,
                                    size: 10,
                                    color: Colors.blue.shade300,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    doc.date,
                                    style: TextStyle(
                                      fontSize: 9,
                                      color: textSecondary,
                                    ),
                                  ),
                                  const Spacer(),
                                  Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Viewing ${doc.name}...',
                                              ),
                                            ),
                                          );
                                        },
                                        child: Icon(
                                          LucideIcons.eye,
                                          size: 14,
                                          color: Colors.green.shade600,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      GestureDetector(
                                        onTap: () {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Downloading ${doc.name}...',
                                              ),
                                            ),
                                          );
                                        },
                                        child: Icon(
                                          LucideIcons.download,
                                          size: 14,
                                          color: Colors.blue.shade600,
                                        ),
                                      ),
                                      //aconst SizedBox(width: 12),
                                      /* GestureDetector(
                                        onTap: () => setState(
                                          () => _docsList.removeAt(idx),
                                        ),
                                        child: const Icon(
                                          LucideIcons.trash2,
                                          size: 14,
                                          color: Colors.redAccent,
                                        ),
                                      ), */
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ],
        ),

        /* Positioned(
          bottom: 16,
          right: 16,
          child: FloatingActionButton(
            onPressed: _showUploadDocDialog,
            backgroundColor: const Color(0xFF059669),
            mini: true,
            child: const Icon(LucideIcons.plus, color: Colors.white),
          ),
        ), */
      ],
    );
  }
}

// ── Generic Empty State Widget ──
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;

  const EmptyState({super.key, required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: const Color(0xFF94A3B8).withAlpha(100)),
            const SizedBox(height: 12),
            Text(
              message,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF94A3B8),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Detail Models for Custom Accordion ──
class DetailField {
  final String label;
  final String value;
  final int span;
  final IconData? icon;
  final Color? iconColor;

  const DetailField({
    required this.label,
    required this.value,
    this.span = 1,
    this.icon,
    this.iconColor,
  });
}

class DetailSection {
  final String key;
  final String label;
  final IconData icon;
  final Color color;
  final Color bgColor;
  final List<DetailField> fields;

  const DetailSection({
    required this.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.bgColor,
    required this.fields,
  });
}

// ── Stage Badge Theme Helper ──
class _StageTheme {
  final Color bg;
  final Color border;
  final Color text;

  const _StageTheme({
    required this.bg,
    required this.border,
    required this.text,
  });
}

_StageTheme _getStageTheme(String stage, bool isDark) {
  final cleanStage = stage.toLowerCase().trim();
  if (isDark) {
    switch (cleanStage) {
      case 'hot':
        return _StageTheme(
          bg: const Color(0xFFE11D48).withAlpha(20),
          border: const Color(0xFFE11D48).withAlpha(80),
          text: const Color(0xFFFDA4AF),
        );
      case 'warm':
      case 'prospect':
        return _StageTheme(
          bg: const Color(0xFFD97706).withAlpha(20),
          border: const Color(0xFFD97706).withAlpha(80),
          text: const Color(0xFFFDE68A),
        );
      case 'cold':
        return _StageTheme(
          bg: const Color(0xFF2563EB).withAlpha(20),
          border: const Color(0xFF2563EB).withAlpha(80),
          text: const Color(0xFF93C5FD),
        );
      case 'fresh':
        return _StageTheme(
          bg: const Color(0xFF059669).withAlpha(20),
          border: const Color(0xFF059669).withAlpha(80),
          text: const Color(0xFF6EE7B7),
        );
      default:
        return _StageTheme(
          bg: const Color(0xFF4B5563).withAlpha(20),
          border: const Color(0xFF4B5563).withAlpha(80),
          text: const Color(0xFFD1D5DB),
        );
    }
  } else {
    switch (cleanStage) {
      case 'hot':
        return const _StageTheme(
          bg: Color(0xFFFFF1F2),
          border: Color(0xFFFECDD3),
          text: Color(0xFFE11D48),
        );
      case 'warm':
      case 'prospect':
        return const _StageTheme(
          bg: Color(0xFFFEF3C7),
          border: Color(0xFFFDE68A),
          text: Color(0xFFD97706),
        );
      case 'cold':
        return const _StageTheme(
          bg: Color(0xFFEFF6FF),
          border: Color(0xFFDBEAFE),
          text: Color(0xFF2563EB),
        );
      case 'fresh':
        return const _StageTheme(
          bg: Color(0xFFECFDF5),
          border: Color(0xFFA7F3D0),
          text: Color(0xFF059669),
        );
      default:
        return const _StageTheme(
          bg: Color(0xFFF3F4F6),
          border: Color(0xFFE5E7EB),
          text: Color(0xFF4B5563),
        );
    }
  }
}
