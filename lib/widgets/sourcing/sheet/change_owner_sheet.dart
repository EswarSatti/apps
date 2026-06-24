import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../theme/app_theme.dart';
import '../../dropdown/single_select_user_dropdown.dart';
import '../../input/filter_commons.dart';

class ChangeOwnerSheet extends StatefulWidget {
  final List<String> partnerIds;
  final List<String> partnerNames;

  const ChangeOwnerSheet({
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
      builder: (context) =>
          ChangeOwnerSheet(partnerIds: partnerIds, partnerNames: partnerNames),
    );
  }

  @override
  State<ChangeOwnerSheet> createState() => _ChangeOwnerSheetState();
}

class ChangeOwnerProjectModel {
  final String id;
  final String name;
  final String letter;
  final Color color;
  final String currentOwnerId;

  ChangeOwnerProjectModel(
    this.id,
    this.name,
    this.letter,
    this.color,
    this.currentOwnerId,
  );
}

class _ChangeOwnerSheetState extends State<ChangeOwnerSheet> {
  bool _applyAll = true;
  DropdownUser? _bulkOwner;
  String _searchQuery = "";
  final List<String> _selectedProjects = ["c1", "c2", "c3", "c4"];
  final Map<String, DropdownUser> _projectNewOwners = {};
  final TextEditingController _reasonController = TextEditingController();

  final List<ChangeOwnerProjectModel> _projects = [
    ChangeOwnerProjectModel("c1", "Sunrise Apartments", "S", Colors.pink, "u1"),
    ChangeOwnerProjectModel("c2", "Ocean View", "O", Colors.purple, "u2"),
    ChangeOwnerProjectModel("c3", "Skyline Heights", "K", Colors.orange, "u1"),
    ChangeOwnerProjectModel("c4", "Maple Residences", "M", Colors.blue, "u3"),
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

  DropdownUser? _getOwnerById(String id) {
    return _owners.firstWhere(
      (o) => o.value == id,
      orElse: () => _owners.first,
    );
  }

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final isDark = AppTheme.isDark(context);

    final filteredProjects = _projects
        .where((p) => p.name.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();

    // Verification
    DropdownUser? currentOwnerForProject(String projectId) {
      final p = _projects.firstWhere((x) => x.id == projectId);
      return _getOwnerById(p.currentOwnerId);
    }

    DropdownUser? newOwnerForProject(String projectId) {
      return _applyAll ? _bulkOwner : _projectNewOwners[projectId];
    }

    final changedProjectsCount = _selectedProjects.where((pid) {
      final cur = _projects.firstWhere((x) => x.id == pid).currentOwnerId;
      final nu = newOwnerForProject(pid)?.value;
      return nu != null && nu != cur;
    }).length;

    final isReasonValid = _reasonController.text.trim().length >= 5;
    final isOwnerSelected = _applyAll
        ? _bulkOwner != null
        : _selectedProjects.every((pid) => _projectNewOwners[pid] != null);
    final isValid =
        _selectedProjects.isNotEmpty && isOwnerSelected && isReasonValid;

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
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF3B82F6),
                  Color(0xFF6366F1),
                  Color(0xFF8B5CF6),
                ], // blue to indigo to violet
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
                    LucideIcons.user,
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
                        "Change Project-wise Owner",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "${widget.partnerIds.length} partners · ${_projects.length} projects · $changedProjectsCount to change",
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
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Same owner card
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _applyAll
                          ? const Color(0xFFEFF6FF)
                          : (isDark ? Colors.grey[900] : Colors.white),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _applyAll
                            ? const Color(0xFF93C5FD)
                            : (isDark
                                  ? Colors.grey[800]!
                                  : const Color(0xFFE2E8F0)),
                        width: 2,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        InkWell(
                          onTap: () => setState(() => _applyAll = !_applyAll),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 24,
                                height: 24,
                                child: Checkbox(
                                  value: _applyAll,
                                  onChanged: (v) =>
                                      setState(() => _applyAll = v ?? false),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Row(
                                      children: [
                                        Icon(
                                          LucideIcons.sparkles,
                                          size: 14,
                                          color: Colors.blue,
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          "Apply same owner to all selected",
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      "Fastest way when one person manages all projects",
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (_applyAll) ...[
                          const SizedBox(height: 10),
                          SingleSelectUserDropdown(
                            icon: LucideIcons.user,
                            label: "Bulk Owner",
                            accent: FilterAccent.blue,
                            users: _owners,
                            selected: _bulkOwner,
                            placeholder: "Pick owner for all projects...",
                            onChanged: (val) {
                              setState(() => _bulkOwner = val);
                            },
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Search + filter header
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          onChanged: (val) =>
                              setState(() => _searchQuery = val),
                          decoration: InputDecoration(
                            prefixIcon: const Icon(
                              LucideIcons.search,
                              size: 16,
                            ),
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
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Select all / Clear buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            setState(() {
                              _selectedProjects.clear();
                              _selectedProjects.addAll(
                                _projects.map((p) => p.id),
                              );
                            });
                          },
                          icon: const Icon(LucideIcons.check, size: 12),
                          label: const Text("Select all"),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.blue[700],
                            side: BorderSide(color: Colors.blue[200]!),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            setState(() {
                              _selectedProjects.clear();
                            });
                          },
                          icon: const Icon(LucideIcons.x, size: 12),
                          label: const Text("Clear"),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.grey[700],
                            side: BorderSide(color: Colors.grey[300]!),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDBEAFE),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFBFDBFE)),
                        ),
                        child: Text(
                          "${_selectedProjects.length}/${_projects.length}",
                          style: const TextStyle(
                            fontSize: 10,
                            color: Color(0xFF1D4ED8),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Project List
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filteredProjects.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final p = filteredProjects[index];
                      final isSel = _selectedProjects.contains(p.id);
                      final curOwner = currentOwnerForProject(p.id);
                      final newOwner = newOwnerForProject(p.id);
                      final isSame =
                          newOwner != null &&
                          newOwner.value == p.currentOwnerId;
                      final isChanged =
                          newOwner != null &&
                          newOwner.value != p.currentOwnerId;

                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: !isSel
                              ? Colors.grey[100]?.withAlpha(150)
                              : isChanged
                              ? const Color(0xFFECFDF5).withAlpha(50)
                              : isSame
                              ? const Color(0xFFFFFBEB).withAlpha(50)
                              : (isDark ? Colors.grey[900] : Colors.white),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: !isSel
                                ? (isDark
                                      ? Colors.grey[800]!
                                      : const Color(0xFFE2E8F0))
                                : isChanged
                                ? const Color(0xFF6EE7B7)
                                : isSame
                                ? const Color(0xFFFDE68A)
                                : (isDark
                                      ? Colors.grey[800]!
                                      : const Color(0xFFE2E8F0)),
                            width: 2,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Project select header
                            InkWell(
                              onTap: () {
                                setState(() {
                                  if (isSel) {
                                    _selectedProjects.remove(p.id);
                                  } else {
                                    _selectedProjects.add(p.id);
                                  }
                                });
                              },
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: Checkbox(
                                      value: isSel,
                                      onChanged: (v) {
                                        setState(() {
                                          if (v == true) {
                                            _selectedProjects.add(p.id);
                                          } else {
                                            _selectedProjects.remove(p.id);
                                          }
                                        });
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: p.color,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      p.letter,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          p.name,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const Text(
                                          "1 CP assignment",
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            if (isSel) ...[
                              const SizedBox(height: 10),
                              // Current Owner view
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "CURRENT OWNER",
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: const Color(0xFFE2E8F0),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          width: 18,
                                          height: 18,
                                          decoration: BoxDecoration(
                                            color: curOwner?.color,
                                            shape: BoxShape.circle,
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            curOwner?.name
                                                    .split(" ")
                                                    .map((s) => s[0])
                                                    .join("") ??
                                                "",
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 8,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          curOwner?.name ?? "",
                                          style: const TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          "· ${curOwner?.role ?? ""}",
                                          style: const TextStyle(
                                            fontSize: 9,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),

                              // New Owner input
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      const Text(
                                        "NEW OWNER",
                                        style: TextStyle(
                                          fontSize: 9,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blue,
                                        ),
                                      ),
                                      if (isChanged) ...[
                                        const SizedBox(width: 4),
                                        const Icon(
                                          LucideIcons.check,
                                          size: 10,
                                          color: Colors.green,
                                        ),
                                      ],
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  if (_applyAll)
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[50],
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: const Color(0xFFE2E8F0),
                                          style: BorderStyle.solid,
                                        ),
                                      ),
                                      child: _bulkOwner != null
                                          ? Row(
                                              children: [
                                                Container(
                                                  width: 20,
                                                  height: 20,
                                                  decoration: BoxDecoration(
                                                    color: _bulkOwner!.color,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  alignment: Alignment.center,
                                                  child: Text(
                                                    _bulkOwner!.name
                                                        .split(" ")
                                                        .map((s) => s[0])
                                                        .join(""),
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 8,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  _bulkOwner!.name,
                                                  style: const TextStyle(
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                const SizedBox(width: 4),
                                                const Text(
                                                  "(bulk)",
                                                  style: TextStyle(
                                                    fontSize: 9,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                              ],
                                            )
                                          : const Text(
                                              "Pick an owner above",
                                              style: TextStyle(
                                                fontSize: 10,
                                                color: Colors.grey,
                                                fontStyle: FontStyle.italic,
                                              ),
                                            ),
                                    )
                                  else
                                    SingleSelectUserDropdown(
                                      accent: FilterAccent.blue,
                                      users: _owners,
                                      selected: _projectNewOwners[p.id],
                                      placeholder: "Select new owner...",
                                      onChanged: (val) {
                                        setState(() {
                                          if (val != null) {
                                            _projectNewOwners[p.id] = val;
                                          }
                                        });
                                      },
                                    ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  // Reason for change
                  Row(
                    children: [
                      Text(
                        "Reason for change",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimaryOf(context),
                        ),
                      ),
                      const Text(
                        " *",
                        style: TextStyle(color: Colors.red, fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _reasonController,
                    maxLines: 3,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText:
                          "Why is this ownership being changed? (min 5 characters)",
                      hintStyle: TextStyle(fontSize: 11),
                      border: OutlineInputBorder(),
                    ),
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "${_reasonController.text.length}/500",
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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
                      padding: const EdgeInsets.symmetric(vertical: 12),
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
                    onPressed: !isValid
                        ? null
                        : () {
                            Navigator.of(context).pop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "Owner changed to ${_applyAll ? _bulkOwner?.name : 'selected owners'} for $changedProjectsCount projects",
                                ),
                              ),
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "Change Owner ($changedProjectsCount)",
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
