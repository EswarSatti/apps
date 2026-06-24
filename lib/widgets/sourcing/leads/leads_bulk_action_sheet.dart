import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../theme/app_theme.dart';
import '../../../models/sourcing/sourcing_entities.dart';
import '../../dropdown/single_select_user_dropdown.dart';
import '../../dropdown/custom_single_select_dropdown.dart';
import '../../input/filter_commons.dart';

enum LeadsBulkActionType {
  changeProject,
  changeOwner,
  assignTo,
  changeSource,
  email,
  sms,
  whatsApp,
  addActivity,
  addTask,
  clone,
  delete,
}

class LeadsBulkActionSheet extends StatefulWidget {
  final LeadsBulkActionType actionType;
  final List<SourcingLeadModel> leads;
  final ValueChanged<Map<String, dynamic>> onSubmit;

  const LeadsBulkActionSheet({
    super.key,
    required this.actionType,
    required this.leads,
    required this.onSubmit,
  });

  static void show(
    BuildContext context, {
    required LeadsBulkActionType actionType,
    required List<SourcingLeadModel> leads,
    required ValueChanged<Map<String, dynamic>> onSubmit,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => LeadsBulkActionSheet(
        actionType: actionType,
        leads: leads,
        onSubmit: onSubmit,
      ),
    );
  }

  @override
  State<LeadsBulkActionSheet> createState() => _LeadsBulkActionSheetState();
}

class _LeadsBulkActionSheetState extends State<LeadsBulkActionSheet> {
  // Common states
  final List<String> _excludedLeadIds = [];
  final TextEditingController _reasonController = TextEditingController();

  // Excluded projects and owners
  final List<String> _excludedProjects = [];
  final List<String> _excludedOwners = [];

  // Change Project
  String? _selectedProject;

  // Change Owner
  DropdownUser? _selectedOwner;

  // Assign To (Sales)
  final List<String> _selectedSalesUsers = [];
  bool _shareEqually = false;

  // Change Source
  String? _selectedSource;
  String? _selectedSubSource;

  // Email
  final TextEditingController _emailSubjectController = TextEditingController();
  final TextEditingController _emailMessageController = TextEditingController();
  final List<String> _attachments = [];

  // SMS & WhatsApp
  String? _selectedTemplate;
  final TextEditingController _smsMessageController = TextEditingController();

  // Add Activity
  String? _selectedActivityType;
  String? _selectedActivityReason;
  final TextEditingController _activityDescController = TextEditingController();

  // Add Task
  final TextEditingController _taskSubjectController = TextEditingController();
  String? _selectedTaskType;
  DropdownUser? _taskAssignee;
  DateTime? _taskDueDate;
  TimeOfDay? _taskDueTime;
  String _taskReminder = "No reminder";
  final TextEditingController _taskDescController = TextEditingController();

  // Clone
  String? _cloneProject = "📌 Same as original";
  String _cloneStage = "Fresh Lead";
  String _cloneOwnerOpt = "Same as Original";

  // Search lead names in chip list
  String _searchLeadsQuery = "";
  bool _isLeadListExpanded = false;

  // Pre-configured Mock Data matching React side
  final List<Map<String, dynamic>> _projects = [
    {
      "value": "vp",
      "label": "Vishwajeet Paradise",
      "city": "Pune",
      "initials": "VP",
      "color": Colors.blue,
    },
    {
      "value": "ve",
      "label": "Vishwajeet Empire",
      "city": "Pune",
      "initials": "VE",
      "color": Colors.purple,
    },
    {
      "value": "vpr",
      "label": "Vishwajeet Precious",
      "city": "Mumbai",
      "initials": "VP",
      "color": Colors.orange,
    },
    {
      "value": "vh",
      "label": "Vishwajeet Heights",
      "city": "Pune",
      "initials": "VH",
      "color": const Color(0xFF10B981),
    }, // Emerald
    {
      "value": "vm",
      "label": "Vishwajeet Myspace",
      "city": "Nashik",
      "initials": "VM",
      "color": const Color(0xFFF43F5E),
    }, // Rose
    {
      "value": "gbk",
      "label": "GBK Group",
      "city": "Pune",
      "initials": "GG",
      "color": Colors.indigo,
    },
  ];

  final List<DropdownUser> _owners = [
    const DropdownUser(
      value: "u1",
      name: "Sneha Koli",
      role: "Sales Manager",
      initials: "SK",
      color: Colors.blue,
    ),
    const DropdownUser(
      value: "u2",
      name: "Aachal Patil",
      role: "Sr. Sales Executive",
      initials: "AP",
      color: Colors.green,
    ),
    const DropdownUser(
      value: "u3",
      name: "Kasturi Mala",
      role: "Team Lead",
      initials: "KM",
      color: Colors.purple,
    ),
    const DropdownUser(
      value: "u4",
      name: "Harshala Kolhe",
      role: "BD Manager",
      initials: "HK",
      color: Colors.orange,
    ),
    const DropdownUser(
      value: "u5",
      name: "Priya Sharma",
      role: "Executive",
      initials: "PS",
      color: Colors.red,
    ),
    const DropdownUser(
      value: "u6",
      name: "Neha Joshi",
      role: "Sr. Executive",
      initials: "NJ",
      color: Colors.pink,
    ),
  ];

  final List<DropdownUser> _salesUsers = [
    const DropdownUser(
      value: "s1",
      name: "Rohit Verma",
      role: "Sales Executive",
      initials: "RV",
      color: Colors.blue,
    ),
    const DropdownUser(
      value: "s2",
      name: "Anjali Singh",
      role: "Sales Manager",
      initials: "AS",
      color: Colors.green,
    ),
    const DropdownUser(
      value: "s3",
      name: "Vikram Patel",
      role: "BD Associate",
      initials: "VP",
      color: Colors.orange,
    ),
    const DropdownUser(
      value: "s4",
      name: "Shruti Rao",
      role: "Relationship Mgr",
      initials: "SR",
      color: Colors.purple,
    ),
    const DropdownUser(
      value: "s5",
      name: "Ankit Mishra",
      role: "Sales Specialist",
      initials: "AM",
      color: Colors.cyan,
    ),
  ];

  final List<String> _sources = [
    "Website",
    "SMS Campaign",
    "Meta",
    "Hoarding",
    "Referrals",
    "Walk-in",
    "Direct Call",
  ];
  final Map<String, List<String>> _subSources = {
    "Website": ["GBK Group", "Paradise", "Landing Page"],
    "SMS Campaign": ["SMS Campaign", "Promo SMS"],
    "Meta": ["Facebook", "Instagram"],
    "Hoarding": ["Forest Naka", "Self Hoarding - Near Mall"],
    "Referrals": ["Existing Customer", "Partner"],
    "Walk-in": ["Site Office", "Sales Gallery"],
    "Direct Call": ["Inbound", "Outbound"],
  };

  final List<String> _activityTypes = [
    "Call",
    "Email",
    "Meeting",
    "Site Visit",
    "Follow-up",
    "Note",
  ];
  final List<String> _activityReasons = [
    "Connected",
    "Not reachable",
    "Interested",
    "Not interested",
    "Callback requested",
  ];
  final List<String> _taskTypes = [
    "Call",
    "Site Visit",
    "Document Collection",
    "Follow-up",
    "Demo",
  ];
  final List<String> _reminderOptions = [
    "No reminder",
    "5 min before",
    "15 min before",
    "30 min before",
    "1 hour before",
    "1 day before",
  ];
  final List<String> _templates = [
    "Welcome Template",
    "Site Visit Invitation",
    "Booking Confirmation",
    "Payment Reminder",
  ];
  final List<String> _leadStages = [
    "Fresh Lead",
    "Hot",
    "Warm",
    "Cold",
    "Prospect",
    "Dead",
  ];

  @override
  void dispose() {
    _reasonController.dispose();
    _emailSubjectController.dispose();
    _emailMessageController.dispose();
    _smsMessageController.dispose();
    _activityDescController.dispose();
    _taskSubjectController.dispose();
    _taskDescController.dispose();
    super.dispose();
  }

  // Verification Helper
  bool get _isValid {
    final effectiveCount = widget.leads.length - _excludedLeadIds.length;
    if (effectiveCount <= 0) return false;

    switch (widget.actionType) {
      case LeadsBulkActionType.changeProject:
        return _selectedProject != null;
      case LeadsBulkActionType.changeOwner:
        return _selectedOwner != null;
      case LeadsBulkActionType.assignTo:
        return _selectedSalesUsers.isNotEmpty;
      case LeadsBulkActionType.changeSource:
        return _selectedSource != null && _selectedSubSource != null;
      case LeadsBulkActionType.email:
        return _emailSubjectController.text.trim().isNotEmpty &&
            _emailMessageController.text.trim().isNotEmpty;
      case LeadsBulkActionType.sms:
      case LeadsBulkActionType.whatsApp:
        return _selectedTemplate != null &&
            _smsMessageController.text.trim().isNotEmpty;
      case LeadsBulkActionType.addActivity:
        return _selectedActivityType != null && _selectedActivityReason != null;
      case LeadsBulkActionType.addTask:
        return _taskSubjectController.text.trim().isNotEmpty &&
            _selectedTaskType != null &&
            _taskAssignee != null &&
            _taskDueDate != null &&
            _taskDueTime != null;
      case LeadsBulkActionType.clone:
        return _cloneProject != null;
      case LeadsBulkActionType.delete:
        return _reasonController.text.trim().toLowerCase() == "confirm";
    }
  }

  // Get action specifics
  Map<String, dynamic> get _meta {
    switch (widget.actionType) {
      case LeadsBulkActionType.changeProject:
        return {
          "title": "Change Project",
          "icon": LucideIcons.folderSync,
          "gradient": const [
            Color(0xFF8B5CF6),
            Color(0xFF6366F1),
          ], // violet to indigo
          "description": "leads will be moved to the selected project.",
          "subDescription":
              "All associated data will be transferred accordingly",
          "primaryLabel": "Update Project",
          "primaryBg": AppTheme.violet500,
        };
      case LeadsBulkActionType.changeOwner:
        return {
          "title": "Change Owner",
          "icon": LucideIcons.userCog,
          "gradient": const [
            Color(0xFF3B82F6),
            Color(0xFF6366F1),
          ], // blue to indigo
          "description": "leads will be transferred to the selected owner.",
          "subDescription":
              "The lead will remain in its current module — only the owner will change",
          "primaryLabel": "Change Owner",
          "primaryBg": Colors.indigo,
        };
      case LeadsBulkActionType.assignTo:
        return {
          "title": "Assign to",
          "icon": LucideIcons.userPlus,
          "gradient": const [
            Color(0xFF10B981),
            Color(0xFF047857),
          ], // emerald to teal
          "description": "leads will be assigned to the selected user.",
          "subDescription": "Leads will be transferred from Pre-Sales → Sales",
          "primaryLabel": "Assign",
          "primaryBg": const Color(0xFF10B981),
          "recipientNoun": "leads",
        };
      case LeadsBulkActionType.changeSource:
        return {
          "title": "Change Source",
          "icon": LucideIcons.link2,
          "gradient": const [
            Color(0xFFF59E0B),
            Color(0xFFEF4444),
          ], // amber to red
          "description": "leads source will be updated.",
          "subDescription": "",
          "primaryLabel": "Update Source",
          "primaryBg": Colors.orange,
        };
      case LeadsBulkActionType.email:
        return {
          "title": "Send Bulk Email",
          "icon": LucideIcons.mail,
          "gradient": const [
            Color(0xFF3B82F6),
            Color(0xFF1D4ED8),
          ], // blue to dark blue
          "description": "recipients will receive an email.",
          "subDescription": "Each recipient will receive an individual email",
          "primaryLabel": "Send Email",
          "primaryBg": Colors.blue,
        };
      case LeadsBulkActionType.sms:
        return {
          "title": "Send Bulk SMS",
          "icon": LucideIcons.messageSquare,
          "gradient": const [
            Color(0xFF10B981),
            Color(0xFF047857),
          ], // emerald to dark green
          "description": "recipients will receive an SMS.",
          "subDescription": "SMS messages have 98% open rate within 3 minutes",
          "primaryLabel": "Send SMS",
          "primaryBg": Colors.green,
        };
      case LeadsBulkActionType.whatsApp:
        return {
          "title": "Send WhatsApp Message",
          "icon": LucideIcons.messageCircle,
          "gradient": const [
            Color(0xFF10B981),
            Color(0xFF22C55E),
          ], // emerald to green
          "description": "recipients will receive a WhatsApp message.",
          "subDescription":
              "Only WhatsApp-approved templates can be sent in bulk",
          "primaryLabel": "Send WhatsApp",
          "primaryBg": const Color(0xFF10B981),
        };
      case LeadsBulkActionType.addActivity:
        return {
          "title": "Add Activity Log",
          "icon": LucideIcons.clipboardList,
          "gradient": const [
            Color(0xFF06B6D4),
            Color(0xFF3B82F6),
          ], // cyan to blue
          "description": "leads will get this activity logged.",
          "subDescription":
              "Log every interaction to maintain a complete activity trail",
          "primaryLabel": "Save Activity",
          "primaryBg": Colors.cyan,
        };
      case LeadsBulkActionType.addTask:
        return {
          "title": "Create Follow-up Task",
          "icon": LucideIcons.listPlus,
          "gradient": const [
            Color(0xFF8B5CF6),
            Color(0xFFD946EF),
          ], // violet to fuchsia
          "description": "task will be created for the selected leads.",
          "subDescription":
              "Tasks with reminders have 40% higher completion rates",
          "primaryLabel": "Create Task",
          "primaryBg": Colors.purple,
        };
      case LeadsBulkActionType.clone:
        return {
          "title": "Clone Leads",
          "icon": LucideIcons.copy,
          "gradient": const [
            Color(0xFF0EA5E9),
            Color(0xFF3B82F6),
          ], // sky to blue
          "description":
              "Cloned leads will get new Lead IDs. Contact info, notes & source data are carried over.",
          "subDescription": "",
          "primaryLabel": "Clone Leads",
          "primaryBg": Colors.blueGrey,
        };
      case LeadsBulkActionType.delete:
        return {
          "title": "Delete Selected Leads",
          "icon": LucideIcons.trash2,
          "gradient": const [
            Color(0xFFEF4444),
            Color(0xFFB91C1C),
          ], // red to dark red
          "description":
              "Permanently remove selected lead files from database. This action is irreversible.",
          "subDescription": "",
          "primaryLabel": "Permanently Delete",
          "primaryBg": Colors.red,
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final isDark = AppTheme.isDark(context);
    final meta = _meta;
    final IconData icon = meta["icon"];
    final List<Color> colors = meta["gradient"];
    final String title = meta["title"];
    final String note = meta["description"] ?? meta["note"] ?? '';
    final String primaryLabel = meta["primaryLabel"];
    final Color primaryBg = meta["primaryBg"];

    final allCurrentProjects = widget.leads
        .map((l) => l.project)
        .where((p) => p.isNotEmpty)
        .toSet()
        .toList();
    final allCurrentOwners = widget.leads
        .map((l) => l.leadOwner)
        .where((o) => o.isNotEmpty)
        .toSet()
        .toList();

    final currentProjects = allCurrentProjects
        .where((p) => !_excludedProjects.contains(p))
        .toList();
    final currentOwners = allCurrentOwners
        .where((o) => !_excludedOwners.contains(o))
        .toList();

    final projectOwnerFiltered =
        widget.actionType == LeadsBulkActionType.changeProject
        ? widget.leads
              .where(
                (l) =>
                    l.project.isEmpty || !_excludedProjects.contains(l.project),
              )
              .toList()
        : widget.actionType == LeadsBulkActionType.changeOwner
        ? widget.leads
              .where(
                (l) =>
                    l.leadOwner.isEmpty ||
                    !_excludedOwners.contains(l.leadOwner),
              )
              .toList()
        : widget.leads;

    final effectiveLeads = projectOwnerFiltered
        .where((l) => !_excludedLeadIds.contains(l.id))
        .where(
          (l) =>
              _searchLeadsQuery.isEmpty ||
              l.firstName.toLowerCase().contains(
                _searchLeadsQuery.toLowerCase(),
              ) ||
              l.lastName.toLowerCase().contains(
                _searchLeadsQuery.toLowerCase(),
              ),
        )
        .toList();

    final visibleLeads = _isLeadListExpanded
        ? effectiveLeads
        : effectiveLeads.take(6).toList();
    final remainingLeadsCount = effectiveLeads.length - visibleLeads.length;

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.94,
      ),
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Dynamic gradient header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: colors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(50),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "${effectiveLeads.length} leads selected",
                        style: TextStyle(
                          color: Colors.white.withAlpha(200),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(LucideIcons.x, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),

          // Scrollable Form Body
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Info Note banner
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: primaryBg.withAlpha(20),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: primaryBg.withAlpha(60)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: primaryBg,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            LucideIcons.info,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    fontSize: 11,
                                    height: 1.4,
                                    color: primaryBg,
                                  ),
                                  children: [
                                    const TextSpan(
                                      text: "Note: ",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "${effectiveLeads.length} ",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    TextSpan(
                                      text: meta["description"] ?? note,
                                      style: TextStyle(
                                        color: isDark
                                            ? Colors.white70
                                            : Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (meta["subDescription"] != null &&
                                  (meta["subDescription"] as String)
                                      .isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      LucideIcons.shield,
                                      size: 12,
                                      color: primaryBg,
                                    ),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        meta["subDescription"] as String,
                                        style: TextStyle(
                                          fontSize: 10.5,
                                          color: primaryBg,
                                          height: 1.3,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Recipients/Leads Chip Area
                  _buildLeadChipsHeader(effectiveLeads.length, primaryBg),
                  const SizedBox(height: 8),
                  _buildLeadChipsContent(visibleLeads, remainingLeadsCount),
                  const SizedBox(height: 20),

                  // Current Projects (Change Project only)
                  if (widget.actionType == LeadsBulkActionType.changeProject &&
                      currentProjects.isNotEmpty) ...[
                    _buildCurrentProjectsSection(currentProjects, isDark),
                    const SizedBox(height: 20),
                  ],

                  // Current Owners (Change Owner only)
                  if (widget.actionType == LeadsBulkActionType.changeOwner &&
                      currentOwners.isNotEmpty) ...[
                    _buildCurrentOwnersSection(currentOwners, isDark),
                    const SizedBox(height: 20),
                  ],

                  // Specific form builder based on Action Type
                  _buildSpecificForm(isDark),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Footer buttons
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: isDark ? Colors.grey[800]! : const Color(0xFFE2E8F0),
                ),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Icon(
                      LucideIcons.checkCircle2,
                      size: 14,
                      color: AppTheme.emerald500,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        "${effectiveLeads.length} ${meta["recipientNoun"] ?? 'leads'} will be "
                        "${widget.actionType == LeadsBulkActionType.email
                            ? 'emailed'
                            : widget.actionType == LeadsBulkActionType.sms
                            ? 'sent SMS'
                            : widget.actionType == LeadsBulkActionType.whatsApp
                            ? 'messaged'
                            : 'updated'}",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: isDark ? Colors.white70 : Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          "Cancel",
                          style: TextStyle(
                            color: AppTheme.textPrimaryOf(context),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: !_isValid
                              ? null
                              : LinearGradient(
                                  colors: colors,
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                          color: !_isValid
                              ? (isDark ? Colors.grey[800] : Colors.grey[300])
                              : null,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ElevatedButton(
                          onPressed: !_isValid
                              ? null
                              : () {
                                  Navigator.of(context).pop();
                                  widget.onSubmit(
                                    _collectPayload(effectiveLeads),
                                  );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            primaryLabel,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── Lead Chip Widgets ───
  Widget _buildLeadChipsHeader(int count, Color primaryBg) {
    final String label;
    final IconData icon;
    if (widget.actionType == LeadsBulkActionType.clone) {
      label = "Lead to clone";
      icon = LucideIcons.copy;
    } else if (widget.actionType == LeadsBulkActionType.email ||
        widget.actionType == LeadsBulkActionType.sms ||
        widget.actionType == LeadsBulkActionType.whatsApp) {
      label = "Recipients";
      icon = LucideIcons.send;
    } else {
      label = "Leads";
      icon = LucideIcons.users;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: primaryBg),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimaryOf(context),
              ),
            ),
            const SizedBox(width: 4),
            Text(
              "($count)",
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
        if (_excludedLeadIds.isNotEmpty)
          GestureDetector(
            onTap: () => setState(() => _excludedLeadIds.clear()),
            child: const Text(
              "Restore All",
              style: TextStyle(
                fontSize: 10.5,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildLeadChipsContent(
    List<SourcingLeadModel> visible,
    int remaining,
  ) {
    final isDark = AppTheme.isDark(context);
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900]!.withAlpha(100) : Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? Colors.grey[800]! : Colors.grey[200]!,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            onChanged: (val) => setState(() => _searchLeadsQuery = val),
            decoration: InputDecoration(
              prefixIcon: const Icon(LucideIcons.search, size: 16),
              hintText: "Search leads...",
              contentPadding: const EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppTheme.borderOf(context)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: AppTheme.borderOf(context).withAlpha(120),
                ),
              ),
              filled: true,
              fillColor: isDark ? Colors.grey[900] : Colors.white,
            ),
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              ...visible.map((lead) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[800] : const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isDark
                          ? Colors.grey[700]!
                          : const Color(0xFFCBD5E1),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "${lead.firstName} ${lead.lastName}",
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _excludedLeadIds.add(lead.id);
                          });
                        },
                        child: const Icon(
                          LucideIcons.x,
                          size: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                );
              }),
              if (remaining > 0 && !_isLeadListExpanded)
                GestureDetector(
                  onTap: () => setState(() => _isLeadListExpanded = true),
                  child: Chip(
                    label: Text("+$remaining more"),
                    backgroundColor: Colors.blue.withAlpha(20),
                    labelStyle: const TextStyle(
                      color: Colors.blue,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              else if (_isLeadListExpanded && widget.leads.length > 6)
                GestureDetector(
                  onTap: () => setState(() => _isLeadListExpanded = false),
                  child: Chip(
                    label: const Text("Show Less"),
                    backgroundColor: Colors.grey.withAlpha(20),
                    labelStyle: const TextStyle(
                      color: Colors.grey,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── Current Projects and Owners Section ───
  Widget _buildCurrentProjectsSection(
    List<String> currentProjects,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              LucideIcons.folderSync,
              size: 14,
              color: Color(0xFFF43F5E),
            ),
            const SizedBox(width: 6),
            Text(
              "Current projects (${currentProjects.length})",
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isDark ? Colors.red.withAlpha(20) : const Color(0xFFFFF1F2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark
                  ? Colors.red.withAlpha(60)
                  : const Color(0xFFFECDD3),
            ),
          ),
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              ...currentProjects.map((p) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[900] : Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: isDark
                          ? Colors.red.withAlpha(80)
                          : const Color(0xFFFDA4AF),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        p,
                        style: const TextStyle(
                          color: Color(0xFFE11D48),
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _excludedProjects.add(p);
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFE4E6),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            LucideIcons.x,
                            size: 10,
                            color: Color(0xFFE11D48),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
        if (_excludedProjects.isNotEmpty) ...[
          const SizedBox(height: 6),
          GestureDetector(
            onTap: () {
              setState(() {
                _excludedProjects.clear();
              });
            },
            child: Text(
              "Restore ${_excludedProjects.length} removed project${_excludedProjects.length == 1 ? '' : 's'}",
              style: const TextStyle(
                fontSize: 10.5,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCurrentOwnersSection(List<String> currentOwners, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(LucideIcons.users, size: 14, color: Color(0xFFF43F5E)),
            const SizedBox(width: 6),
            Text(
              "Current owners (${currentOwners.length})",
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isDark ? Colors.red.withAlpha(20) : const Color(0xFFFFF1F2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark
                  ? Colors.red.withAlpha(60)
                  : const Color(0xFFFECDD3),
            ),
          ),
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              ...currentOwners.map((o) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[900] : Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: isDark
                          ? Colors.red.withAlpha(80)
                          : const Color(0xFFFDA4AF),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        o,
                        style: const TextStyle(
                          color: Color(0xFFE11D48),
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _excludedOwners.add(o);
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFE4E6),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            LucideIcons.x,
                            size: 10,
                            color: Color(0xFFE11D48),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
        if (_excludedOwners.isNotEmpty) ...[
          const SizedBox(height: 6),
          GestureDetector(
            onTap: () {
              setState(() {
                _excludedOwners.clear();
              });
            },
            child: Text(
              "Restore ${_excludedOwners.length} removed owner${_excludedOwners.length == 1 ? '' : 's'}",
              style: const TextStyle(
                fontSize: 10.5,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCommentInput({String placeholder = "Enter comment..."}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildFieldLabel(LucideIcons.messageSquare, "Comment"),
        TextField(
          controller: _reasonController,
          maxLines: 3,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: const TextStyle(fontSize: 11, color: Colors.grey),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppTheme.borderOf(context)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppTheme.borderOf(context).withAlpha(120),
              ),
            ),
          ),
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  // ─── Specific Forms Builder ───
  Widget _buildSpecificForm(bool isDark) {
    switch (widget.actionType) {
      case LeadsBulkActionType.changeProject:
        final allCurrentProjects = widget.leads
            .map((l) => l.project)
            .where((p) => p.isNotEmpty)
            .toSet()
            .toList();
        final currentProjects = allCurrentProjects
            .where((p) => !_excludedProjects.contains(p))
            .toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildFieldLabel(
              LucideIcons.folderSync,
              "Change to",
              isRequired: true,
              iconColor: AppTheme.primary,
            ),
            CustomSingleSelectDropdown(
              items: _projects
                  .map((p) => p["label"] as String)
                  .where((label) => !currentProjects.contains(label))
                  .toList(),
              selectedValue: _selectedProject,
              placeholder: "Select project",
              onChanged: (val) => setState(() => _selectedProject = val),
            ),
            const SizedBox(height: 16),
            _buildFieldLabel(
              LucideIcons.userPlus,
              "Assign to",
              iconColor: AppTheme.emerald500,
            ),
            SingleSelectUserDropdown(
              accent: FilterAccent.emerald,
              users: _salesUsers,
              selected: _selectedOwner,
              placeholder: "Select sales user for new project",
              onChanged: (val) => setState(() => _selectedOwner = val),
            ),
            const SizedBox(height: 4),
            const Text(
              "Optional — leave blank to keep current owner",
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 16),
            _buildCommentInput(
              placeholder: "e.g. Customer request, wrong mapping...",
            ),
          ],
        );

      case LeadsBulkActionType.changeOwner:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildFieldLabel(
              LucideIcons.userCog,
              "Change to",
              isRequired: true,
              iconColor: AppTheme.blue500,
            ),
            SingleSelectUserDropdown(
              accent: FilterAccent.blue,
              users: _owners,
              selected: _selectedOwner,
              placeholder: "Select new Lead Owner...",
              isRequired: true,
              onChanged: (val) => setState(() => _selectedOwner = val),
            ),
            const SizedBox(height: 16),
            _buildCommentInput(
              placeholder: "e.g. Team restructuring, performance review...",
            ),
          ],
        );

      case LeadsBulkActionType.assignTo:
        final int leadCount = widget.leads.length;
        final bool canShare = _selectedSalesUsers.length >= 2;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildFieldLabel(
              LucideIcons.userPlus,
              "Assign to sales users",
              isRequired: true,
              iconColor: AppTheme.emerald500,
            ),
            MultiSelectUserDropdown(
              accent: FilterAccent.emerald,
              users: _salesUsers,
              selected: _selectedSalesUsers,
              placeholder: "Select sales users",
              onChanged: (val) {
                setState(() {
                  _selectedSalesUsers.clear();
                  _selectedSalesUsers.addAll(val);
                });
              },
            ),
            if (_selectedSalesUsers.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: _selectedSalesUsers.map((val) {
                  final user = _salesUsers.firstWhere(
                    (u) => u.value == val,
                    orElse: () => DropdownUser(
                      value: val,
                      name: val,
                      role: "",
                      initials: "",
                      color: Colors.grey,
                    ),
                  );
                  return Container(
                    padding: const EdgeInsets.only(
                      left: 8,
                      right: 4,
                      top: 4,
                      bottom: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.emerald500.withAlpha(20),
                      border: Border.all(
                        color: AppTheme.emerald500.withAlpha(50),
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          user.name,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.emerald500,
                          ),
                        ),
                        const SizedBox(width: 4),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedSalesUsers.remove(val);
                            });
                          },
                          child: Container(
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppTheme.rose500.withAlpha(20),
                            ),
                            child: const Center(
                              child: Icon(
                                LucideIcons.x,
                                size: 8,
                                color: AppTheme.rose500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
            const SizedBox(height: 16),
            InkWell(
              onTap: !canShare
                  ? null
                  : () {
                      setState(() {
                        _shareEqually = !_shareEqually;
                      });
                    },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: !canShare
                      ? Colors.grey.withAlpha(10)
                      : _shareEqually
                      ? AppTheme.emerald500.withAlpha(15)
                      : Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: !canShare
                        ? Colors.grey.withAlpha(30)
                        : _shareEqually
                        ? AppTheme.emerald500.withAlpha(80)
                        : Colors.grey.withAlpha(60),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      margin: const EdgeInsets.only(top: 2),
                      decoration: BoxDecoration(
                        color: _shareEqually && canShare
                            ? AppTheme.emerald500
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                          color: _shareEqually && canShare
                              ? AppTheme.emerald500
                              : Colors.grey.withAlpha(100),
                          width: 1.5,
                        ),
                      ),
                      child: _shareEqually && canShare
                          ? const Icon(
                              LucideIcons.check,
                              size: 10,
                              color: Colors.white,
                            )
                          : null,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Text(
                                "Share equally",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              if (!canShare) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.withAlpha(30),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Text(
                                    "Select 2+ users to enable",
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            canShare && _shareEqually
                                ? "$leadCount leads will be split equally — ~${leadCount ~/ _selectedSalesUsers.length} lead${(leadCount ~/ _selectedSalesUsers.length) == 1 ? '' : 's'} per user${(leadCount % _selectedSalesUsers.length) != 0 ? ' (+${leadCount % _selectedSalesUsers.length} extra)' : ''}."
                                : "Distribute selected leads evenly across all chosen sales users.",
                            style: const TextStyle(
                              fontSize: 10.5,
                              color: Colors.grey,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            _buildCommentInput(
              placeholder: "e.g. Reassigning for follow-up...",
            ),
          ],
        );

      case LeadsBulkActionType.changeSource:
        final subSourcesForSelected = _selectedSource != null
            ? _subSources[_selectedSource] ?? []
            : [];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildFieldLabel(
              LucideIcons.megaphone,
              "Source",
              isRequired: true,
              iconColor: AppTheme.amber500,
            ),
            CustomSingleSelectDropdown(
              items: _sources,
              selectedValue: _selectedSource,
              placeholder: "Select acquisition channel...",
              onChanged: (val) {
                setState(() {
                  _selectedSource = val;
                  _selectedSubSource = null;
                });
              },
            ),
            const SizedBox(height: 16),
            _buildFieldLabel(
              LucideIcons.radio,
              "Sub source",
              isRequired: true,
              iconColor: AppTheme.rose500,
            ),
            CustomSingleSelectDropdown(
              items: subSourcesForSelected.cast<String>(),
              selectedValue: _selectedSubSource,
              placeholder: _selectedSource != null
                  ? "Select sub-campaign..."
                  : "Select source first",
              onChanged: (val) => setState(() => _selectedSubSource = val),
            ),
            const SizedBox(height: 16),
            _buildCommentInput(placeholder: "e.g. Data correction..."),
          ],
        );

      case LeadsBulkActionType.email:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildFieldLabel(
              LucideIcons.fileText,
              "Subject",
              isRequired: true,
              iconColor: Colors.blue,
            ),

            TextField(
              controller: _emailSubjectController,
              decoration: InputDecoration(
                hintText: "Enter email subject...",
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 38,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF3B82F6), Color(0xFF6366F1)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: InkWell(
                      onTap: () {
                        final currentText = _emailMessageController.text;
                        setState(() {
                          _emailMessageController.text =
                              "$currentText {{name}}";
                        });
                      },
                      borderRadius: BorderRadius.circular(10),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            LucideIcons.sparkles,
                            size: 14,
                            color: Colors.white,
                          ),
                          SizedBox(width: 6),
                          Text(
                            "Placeholders",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 38,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        setState(() {
                          _attachments.add(
                            "Project_Details_${_attachments.length + 1}.pdf",
                          );
                        });
                      },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.blue.withAlpha(100)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: const Icon(
                        LucideIcons.paperclip,
                        size: 14,
                        color: Colors.blue,
                      ),
                      label: const Text(
                        "Attach file",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (_attachments.isNotEmpty) ...[
              const SizedBox(height: 8),
              ..._attachments.map(
                (file) => Card(
                  child: ListTile(
                    dense: true,
                    leading: const Icon(LucideIcons.file, color: Colors.blue),
                    title: Text(file, style: const TextStyle(fontSize: 11)),
                    trailing: IconButton(
                      icon: const Icon(
                        LucideIcons.trash2,
                        size: 14,
                        color: Colors.red,
                      ),
                      onPressed: () =>
                          setState(() => _attachments.remove(file)),
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFBEB),
                border: Border.all(color: const Color(0xFFFDE68A)),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    LucideIcons.sparkles,
                    size: 14,
                    color: Color(0xFFD97706),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 10.5,
                          color: Color(0xFFB45309),
                          height: 1.4,
                        ),
                        children: [
                          const TextSpan(text: "Tip: Use placeholders like "),
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFEF3C7),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                "{{name}}",
                                style: TextStyle(
                                  fontSize: 9.5,
                                  fontFamily: "monospace",
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF92400E),
                                ),
                              ),
                            ),
                          ),
                          const TextSpan(text: " , "),
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFEF3C7),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                "{{project}}",
                                style: TextStyle(
                                  fontSize: 9.5,
                                  fontFamily: "monospace",
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF92400E),
                                ),
                              ),
                            ),
                          ),
                          const TextSpan(
                            text: " to personalize emails automatically.",
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildFieldLabel(
              LucideIcons.fileText,
              "Message body",
              isRequired: true,
              iconColor: Colors.blue,
            ),
            TextField(
              controller: _emailMessageController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Compose your email message here...",

                contentPadding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              style: const TextStyle(fontSize: 12),
              onChanged: (_) => setState(() {}),
            ),
          ],
        );

      case LeadsBulkActionType.sms:
      case LeadsBulkActionType.whatsApp:
        final bool isSms = widget.actionType == LeadsBulkActionType.sms;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildFieldLabel(
              LucideIcons.layout,
              "Template",
              isRequired: true,
              iconColor: AppTheme.emerald500,
            ),
            CustomSingleSelectDropdown(
              items: _templates,
              selectedValue: _selectedTemplate,
              placeholder: isSms
                  ? "Select SMS template"
                  : "Select WhatsApp template",
              onChanged: (val) {
                setState(() {
                  _selectedTemplate = val;
                  _smsMessageController.text =
                      "Hello {{name}},\nThank you for choosing Acor. Regarding your interest in {{project}}, our advisor will contact you soon.";
                });
              },
            ),
            const SizedBox(height: 16),
            _buildFieldLabel(
              LucideIcons.messageSquare,
              "Preview",
              isRequired: false,
              iconColor: AppTheme.emerald500,
            ),
            TextField(
              controller: _smsMessageController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Template preview will appear here...",
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              style: const TextStyle(fontSize: 12),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFBEB),
                border: Border.all(color: const Color(0xFFFDE68A)),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(
                    LucideIcons.clock,
                    size: 14,
                    color: Color(0xFFD97706),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 10.5,
                          color: Color(0xFFB45309),
                        ),
                        children: [
                          const TextSpan(
                            text: "Scheduling: ",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          TextSpan(
                            text:
                                "Turned off. This ${isSms ? 'SMS' : 'WhatsApp'} will be sent immediately.",
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );

      case LeadsBulkActionType.addActivity:
        final int remainingChars = 1000 - _activityDescController.text.length;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildFieldLabel(
                        LucideIcons.activity,
                        "Activity type",
                        isRequired: true,
                        iconColor: const Color(0xFF3B82F6),
                        iconSize: 14,
                        fontSize: 11,
                      ),
                      CustomSingleSelectDropdown(
                        items: _activityTypes,
                        selectedValue: _selectedActivityType,
                        placeholder: "Select type",
                        onChanged: (val) =>
                            setState(() => _selectedActivityType = val),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildFieldLabel(
                        LucideIcons.messageSquare,
                        "Activity reason",
                        isRequired: true,
                        iconColor: const Color(0xFF3B82F6),
                        iconSize: 14,
                        fontSize: 11,
                      ),
                      CustomSingleSelectDropdown(
                        items: _activityReasons,
                        selectedValue: _selectedActivityReason,
                        placeholder: "Select reason",
                        onChanged: (val) =>
                            setState(() => _selectedActivityReason = val),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildFieldLabel(
              LucideIcons.fileText,
              "Activity description",
              iconColor: const Color(0xFF3B82F6),
              iconSize: 14,
              fontSize: 11,
            ),
            TextField(
              controller: _activityDescController,
              maxLines: 4,
              maxLength: 1000,
              decoration: InputDecoration(
                hintText: "Describe the activity...",
                hintStyle: const TextStyle(fontSize: 11, color: Colors.grey),
                counterText: "",
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppTheme.borderOf(context)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: AppTheme.borderOf(context).withAlpha(120),
                  ),
                ),
              ),
              style: const TextStyle(fontSize: 12),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 6),
            Text(
              "Characters remaining: $remainingChars/1000",
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        );

      case LeadsBulkActionType.addTask:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildFieldLabel(
              LucideIcons.fileText,
              "Subject",
              isRequired: true,
              iconColor: const Color(0xFF8B5CF6),
              iconSize: 14,
              fontSize: 11,
            ),
            TextField(
              controller: _taskSubjectController,
              decoration: InputDecoration(
                hintText: "Enter task subject...",
                hintStyle: const TextStyle(fontSize: 11, color: Colors.grey),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppTheme.borderOf(context)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: AppTheme.borderOf(context).withAlpha(120),
                  ),
                ),
              ),
              style: const TextStyle(fontSize: 12),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildFieldLabel(
                        LucideIcons.clipboardList,
                        "Task type",
                        isRequired: true,
                        iconColor: const Color(0xFF8B5CF6),
                        iconSize: 14,
                        fontSize: 11,
                      ),
                      CustomSingleSelectDropdown(
                        items: _taskTypes,
                        selectedValue: _selectedTaskType,
                        placeholder: "Select task type",
                        onChanged: (val) =>
                            setState(() => _selectedTaskType = val),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildFieldLabel(
                        LucideIcons.user,
                        "Owner",
                        isRequired: true,
                        iconColor: const Color(0xFF3B82F6),
                        iconSize: 14,
                        fontSize: 11,
                      ),
                      CustomSingleSelectDropdown(
                        items: _owners.map((u) => u.name).toList(),
                        selectedValue: _taskAssignee?.name,
                        placeholder: "Select owner",
                        onChanged: (val) {
                          setState(() {
                            _taskAssignee = _owners
                                .cast<DropdownUser?>()
                                .firstWhere(
                                  (u) => u?.name == val,
                                  orElse: () => null,
                                );
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildFieldLabel(
              LucideIcons.calendar,
              "Schedule",
              isRequired: true,
              iconColor: const Color(0xFF8B5CF6),
              iconSize: 14,
              fontSize: 11,
            ),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 365)),
                      );
                      if (date != null) setState(() => _taskDueDate = date);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppTheme.borderOf(context).withAlpha(120),
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _taskDueDate == null
                                ? "dd/mm/yyyy"
                                : "${_taskDueDate!.day.toString().padLeft(2, '0')}/${_taskDueDate!.month.toString().padLeft(2, '0')}/${_taskDueDate!.year}",
                            style: TextStyle(
                              fontSize: 12,
                              color: _taskDueDate == null
                                  ? Colors.grey
                                  : AppTheme.textPrimaryOf(context),
                            ),
                          ),
                          const Icon(
                            LucideIcons.calendar,
                            size: 14,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: GestureDetector(
                    onTap: () async {
                      final time = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                      if (time != null) setState(() => _taskDueTime = time);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppTheme.borderOf(context).withAlpha(120),
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _taskDueTime == null
                                ? "--:--"
                                : _taskDueTime!.format(context),
                            style: TextStyle(
                              fontSize: 12,
                              color: _taskDueTime == null
                                  ? Colors.grey
                                  : AppTheme.textPrimaryOf(context),
                            ),
                          ),
                          const Icon(
                            LucideIcons.clock,
                            size: 14,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildFieldLabel(
              LucideIcons.edit2,
              "Description",
              iconColor: const Color(0xFF8B5CF6),
              iconSize: 14,
              fontSize: 11,
            ),
            TextField(
              controller: _taskDescController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Task details...",
                hintStyle: const TextStyle(fontSize: 11, color: Colors.grey),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppTheme.borderOf(context)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: AppTheme.borderOf(context).withAlpha(120),
                  ),
                ),
              ),
              style: const TextStyle(fontSize: 12),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            _buildFieldLabel(
              LucideIcons.bell,
              "Reminder",
              iconColor: const Color(0xFFF59E0B),
              iconSize: 14,
              fontSize: 11,
            ),
            CustomSingleSelectDropdown(
              items: _reminderOptions,
              selectedValue: _taskReminder,
              placeholder: "No reminder",
              onChanged: (val) =>
                  setState(() => _taskReminder = val ?? "No reminder"),
            ),
          ],
        );

      case LeadsBulkActionType.clone:
        final projectItems = [
          "📌 Same as original",
          ..._projects.map((p) => p["label"] as String),
        ];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildFieldLabel(
              LucideIcons.building,
              "Target project",
              isRequired: true,
              iconColor: const Color(0xFF8B5CF6),
              iconSize: 14,
              fontSize: 11,
            ),
            CustomSingleSelectDropdown(
              items: projectItems,
              selectedValue: _cloneProject ?? "📌 Same as original",
              placeholder: "📌 Same as original",
              onChanged: (val) => setState(() => _cloneProject = val),
            ),
            const SizedBox(height: 16),
            _buildFieldLabel(
              LucideIcons.activity,
              "Lead stage",
              isRequired: false,
              iconColor: const Color(0xFF3B82F6),
              iconSize: 14,
              fontSize: 11,
            ),
            CustomSingleSelectDropdown(
              items: _leadStages
                  .map((s) => s == "Fresh Lead" ? "🟢 Fresh Lead" : s)
                  .toList(),
              selectedValue: _cloneStage == "Fresh Lead"
                  ? "🟢 Fresh Lead"
                  : _cloneStage,
              placeholder: "🟢 Fresh Lead",
              onChanged: (val) => setState(() {
                _cloneStage = val == "🟢 Fresh Lead"
                    ? "Fresh Lead"
                    : val ?? "Fresh Lead";
              }),
            ),
            const SizedBox(height: 16),
            _buildFieldLabel(
              LucideIcons.userPlus,
              "Assign owner",
              isRequired: false,
              iconColor: const Color(0xFF10B981),
              iconSize: 14,
              fontSize: 11,
            ),
            CustomSingleSelectDropdown(
              items: const ["Same as Original", "Assign to Me"],
              selectedValue: _cloneOwnerOpt,
              placeholder: "Same as Original",
              onChanged: (val) =>
                  setState(() => _cloneOwnerOpt = val ?? "Same as Original"),
            ),
            const SizedBox(height: 16),
            _buildCommentInput(placeholder: "e.g. Cloning for new campaign..."),
          ],
        );

      case LeadsBulkActionType.delete:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.withAlpha(20),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.red.withAlpha(60)),
              ),
              child: const Text(
                "Warning: You are about to delete these leads permanently. Type 'confirm' below to execute.",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 16),
            _buildFieldLabel(
              LucideIcons.alertTriangle,
              "Type 'confirm' to delete",
              isRequired: true,
            ),
            TextField(
              controller: _reasonController,
              decoration: const InputDecoration(
                hintText: "Type 'confirm' exactly...",
              ),
              style: const TextStyle(
                fontSize: 13,
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
              onChanged: (_) => setState(() {}),
            ),
          ],
        );
    }
  }

  Widget _buildFieldLabel(
    IconData icon,
    String label, {
    bool isRequired = false,
    Color? iconColor,
    double iconSize = 13.0,
    double fontSize = 11.0,
    FontWeight fontWeight = FontWeight.bold,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        children: [
          Icon(icon, size: iconSize, color: iconColor ?? Colors.grey),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(fontSize: fontSize, fontWeight: fontWeight),
          ),
          if (isRequired)
            Text(
              " *",
              style: TextStyle(color: Colors.red, fontSize: fontSize),
            ),
        ],
      ),
    );
  }

  // ─── Collect Payload Data ───
  Map<String, dynamic> _collectPayload(List<SourcingLeadModel> selectedLeads) {
    final ids = selectedLeads.map((l) => l.id).toList();
    final names = selectedLeads
        .map((l) => "${l.firstName} ${l.lastName}")
        .toList();

    return {
      "actionType": widget.actionType,
      "leadIds": ids,
      "leadNames": names,
      "reason": _reasonController.text.trim(),
      "targetProject":
          (_selectedProject ?? _cloneProject) == "📌 Same as original"
          ? null
          : (_selectedProject ?? _cloneProject),
      "newOwner": _selectedOwner?.name ?? _cloneOwnerOpt,
      "salesUsers": _selectedSalesUsers,
      "shareEqually": _shareEqually,
      "source": _selectedSource,
      "subSource": _selectedSubSource,
      "subject": _emailSubjectController.text.trim().isNotEmpty
          ? _emailSubjectController.text.trim()
          : _taskSubjectController.text.trim(),
      "message": _emailMessageController.text.trim().isNotEmpty
          ? _emailMessageController.text.trim()
          : _smsMessageController.text.trim().isNotEmpty
          ? _smsMessageController.text.trim()
          : _activityDescController.text.trim().isNotEmpty
          ? _activityDescController.text.trim()
          : _taskDescController.text.trim(),
      "attachments": _attachments,
      "template": _selectedTemplate,
      "activityType": _selectedActivityType,
      "activityReason": _selectedActivityReason,
      "taskCategory": _selectedTaskType,
      "taskDueDate": _taskDueDate,
      "taskDueTime": _taskDueTime,
      "taskReminder": _taskReminder,
      "cloneStage": _cloneStage,
    };
  }
}

class MultiSelectUserDropdown extends StatefulWidget {
  final FilterAccent accent;
  final List<DropdownUser> users;
  final List<String> selected;
  final ValueChanged<List<String>> onChanged;
  final String placeholder;

  const MultiSelectUserDropdown({
    super.key,
    required this.accent,
    required this.users,
    required this.selected,
    required this.onChanged,
    this.placeholder = "Select sales users",
  });

  @override
  State<MultiSelectUserDropdown> createState() =>
      _MultiSelectUserDropdownState();
}

class _MultiSelectUserDropdownState extends State<MultiSelectUserDropdown> {
  bool _isOpen = false;
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  String _searchQuery = "";
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void didUpdateWidget(covariant MultiSelectUserDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_isOpen) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _isOpen && _overlayEntry != null) {
          _overlayEntry!.markNeedsBuild();
        }
      });
    }
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    _searchController.dispose();
    super.dispose();
  }

  void _toggleDropdown() {
    if (_isOpen) {
      _closeDropdown();
    } else {
      _openDropdown();
    }
  }

  void _closeDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    if (mounted) {
      setState(() {
        _isOpen = false;
        _searchQuery = "";
        _searchController.clear();
      });
    }
  }

  void _openDropdown() {
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final position = renderBox.localToGlobal(Offset.zero);

    double estimatedHeight =
        widget.users.length * 44.0 + 8.0 + 48.0 + 32.0 + 38.0;
    estimatedHeight = estimatedHeight.clamp(0.0, 300.0);

    final double spaceBelow =
        MediaQuery.of(context).size.height - position.dy - size.height;
    final bool showUpwards = spaceBelow < estimatedHeight + 16;

    final Offset offset = showUpwards
        ? Offset(0, -estimatedHeight - 4)
        : Offset(0, size.height + 4);

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Stack(
          children: [
            GestureDetector(
              onTap: _closeDropdown,
              behavior: HitTestBehavior.translucent,
              child: Container(),
            ),
            CompositedTransformFollower(
              link: _layerLink,
              showWhenUnlinked: false,
              offset: offset,
              child: Material(
                elevation: 6,
                borderRadius: BorderRadius.circular(12),
                color: AppTheme.cardOf(context),
                child: StatefulBuilder(
                  builder: (context, setOverlayState) {
                    final colors = FilterAccentColors.get(
                      widget.accent,
                      context,
                    );

                    final filteredUsers = _searchQuery.isNotEmpty
                        ? widget.users
                              .where(
                                (u) => u.name.toLowerCase().contains(
                                  _searchQuery.toLowerCase(),
                                ),
                              )
                              .toList()
                        : widget.users;

                    return Container(
                      width: size.width,
                      height: showUpwards ? estimatedHeight : null,
                      constraints: BoxConstraints(maxHeight: estimatedHeight),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppTheme.emerald500.withAlpha(100),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextField(
                              controller: _searchController,
                              autofocus: true,
                              style: const TextStyle(fontSize: 12),
                              decoration: InputDecoration(
                                hintText: 'Search users...',
                                hintStyle: TextStyle(
                                  color: AppTheme.textSecondaryOf(
                                    context,
                                  ).withAlpha(150),
                                  fontSize: 12,
                                ),
                                prefixIcon: Icon(
                                  LucideIcons.search,
                                  size: 14,
                                  color: AppTheme.textSecondaryOf(context),
                                ),
                                isDense: true,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 8,
                                ),
                                filled: true,
                                fillColor: AppTheme.borderOf(
                                  context,
                                ).withAlpha(35),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              onChanged: (val) {
                                setOverlayState(() {
                                  _searchQuery = val;
                                });
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: InkWell(
                                onTap: () {
                                  final allVals = widget.users
                                      .map((u) => u.value)
                                      .toList();
                                  final bool allSelected =
                                      widget.selected.length ==
                                      widget.users.length;
                                  widget.onChanged(allSelected ? [] : allVals);
                                  setOverlayState(() {});
                                  setState(() {});
                                },
                                child: const Text(
                                  "Select all",
                                  style: TextStyle(
                                    color: AppTheme.emerald500,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Flexible(
                            child: ListView(
                              shrinkWrap: true,
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              children: filteredUsers.isEmpty
                                  ? [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 16,
                                        ),
                                        child: Center(
                                          child: Text(
                                            'No matches',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: AppTheme.textSecondaryOf(
                                                context,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ]
                                  : filteredUsers.map((user) {
                                      final isSel = widget.selected.contains(
                                        user.value,
                                      );
                                      return InkWell(
                                        onTap: () {
                                          final next = List<String>.from(
                                            widget.selected,
                                          );
                                          if (isSel) {
                                            next.remove(user.value);
                                          } else {
                                            next.add(user.value);
                                          }
                                          widget.onChanged(next);
                                          setOverlayState(() {});
                                          setState(() {});
                                        },
                                        child: Container(
                                          color: isSel
                                              ? AppTheme.emerald500.withAlpha(
                                                  15,
                                                )
                                              : Colors.transparent,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 8,
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                width: 18,
                                                height: 18,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: isSel
                                                      ? AppTheme.emerald500
                                                      : Colors.transparent,
                                                  border: Border.all(
                                                    color: isSel
                                                        ? Colors.transparent
                                                        : Colors.grey.withAlpha(
                                                            100,
                                                          ),
                                                    width: 1.5,
                                                  ),
                                                ),
                                                child: isSel
                                                    ? const Icon(
                                                        LucideIcons.check,
                                                        size: 12,
                                                        color: Colors.white,
                                                      )
                                                    : null,
                                              ),
                                              const SizedBox(width: 10),
                                              CircleAvatar(
                                                backgroundColor: isSel
                                                    ? AppTheme.emerald500
                                                    : user.color,
                                                radius: 14,
                                                child: Text(
                                                  user.initials,
                                                  style: const TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Expanded(
                                                child: Text(
                                                  user.name,
                                                  style: TextStyle(
                                                    fontSize: 12.5,
                                                    fontWeight: isSel
                                                        ? FontWeight.bold
                                                        : FontWeight.normal,
                                                    color: isSel
                                                        ? colors.textActive
                                                        : AppTheme.textPrimaryOf(
                                                            context,
                                                          ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    }).toList(),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(
                                  color: AppTheme.borderOf(context),
                                ),
                              ),
                              color: AppTheme.borderOf(context).withAlpha(15),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "${widget.selected.length} selected",
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.textSecondaryOf(context),
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    widget.onChanged([]);
                                    setOverlayState(() {});
                                    setState(() {});
                                  },
                                  child: const Text(
                                    "Clear",
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.rose500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
    setState(() {
      _isOpen = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool hasSelection = widget.selected.isNotEmpty;
    return CompositedTransformTarget(
      link: _layerLink,
      child: InkWell(
        onTap: _toggleDropdown,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: hasSelection
                ? AppTheme.emerald500.withAlpha(10)
                : AppTheme.textFieldBgOf(context),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _isOpen || hasSelection
                  ? AppTheme.emerald500
                  : AppTheme.borderOfBorder(context).withAlpha(100),
              width: _isOpen || hasSelection ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    if (hasSelection) ...[
                      Container(
                        width: 18,
                        height: 18,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppTheme.emerald500,
                        ),
                        child: Center(
                          child: Text(
                            "${widget.selected.length}",
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Expanded(
                      child: Text(
                        hasSelection
                            ? "${widget.selected.length} user${widget.selected.length == 1 ? '' : 's'} selected"
                            : widget.placeholder,
                        style: TextStyle(
                          fontSize: 13,
                          color: hasSelection
                              ? AppTheme.textPrimaryOf(context)
                              : AppTheme.textSecondaryOf(
                                  context,
                                ).withAlpha(150),
                          fontWeight: hasSelection
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                _isOpen ? LucideIcons.chevronUp : LucideIcons.chevronDown,
                size: 16,
                color: hasSelection
                    ? AppTheme.emerald500
                    : AppTheme.textSecondaryOf(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
