import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../theme/app_theme.dart';
import '../../input/filter_commons.dart';
import '../../dropdown/single_select_user_dropdown.dart';

class UpdateProjectsSheet extends StatefulWidget {
  final List<String> partnerIds;
  final List<String> partnerNames;

  const UpdateProjectsSheet({
    super.key,
    required this.partnerIds,
    required this.partnerNames,
  });

  static void show(
    BuildContext context, {
    required List<String> partnerIds,
    required List<String> partnerNames,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => UpdateProjectsSheet(
        partnerIds: partnerIds,
        partnerNames: partnerNames,
      ),
    );
  }

  @override
  State<UpdateProjectsSheet> createState() => _UpdateProjectsSheetState();
}

class CommissionPlanModel {
  final String value;
  final String name;
  final String pct;
  final Color bg;
  final Color text;
  final Color chipBg;
  final Color chipText;

  CommissionPlanModel(
    this.value,
    this.name,
    this.pct,
    this.bg,
    this.text,
    this.chipBg,
    this.chipText,
  );
}

class _UpdateProjectsSheetState extends State<UpdateProjectsSheet> {
  final List<String> _removedProjects = [];
  final List<String> _addedProjects = [];
  String _searchQuery = "";

  final Map<String, DropdownUser> _projectOwners = {};
  final Map<String, CommissionPlanModel> _projectPlans = {};

  final List<Map<String, dynamic>> _allProjects = [
    {
      "id": "p1",
      "name": "Royal Residency",
      "color": Colors.green,
      "letter": "R",
    },
    {"id": "p2", "name": "Elite Towers", "color": Colors.green, "letter": "E"},
    {"id": "p3", "name": "Green Valley", "color": Colors.green, "letter": "G"},
    {
      "id": "p4",
      "name": "Tech Park Plaza",
      "color": Colors.blue,
      "letter": "T",
    },
    {
      "id": "p5",
      "name": "Palace Gardens",
      "color": Colors.purple,
      "letter": "P",
    },
    {"id": "p6", "name": "Beach Paradise", "color": Colors.cyan, "letter": "B"},
  ];

  final List<Map<String, dynamic>> _currentProjects = [
    {
      "id": "c1",
      "name": "Sunrise Apartments",
      "color": Colors.pink,
      "letter": "S",
    },
    {"id": "c2", "name": "Ocean View", "color": Colors.purple, "letter": "O"},
    {
      "id": "c3",
      "name": "Skyline Heights",
      "color": Colors.orange,
      "letter": "K",
    },
    {
      "id": "c4",
      "name": "Maple Residences",
      "color": Colors.blue,
      "letter": "M",
    },
  ];

  final List<DropdownUser> _owners = [
    const DropdownUser(
      value: "u1",
      name: "Rahul Sharma",
      role: "Sales Manager",
      initials: "RS",
      color: Colors.blue,
    ),
    const DropdownUser(
      value: "u2",
      name: "Vikram Singh",
      role: "Sr. Sales Executive",
      initials: "VS",
      color: Colors.green,
    ),
    const DropdownUser(
      value: "u3",
      name: "Sneha Patel",
      role: "Team Lead",
      initials: "SP",
      color: Colors.purple,
    ),
    const DropdownUser(
      value: "u4",
      name: "Arjun Mehta",
      role: "BD Manager",
      initials: "AM",
      color: Colors.orange,
    ),
  ];

  final List<CommissionPlanModel> _plans = [
    CommissionPlanModel(
      "skip",
      "Skip – No Plan",
      "—",
      const Color(0xFFF1F5F9),
      const Color(0xFF475569),
      const Color(0xFFF1F5F9),
      const Color(0xFF475569),
    ),
    CommissionPlanModel(
      "std",
      "Standard",
      "2%",
      const Color(0xFFD1FAE5),
      const Color(0xFF065F46),
      const Color(0xFFA7F3D0),
      const Color(0xFF047857),
    ),
    CommissionPlanModel(
      "prm",
      "Premium",
      "4%",
      const Color(0xFFEDE9FE),
      const Color(0xFF5B21B6),
      const Color(0xFFDDD6FE),
      const Color(0xFF6D28D9),
    ),
    CommissionPlanModel(
      "elite",
      "Elite",
      "6%",
      const Color(0xFFFEF3C7),
      const Color(0xFF92400E),
      const Color(0xFFFDE68A),
      const Color(0xFFB45309),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final isDark = AppTheme.isDark(context);

    final filteredProjects = _allProjects
        .where(
          (p) => (p["name"] as String).toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ),
        )
        .toList();

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.92,
      ),
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF10B981),
                  Color(0xFF0EA5E9),
                ], // emerald to cyan
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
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
                  child: const Icon(
                    LucideIcons.building2,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Update Projects",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.partnerNames.isNotEmpty
                            ? widget.partnerNames.first
                            : "${widget.partnerIds.length} partners",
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

          // Body
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Banner note
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF3C7),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFFDE68A)),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          LucideIcons.shieldAlert,
                          color: Color(0xFFB45309),
                          size: 16,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            "Changes apply to all selected partners. Tap a current project to mark for removal.",
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xFFB45309),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Current Projects Section
                  Row(
                    children: [
                      const Icon(
                        LucideIcons.layers,
                        size: 16,
                        color: Color(0xFF10B981),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        "Current Projects",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFECFDF5),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: const Color(0xFFA7F3D0)),
                        ),
                        child: Text(
                          "${_currentProjects.length} assigned",
                          style: const TextStyle(
                            fontSize: 10,
                            color: Color(0xFF047857),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 8,
                          childAspectRatio: 2.5,
                        ),
                    itemCount: _currentProjects.length,
                    itemBuilder: (context, index) {
                      final p = _currentProjects[index];
                      final isRemoved = _removedProjects.contains(p["id"]);
                      return InkWell(
                        onTap: () {
                          setState(() {
                            if (isRemoved) {
                              _removedProjects.remove(p["id"]);
                            } else {
                              _removedProjects.add(p["id"]);
                            }
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isRemoved
                                ? const Color(0xFFFEF2F2)
                                : (isDark ? Colors.grey[900] : Colors.white),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isRemoved
                                  ? const Color(0xFFFCA5A5)
                                  : (isDark
                                        ? Colors.grey[800]!
                                        : const Color(0xFFE2E8F0)),
                              width: 2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: isRemoved
                                      ? Colors.red
                                      : (p["color"] as Color),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                alignment: Alignment.center,
                                child: isRemoved
                                    ? const Icon(
                                        LucideIcons.x,
                                        color: Colors.white,
                                        size: 16,
                                      )
                                    : Text(
                                        p["letter"] as String,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                        ),
                                      ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      p["name"] as String,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: isRemoved
                                            ? const Color(0xFFB91C1C)
                                            : AppTheme.textPrimaryOf(context),
                                        decoration: isRemoved
                                            ? TextDecoration.lineThrough
                                            : null,
                                      ),
                                    ),
                                    Text(
                                      isRemoved
                                          ? "Will be removed"
                                          : "Assigned",
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: isRemoved
                                            ? const Color(0xFFEF4444)
                                            : AppTheme.textSecondaryOf(context),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),

                  // Add Projects Section
                  Row(
                    children: [
                      const Icon(
                        LucideIcons.plus,
                        size: 16,
                        color: Color(0xFF10B981),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        "Add Projects",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF6FF),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: const Color(0xFFBFDBFE)),
                        ),
                        child: Text(
                          "${filteredProjects.length} available",
                          style: const TextStyle(
                            fontSize: 10,
                            color: Color(0xFF1D4ED8),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Search projects
                  TextField(
                    onChanged: (val) => setState(() => _searchQuery = val),
                    decoration: InputDecoration(
                      prefixIcon: const Icon(LucideIcons.search, size: 16),
                      hintText: "Search projects...",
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

                  // Add Projects List
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filteredProjects.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final p = filteredProjects[index];
                      final isSelected = _addedProjects.contains(p["id"]);
                      final selectedOwner = _projectOwners[p["id"]];
                      final selectedPlan = _projectPlans[p["id"]];

                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFECFDF5).withAlpha(30)
                              : (isDark ? Colors.grey[900] : Colors.white),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF6EE7B7)
                                : (isDark
                                      ? Colors.grey[800]!
                                      : const Color(0xFFE2E8F0)),
                            width: 2,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Project Main Item Trigger
                            InkWell(
                              onTap: () {
                                setState(() {
                                  if (isSelected) {
                                    _addedProjects.remove(p["id"]);
                                  } else {
                                    _addedProjects.add(p["id"]);
                                  }
                                });
                              },
                              child: Row(
                                children: [
                                  Container(
                                    width: 36,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? const Color(0xFF10B981)
                                          : Colors.grey[200],
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    alignment: Alignment.center,
                                    child: isSelected
                                        ? const Icon(
                                            LucideIcons.check,
                                            color: Colors.white,
                                            size: 18,
                                          )
                                        : const Icon(
                                            LucideIcons.building2,
                                            color: Colors.grey,
                                            size: 18,
                                          ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          p["name"] as String,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: AppTheme.textPrimaryOf(
                                              context,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          isSelected
                                              ? "Tap to deselect"
                                              : "Tap to select",
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: AppTheme.textSecondaryOf(
                                              context,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // If selected, show Owner and Commission Plan dropdown inputs
                            if (isSelected) ...[
                              const SizedBox(height: 12),
                              const Divider(
                                height: 1,
                                color: Color(0xFFD1FAE5),
                              ),
                              const SizedBox(height: 12),

                              SingleSelectUserDropdown(
                                icon: LucideIcons.user,
                                label: "Project Owner",
                                accent: FilterAccent.blue,
                                users: _owners,
                                selected: selectedOwner,
                                placeholder: "Assign an owner...",
                                isRequired: true,
                                onChanged: (val) {
                                  setState(() {
                                    if (val != null) {
                                      _projectOwners[p["id"]] = val;
                                    }
                                  });
                                },
                              ),

                              const SizedBox(height: 12),

                              // Commission Plan Select Dropdown
                              Row(
                                children: [
                                  Container(
                                    width: 20,
                                    height: 20,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFD1FAE5),
                                      shape: BoxShape.circle,
                                    ),
                                    alignment: Alignment.center,
                                    child: const Icon(
                                      LucideIcons.sparkles,
                                      size: 12,
                                      color: Colors.green,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  const Text(
                                    "COMMISSION PLAN",
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              DropdownButtonFormField<CommissionPlanModel>(
                                isExpanded: true,
                                decoration: const InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),
                                  border: OutlineInputBorder(),
                                  hintText: "Select commission plan...",
                                  hintStyle: TextStyle(fontSize: 11),
                                ),
                                style: TextStyle(
                                  color: AppTheme.textPrimaryOf(context),
                                  fontSize: 12,
                                ),
                                value: selectedPlan,
                                selectedItemBuilder: (BuildContext context) {
                                  return _plans.map((c) {
                                    return Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        c.name,
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: AppTheme.textPrimaryOf(
                                            context,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    );
                                  }).toList();
                                },
                                items: _plans.map((c) {
                                  return DropdownMenuItem<CommissionPlanModel>(
                                    value: c,
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 24,
                                          height: 24,
                                          decoration: BoxDecoration(
                                            color: c.bg,
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                          ),
                                          alignment: Alignment.center,
                                          child: Icon(
                                            LucideIcons.sparkles,
                                            size: 12,
                                            color: c.text,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            c.name,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 6,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: c.chipBg,
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                          ),
                                          child: Text(
                                            c.pct,
                                            style: TextStyle(
                                              color: c.chipText,
                                              fontSize: 9,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                                onChanged: (val) {
                                  setState(() {
                                    if (val != null) {
                                      _projectPlans[p["id"]] = val;
                                    }
                                  });
                                },
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          // Footer
          Container(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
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
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed:
                        (_addedProjects.isEmpty && _removedProjects.isEmpty)
                        ? null
                        : () {
                            Navigator.of(context).pop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "Projects updated: Added ${_addedProjects.length}, Removed ${_removedProjects.length} for ${widget.partnerIds.length} partners",
                                ),
                              ),
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "Update Projects (${_addedProjects.length + _removedProjects.length})",
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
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
  }
}
