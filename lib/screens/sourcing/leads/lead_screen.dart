import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../constants/sourcing_data.dart';
import '../../../models/sourcing/sourcing_entities.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button/header_button.dart';
import '../../../widgets/sourcing/leads/leads_filter_bottom_sheet.dart';
import '../../../widgets/sourcing/leads/lead_list_card.dart';
import '../../../widgets/sourcing/leads/leads_selection_bar.dart';
import '../../../widgets/sourcing/leads/leads_bulk_action_sheet.dart';
import '../../../widgets/sourcing/leads/delete_leads_dialog.dart';
import 'lead_profile_screen.dart';

// ── Main Sourcing Lead Screen ──
class SourcingLeadScreen extends StatefulWidget {
  final String? initialLeadStage;
  final String? initialLeadStatus;
  const SourcingLeadScreen({super.key, this.initialLeadStage, this.initialLeadStatus});

  @override
  State<SourcingLeadScreen> createState() => _SourcingLeadScreenState();
}

class _SourcingLeadScreenState extends State<SourcingLeadScreen> {
  final List<SourcingLeadModel> _leads = List.from(SourcingData.leads);
  final Set<String> _expandedLeadIds = <String>{};
  final Set<String> _starredLeadIds = <String>{};
  final Set<String> _selectedLeadIds = {};
  bool get _isSelectionMode => _selectedLeadIds.isNotEmpty;
  String _quickFilterStage = '';
  String _quickFilterStatus = '';

  SourcingLeadFilterState _filters = const SourcingLeadFilterState();

  bool _dupOnly = false;
  bool _isExportOpen = false;
  @override
  void initState() {
    super.initState();
    // debugPrint('widget._initialLeadStage: ${widget.initialLeadStage}');
    _quickFilterStage = widget.initialLeadStage?.trim() ?? '';
    _quickFilterStatus = widget.initialLeadStatus?.trim() ?? '';
    debugPrint('_quickFilterStage: $_quickFilterStage, _quickFilterStatus: $_quickFilterStatus');
  }

  bool _matchesDate(String dateStr, String filterDateStr) {
    if (dateStr.isEmpty || filterDateStr.isEmpty) return false;
    try {
      final filterParts = filterDateStr.split('-');
      if (filterParts.length != 3) return false;
      final year = filterParts[0];
      final monthInt = int.parse(filterParts[1]);
      final dayInt = int.parse(filterParts[2]);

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
      final monthStr = months[monthInt - 1];

      final normDate = dateStr.toLowerCase();
      if (normDate.contains('/')) {
        final parts = normDate.split('/');
        if (parts.length >= 3) {
          final d = int.tryParse(parts[0]);
          final m = int.tryParse(parts[1]);
          final y = parts[2].split(' ')[0];
          return d == dayInt && m == monthInt && y == year;
        }
      }

      final tokens = normDate.split(RegExp(r'[\s,·]+'));
      bool hasYear = tokens.contains(year);
      bool hasMonth =
          tokens.contains(monthStr) ||
          tokens.any((t) => t.startsWith(monthStr));
      bool hasDay =
          tokens.contains(dayInt.toString()) || tokens.contains('0$dayInt');

      return hasYear && hasMonth && hasDay;
    } catch (_) {
      return false;
    }
  }

  DateTime _parseDateString(String dateStr) {
    if (dateStr.isEmpty) return DateTime(1970);
    try {
      final cleanStr = dateStr.replaceAll(',', '').trim();
      final parts = cleanStr.split(RegExp(r'\s+'));
      if (parts.length >= 4) {
        final months = {
          'jan': 1,
          'feb': 2,
          'mar': 3,
          'apr': 4,
          'may': 5,
          'jun': 6,
          'jul': 7,
          'aug': 8,
          'sep': 9,
          'oct': 10,
          'nov': 11,
          'dec': 12,
        };
        final month = months[parts[0].toLowerCase()] ?? 1;
        final day = int.parse(parts[1]);
        final year = int.parse(parts[2]);
        final timeStr = parts[3];
        final timeParts = timeStr.split(':');
        int hour = int.parse(timeParts[0]);
        final minute = int.parse(timeParts[1]);
        if (parts.length >= 5 && parts[4].toLowerCase() == 'pm' && hour < 12) {
          hour += 12;
        }
        if (parts.length >= 5 && parts[4].toLowerCase() == 'am' && hour == 12) {
          hour = 0;
        }
        return DateTime(year, month, day, hour, minute);
      }
    } catch (_) {}
    return DateTime(1970);
  }

  List<SourcingLeadModel> get _filteredLeads {
    var list = _leads.where((lead) {
      // Search Query
      if (_filters.search.isNotEmpty) {
        final q = _filters.search.toLowerCase();
        final matches =
            lead.firstName.toLowerCase().contains(q) ||
            lead.lastName.toLowerCase().contains(q) ||
            lead.phone.contains(q) ||
            lead.id.toLowerCase().contains(q);
        if (!matches) return false;
      }

      // Stage Filter
      if (_filters.stages.isNotEmpty && !_filters.stages.contains(lead.stage)) {
        return false;
      }

      // Quick Filter Stage (from dashboard slice tap)
      if (_quickFilterStage.isNotEmpty) {
        if (lead.stage.toLowerCase() != _quickFilterStage.toLowerCase()) {
          return false;
        }
      }

      // Quick Filter Status (from dashboard slice tap)
      if (_quickFilterStatus.isNotEmpty) {
        if (lead.leadStatus.toLowerCase() != _quickFilterStatus.toLowerCase() &&
            lead.status.toLowerCase() != _quickFilterStatus.toLowerCase()) {
          return false;
        }
      }

      // Project Filter
      if (_filters.projects.isNotEmpty &&
          !_filters.projects.contains(lead.project)) {
        return false;
      }

      // Activity Type Filter
      if (_filters.activities.isNotEmpty) {
        final hasMatch = lead.activities.any((activity) {
          return _filters.activities.any((filterAct) {
            final f = filterAct.toLowerCase();
            final a = activity.type.toLowerCase();
            if (f == 'incoming call') {
              return a.contains('incoming') || a.contains('inbound');
            }
            if (f == 'outgoing call') {
              return a.contains('outbound') || a.contains('outgoing');
            }
            if (f == 'missed call') return a.contains('missed');
            return a.contains(f);
          });
        });
        if (!hasMatch) return false;
      }

      // Status Filter
      if (_filters.statuses.isNotEmpty &&
          !_filters.statuses.contains(lead.leadStatus) &&
          !_filters.statuses.contains(lead.status)) {
        return false;
      }

      // Source Filter
      if (_filters.sources.isNotEmpty &&
          !_filters.sources.contains(lead.source)) {
        return false;
      }

      // Sub-Source Filter
      if (_filters.subSources.isNotEmpty &&
          !_filters.subSources.contains(lead.subSource)) {
        return false;
      }

      // Lead Owner Filter
      if (_filters.owners.isNotEmpty &&
          !_filters.owners.contains(lead.leadOwner)) {
        return false;
      }

      // Created By Filter
      if (_filters.createdBy.isNotEmpty &&
          !_filters.createdBy.contains(lead.createdBy)) {
        return false;
      }

      // Channel Partner Filter
      if (_filters.channelPartners.isNotEmpty &&
          !_filters.channelPartners.contains(lead.subSource)) {
        return false;
      }

      // Sourcing Executive Filter (using leadOwner)
      if (_filters.sourcingExecutives.isNotEmpty &&
          !_filters.sourcingExecutives.contains(lead.leadOwner)) {
        return false;
      }

      // Modified By Filter
      if (_filters.modifiedBy.isNotEmpty &&
          !_filters.modifiedBy.contains(lead.modifiedBy)) {
        return false;
      }

      // Last Activity Date Filter
      if (_filters.lastActivityDate.isNotEmpty) {
        if (!_matchesDate(lead.lastActivity, _filters.lastActivityDate)) {
          return false;
        }
      }

      // Created Range Filter
      if (_filters.createdRange.isNotEmpty) {
        if (!_matchesDate(lead.createdOn, _filters.createdRange)) {
          return false;
        }
      }

      // Modified Range Filter
      if (_filters.modifiedRange.isNotEmpty) {
        if (!_matchesDate(lead.modifiedOn, _filters.modifiedRange)) {
          return false;
        }
      }

      // Follow-Up Range Filter
      if (_filters.followUpRange.isNotEmpty) {
        final hasFollowUp =
            lead.tasks.any(
              (t) => _matchesDate(t.dueDate, _filters.followUpRange),
            ) ||
            lead.activities.any(
              (a) =>
                  a.due != null && _matchesDate(a.due!, _filters.followUpRange),
            );
        if (!hasFollowUp) return false;
      }

      // Duplicates Only Filter
      if (_dupOnly && lead.duplicates.isEmpty) {
        return false;
      }

      return true;
    }).toList();

    // Sorting
    list.sort((a, b) {
      int cmp = 0;
      switch (_filters.sortField) {
        case 'Lead ID':
          final aId = int.tryParse(a.id.replaceAll('#', '')) ?? 0;
          final bId = int.tryParse(b.id.replaceAll('#', '')) ?? 0;
          cmp = aId.compareTo(bId);
          break;
        case 'Name':
          final aName = '${a.firstName} ${a.lastName}'.toLowerCase();
          final bName = '${b.firstName} ${b.lastName}'.toLowerCase();
          cmp = aName.compareTo(bName);
          break;
        case 'Stage':
          cmp = a.stage.toLowerCase().compareTo(b.stage.toLowerCase());
          break;
        case 'Created Date':
          cmp = _parseDateString(
            a.createdOn,
          ).compareTo(_parseDateString(b.createdOn));
          break;
        case 'Modified Date':
          cmp = _parseDateString(
            a.modifiedOn,
          ).compareTo(_parseDateString(b.modifiedOn));
          break;
        default:
          final aId = int.tryParse(a.id.replaceAll('#', '')) ?? 0;
          final bId = int.tryParse(b.id.replaceAll('#', '')) ?? 0;
          cmp = aId.compareTo(bId);
      }
      return _filters.sortAscending ? cmp : -cmp;
    });

    return list;
  }

  int get _totalDuplicates {
    return _leads.fold(0, (sum, item) => sum + item.duplicates.length);
  }

  @override
  Widget build(BuildContext context) {
    final textSecondary = AppTheme.textSecondaryOf(context);

    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
              children: [
                // Header Row
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color.fromARGB(255, 56, 76, 254),
                                    Color.fromARGB(255, 29, 114, 225),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                LucideIcons.palette,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'Leads',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.textPrimaryOf(
                                            context,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppTheme.sourcingPartners
                                              .withAlpha(20),
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                          border: Border.all(
                                            color: AppTheme.sourcingPartners
                                                .withAlpha(50),
                                          ),
                                        ),
                                        child: Text(
                                          '${_leads.length}',
                                          style: const TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color: AppTheme.sourcingPartners,
                                          ),
                                        ),
                                      ),
                                      if (_totalDuplicates > 0) ...[
                                        const SizedBox(width: 6),
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              _dupOnly = !_dupOnly;
                                            });
                                          },
                                          child: AnimatedContainer(
                                            duration: const Duration(
                                              milliseconds: 200,
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 6,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: _dupOnly
                                                  ? AppTheme.rose500
                                                  : AppTheme.rose500.withAlpha(
                                                      20,
                                                    ),
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              border: Border.all(
                                                color: AppTheme.rose500
                                                    .withAlpha(80),
                                              ),
                                            ),
                                            child: Row(
                                              children: [
                                                Icon(
                                                  LucideIcons.copy,
                                                  size: 8,
                                                  color: _dupOnly
                                                      ? Colors.white
                                                      : AppTheme.rose500,
                                                ),
                                                const SizedBox(width: 3),
                                                Text(
                                                  '$_totalDuplicates dups',
                                                  style: TextStyle(
                                                    fontSize: 8,
                                                    fontWeight: FontWeight.bold,
                                                    color: _dupOnly
                                                        ? Colors.white
                                                        : AppTheme.rose500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                  Text(
                                    _filteredLeads.length != _leads.length
                                        ? '${_filteredLeads.length} filtered'
                                        : 'All leads',
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Builder(
                            builder: (buttonContext) {
                              return HeaderFilterButton(
                                onTap: () => _showSortMenu(buttonContext),
                                // activeCount: _filters.activeCount,
                                icon: LucideIcons.arrowUpDown,
                              );
                            },
                          ),
                          // Sort Button
                          /* Builder(
                            builder: (buttonContext) {
                              final isDark = AppTheme.isDark(context);
                              final sortBg = isDark
                                  ? const Color(0xFF1E3A8A).withAlpha(150)
                                  : const Color(0xFFEFF6FF);
                              final sortBorder = isDark
                                  ? const Color(0xFF334155)
                                  : const Color(0xFFE2E8F0);
                              final sortIconColor = isDark
                                  ? const Color(0xFF60A5FA)
                                  : const Color(0xFF2563EB);

                              return GestureDetector(
                                onTap: () => _showSortMenu(buttonContext),
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: sortBg,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: sortBorder,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Icon(
                                    LucideIcons.arrowUpDown,
                                    size: 16,
                                    color: sortIconColor,
                                  ),
                                ),
                              );
                            },
                          ),
                           */
                          const SizedBox(width: 8),
                          Builder(
                            builder: (buttonContext) {
                              return HeaderFilterButton(
                                onTap: () => _showExportMenu(buttonContext),
                                // activeCount: _filters.activeCount,
                                icon: LucideIcons.download,
                              );
                            },
                          ),
                          // Export Button
                          /*  Builder(
                            builder: (buttonContext) {
                              final isDark = AppTheme.isDark(context);
                              final exportBg = _isExportOpen
                                  ? (isDark
                                        ? const Color(0xFF7C2D12).withAlpha(150)
                                        : const Color(0xFFFFF7ED))
                                  : (isDark
                                        ? const Color(0xFF1E293B)
                                        : Colors.white);
                              final exportBorder = _isExportOpen
                                  ? const Color(0xFFFDBA74)
                                  : (isDark
                                        ? const Color(0xFF334155)
                                        : const Color(0xFFE2E8F0));
                              final exportIconColor = _isExportOpen
                                  ? const Color(0xFFEA580C)
                                  : AppTheme.textSecondaryOf(context);

                              return GestureDetector(
                                onTap: () => _showExportMenu(buttonContext),
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: exportBg,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: exportBorder,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Icon(
                                    LucideIcons.download,
                                    size: 16,
                                    color: exportIconColor,
                                  ),
                                ),
                              );
                            },
                          ),
                           */
                          const SizedBox(width: 8),

                          // Filter Button
                          HeaderFilterButton(
                            onTap: _openFilterPopup,
                            activeCount: _filters.activeCount,
                            icon: LucideIcons.filter,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),

                // Main Leads List
                Expanded(
                  child: _filteredLeads.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                LucideIcons.target,
                                size: 48,
                                color: textSecondary.withAlpha(100),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No leads found',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: textSecondary,
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.only(
                            left: 16,
                            right: 16,
                            bottom: 120,
                          ),
                          itemCount: _filteredLeads.length,
                          itemBuilder: (context, index) {
                            final lead = _filteredLeads[index];
                            final isExpanded = _expandedLeadIds.contains(
                              lead.id,
                            );
                            final isStarred = _starredLeadIds.contains(lead.id);

                            return LeadListCard(
                              lead: lead,
                              isExpanded: isExpanded,
                              isStarred: isStarred,
                              isSelected: _selectedLeadIds.contains(lead.id),
                              isSelectionMode: _isSelectionMode,
                              onLongPress: () {
                                setState(() {
                                  if (_selectedLeadIds.contains(lead.id)) {
                                    _selectedLeadIds.remove(lead.id);
                                  } else {
                                    _selectedLeadIds.add(lead.id);
                                  }
                                });
                              },
                              onTap: () {
                                setState(() {
                                  if (_selectedLeadIds.contains(lead.id)) {
                                    _selectedLeadIds.remove(lead.id);
                                  } else {
                                    _selectedLeadIds.add(lead.id);
                                  }
                                });
                              },
                              onToggleExpand: () {
                                setState(() {
                                  if (isExpanded) {
                                    _expandedLeadIds.remove(lead.id);
                                  } else {
                                    _expandedLeadIds.add(lead.id);
                                  }
                                });
                              },
                              onToggleStar: () {
                                setState(() {
                                  if (isStarred) {
                                    _starredLeadIds.remove(lead.id);
                                  } else {
                                    _starredLeadIds.add(lead.id);
                                  }
                                });
                              },
                              onOpenProfile: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        SourcingLeadProfileScreen(lead: lead),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
            if (_isSelectionMode)
              LeadsSelectionBar(
                selectedCount: _selectedLeadIds.length,
                onClear: () {
                  setState(() {
                    _selectedLeadIds.clear();
                  });
                },
                onChangeProject: () =>
                    _openBulkAction(LeadsBulkActionType.changeProject),
                onChangeOwner: () =>
                    _openBulkAction(LeadsBulkActionType.changeOwner),
                onAssignTo: () => _openBulkAction(LeadsBulkActionType.assignTo),
                onChangeSource: () =>
                    _openBulkAction(LeadsBulkActionType.changeSource),
                onEmail: () => _openBulkAction(LeadsBulkActionType.email),
                onSms: () => _openBulkAction(LeadsBulkActionType.sms),
                onWhatsApp: () => _openBulkAction(LeadsBulkActionType.whatsApp),
                onAddActivity: () =>
                    _openBulkAction(LeadsBulkActionType.addActivity),
                onAddTask: () => _openBulkAction(LeadsBulkActionType.addTask),
                onClone: () => _openBulkAction(LeadsBulkActionType.clone),
                onDelete: () {
                  final selectedLeads = _leads
                      .where((l) => _selectedLeadIds.contains(l.id))
                      .toList();
                  DeleteLeadsDialog.show(
                    context,
                    leads: selectedLeads,
                    onDeleteConfirmed: () {
                      setState(() {
                        _leads.removeWhere(
                          (l) => _selectedLeadIds.contains(l.id),
                        );
                        _selectedLeadIds.clear();
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Deleted ${selectedLeads.length} lead(s)',
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  void _openBulkAction(LeadsBulkActionType actionType) {
    final selectedLeads = _leads
        .where((l) => _selectedLeadIds.contains(l.id))
        .toList();
    LeadsBulkActionSheet.show(
      context,
      actionType: actionType,
      leads: selectedLeads,
      onSubmit: (result) {
        setState(() {
          _selectedLeadIds.clear();
        });
        final type = result["actionType"] as LeadsBulkActionType;
        final leadIds = result["leadIds"] as List<String>;
        if (type == LeadsBulkActionType.delete) {
          setState(() {
            _leads.removeWhere((l) => leadIds.contains(l.id));
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Deleted ${leadIds.length} lead(s)')),
          );
        } else if (type == LeadsBulkActionType.changeProject) {
          final newProj = result["targetProject"] as String;
          setState(() {
            for (var i = 0; i < _leads.length; i++) {
              if (leadIds.contains(_leads[i].id)) {
                final old = _leads[i];
                _leads[i] = SourcingLeadModel(
                  id: old.id,
                  firstName: old.firstName,
                  middleName: old.middleName,
                  lastName: old.lastName,
                  phone: old.phone,
                  altPhone: old.altPhone,
                  email: old.email,
                  altEmail: old.altEmail,
                  stage: old.stage,
                  status: old.status,
                  leadStatus: old.leadStatus,
                  maritalStatus: old.maritalStatus,
                  dob: old.dob,
                  nationality: old.nationality,
                  gender: old.gender,
                  project: newProj,
                  source: old.source,
                  subSource: old.subSource,
                  budget: old.budget,
                  projectType: old.projectType,
                  reasonForBuying: old.reasonForBuying,
                  unitType: old.unitType,
                  unitArea: old.unitArea,
                  preferredLocation: old.preferredLocation,
                  purchaseTimeframe: old.purchaseTimeframe,
                  expectedPossession: old.expectedPossession,
                  residentialAddress: old.residentialAddress,
                  permanentAddress: old.permanentAddress,
                  pinCode: old.pinCode,
                  country: old.country,
                  state: old.state,
                  city: old.city,
                  profession: old.profession,
                  industry: old.industry,
                  income: old.income,
                  organization: old.organization,
                  designation: old.designation,
                  companyWebsite: old.companyWebsite,
                  companyAddress: old.companyAddress,
                  panNumber: old.panNumber,
                  aadhaarNumber: old.aadhaarNumber,
                  leadOwner: old.leadOwner,
                  createdBy: old.createdBy,
                  createdOn: old.createdOn,
                  modifiedBy: old.modifiedBy,
                  modifiedOn: old.modifiedOn,
                  lastActivity: old.lastActivity,
                  duplicates: old.duplicates,
                  activities: old.activities,
                  tasks: old.tasks,
                  notes: old.notes,
                  documents: old.documents,
                );
              }
            }
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Project updated to $newProj for ${leadIds.length} lead(s)',
              ),
            ),
          );
        } else if (type == LeadsBulkActionType.changeOwner) {
          final newOwner = result["newOwner"] as String;
          setState(() {
            for (var i = 0; i < _leads.length; i++) {
              if (leadIds.contains(_leads[i].id)) {
                final old = _leads[i];
                _leads[i] = SourcingLeadModel(
                  id: old.id,
                  firstName: old.firstName,
                  middleName: old.middleName,
                  lastName: old.lastName,
                  phone: old.phone,
                  altPhone: old.altPhone,
                  email: old.email,
                  altEmail: old.altEmail,
                  stage: old.stage,
                  status: old.status,
                  leadStatus: old.leadStatus,
                  maritalStatus: old.maritalStatus,
                  dob: old.dob,
                  nationality: old.nationality,
                  gender: old.gender,
                  project: old.project,
                  source: old.source,
                  subSource: old.subSource,
                  budget: old.budget,
                  projectType: old.projectType,
                  reasonForBuying: old.reasonForBuying,
                  unitType: old.unitType,
                  unitArea: old.unitArea,
                  preferredLocation: old.preferredLocation,
                  purchaseTimeframe: old.purchaseTimeframe,
                  expectedPossession: old.expectedPossession,
                  residentialAddress: old.residentialAddress,
                  permanentAddress: old.permanentAddress,
                  pinCode: old.pinCode,
                  country: old.country,
                  state: old.state,
                  city: old.city,
                  profession: old.profession,
                  industry: old.industry,
                  income: old.income,
                  organization: old.organization,
                  designation: old.designation,
                  companyWebsite: old.companyWebsite,
                  companyAddress: old.companyAddress,
                  panNumber: old.panNumber,
                  aadhaarNumber: old.aadhaarNumber,
                  leadOwner: newOwner,
                  createdBy: old.createdBy,
                  createdOn: old.createdOn,
                  modifiedBy: old.modifiedBy,
                  modifiedOn: old.modifiedOn,
                  lastActivity: old.lastActivity,
                  duplicates: old.duplicates,
                  activities: old.activities,
                  tasks: old.tasks,
                  notes: old.notes,
                  documents: old.documents,
                );
              }
            }
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Owner changed to $newOwner for ${leadIds.length} lead(s)',
              ),
            ),
          );
        } else if (type == LeadsBulkActionType.clone) {
          setState(() {
            final List<SourcingLeadModel> clonedList = [];
            for (var l in _leads) {
              if (leadIds.contains(l.id)) {
                final cloned = SourcingLeadModel(
                  id: '#${DateTime.now().microsecondsSinceEpoch % 100000}',
                  firstName: '${l.firstName} (Clone)',
                  middleName: l.middleName,
                  lastName: l.lastName,
                  phone: l.phone,
                  altPhone: l.altPhone,
                  email: l.email,
                  altEmail: l.altEmail,
                  stage: result["cloneStage"] ?? l.stage,
                  status: l.status,
                  leadStatus: l.leadStatus,
                  maritalStatus: l.maritalStatus,
                  dob: l.dob,
                  nationality: l.nationality,
                  gender: l.gender,
                  project: result["targetProject"] ?? l.project,
                  source: l.source,
                  subSource: l.subSource,
                  budget: l.budget,
                  projectType: l.projectType,
                  reasonForBuying: l.reasonForBuying,
                  unitType: l.unitType,
                  unitArea: l.unitArea,
                  preferredLocation: l.preferredLocation,
                  purchaseTimeframe: l.purchaseTimeframe,
                  expectedPossession: l.expectedPossession,
                  residentialAddress: l.residentialAddress,
                  permanentAddress: l.permanentAddress,
                  pinCode: l.pinCode,
                  country: l.country,
                  state: l.state,
                  city: l.city,
                  profession: l.profession,
                  industry: l.industry,
                  income: l.income,
                  organization: l.organization,
                  designation: l.designation,
                  companyWebsite: l.companyWebsite,
                  companyAddress: l.companyAddress,
                  panNumber: l.panNumber,
                  aadhaarNumber: l.aadhaarNumber,
                  leadOwner: result["newOwner"] == "Assign to Me"
                      ? "Current User"
                      : l.leadOwner,
                  createdBy: l.createdBy,
                  createdOn: l.createdOn,
                  modifiedBy: l.modifiedBy,
                  modifiedOn: l.modifiedOn,
                  lastActivity: l.lastActivity,
                  duplicates: l.duplicates,
                  activities: l.activities,
                  tasks: l.tasks,
                  notes: l.notes,
                  documents: l.documents,
                );
                clonedList.add(cloned);
              }
            }
            _leads.addAll(clonedList);
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Cloned ${leadIds.length} lead(s) successfully'),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Bulk action "${type.name}" completed for ${leadIds.length} lead(s)',
              ),
            ),
          );
        }
      },
    );
  }

  void _showSortMenu(BuildContext context) {
    final RenderBox button = context.findRenderObject() as RenderBox;
    final RenderBox overlay =
        Navigator.of(context).overlay!.context.findRenderObject() as RenderBox;

    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromPoints(
        button.localToGlobal(Offset.zero, ancestor: overlay),
        button.localToGlobal(
          button.size.bottomRight(Offset.zero),
          ancestor: overlay,
        ),
      ),
      Offset.zero & overlay.size,
    );

    showMenu<void>(
      context: context,
      position: position,
      elevation: 8,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: AppTheme.cardOf(context),
      items: [
        CustomSortPopupMenu(
          currentField: _filters.sortField,
          isAscending: _filters.sortAscending,
          onChanged: (field, isAsc) {
            setState(() {
              _filters = _filters.copyWith(
                sortField: field,
                sortAscending: isAsc,
              );
            });
          },
        ),
      ],
    );
  }

  void _showExportMenu(BuildContext buttonContext) async {
    final RenderBox button = buttonContext.findRenderObject() as RenderBox;
    final RenderBox overlay =
        Navigator.of(context).overlay!.context.findRenderObject() as RenderBox;

    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromPoints(
        button.localToGlobal(
          Offset(0, button.size.height + 4),
          ancestor: overlay,
        ),
        button.localToGlobal(
          button.size.bottomRight(Offset(0, 4)),
          ancestor: overlay,
        ),
      ),
      Offset.zero & overlay.size,
    );

    setState(() => _isExportOpen = true);

    final isDark = AppTheme.isDark(context);
    final menuBg = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;
    final subTextColor = isDark ? Colors.grey[400] : Colors.grey[600];

    final result = await showMenu<String>(
      context: context,
      position: position,
      elevation: 8,
      shadowColor: Colors.black.withAlpha(isDark ? 80 : 30),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
          width: 1,
        ),
      ),
      color: menuBg,
      items: [
        PopupMenuItem<String>(
          enabled: false,
          child: Row(
            children: [
              const Icon(
                LucideIcons.download,
                color: Color(0xFFEA580C),
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(
                'Export ${_filteredLeads.length} leads',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
        PopupMenuDivider(height: 1),
        PopupMenuItem<String>(
          value: 'excel',
          child: Row(
            children: [
              const Icon(
                LucideIcons.fileSpreadsheet,
                color: Color(0xFF10B981),
                size: 20,
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Excel',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '.xlsx with all columns',
                    style: TextStyle(fontSize: 10, color: subTextColor),
                  ),
                ],
              ),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'csv',
          child: Row(
            children: [
              const Icon(
                LucideIcons.fileText,
                color: Color(0xFF3B82F6),
                size: 20,
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'CSV',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Plain comma separated',
                    style: TextStyle(fontSize: 10, color: subTextColor),
                  ),
                ],
              ),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'pdf',
          child: Row(
            children: [
              const Icon(
                LucideIcons.fileText,
                color: Color(0xFFEF4444),
                size: 20,
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'PDF',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Print-ready report',
                    style: TextStyle(fontSize: 10, color: subTextColor),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );

    if (mounted) {
      setState(() => _isExportOpen = false);
    }

    if (result != null && mounted) {
      final textMap = {'excel': 'Excel', 'csv': 'CSV', 'pdf': 'PDF'};
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Exporting leads as ${textMap[result]}...')),
      );
    }
  }

  void _openFilterDrawer(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return LeadsFilterBottomSheet(
          initialFilters: _filters,
          onApply: (applied) {
            setState(() {
              _filters = applied;
            });
          },
        );
      },
    );
  }

  void _openFilterPopup() {
    _openFilterDrawer(context);
  }
}

// ── Custom Sort Popup Menu ──
class CustomSortPopupMenu extends PopupMenuEntry<void> {
  final String currentField;
  final bool isAscending;
  final Function(String field, bool isAscending) onChanged;

  const CustomSortPopupMenu({
    super.key,
    required this.currentField,
    required this.isAscending,
    required this.onChanged,
  });

  @override
  double get height => 240.0;

  @override
  bool represents(void value) => false;

  @override
  State<CustomSortPopupMenu> createState() => _CustomSortPopupMenuState();
}

class _CustomSortPopupMenuState extends State<CustomSortPopupMenu> {
  late String _selectedField;
  late bool _isAscending;

  @override
  void initState() {
    super.initState();
    _selectedField = widget.currentField;
    _isAscending = widget.isAscending;
  }

  Widget _buildOptionRow({
    required String fieldName,
    required IconData icon,
    required String label,
    Color? iconColor,
    Widget? prefixWidget,
  }) {
    final isSelected = _selectedField == fieldName;
    final isDark = AppTheme.isDark(context);
    final textPrimary = AppTheme.textPrimaryOf(context);
    final hoverColor = isDark
        ? const Color(0xFF334155)
        : const Color(0xFFF1F5F9);

    return InkWell(
      onTap: () {
        setState(() {
          _selectedField = fieldName;
        });
        widget.onChanged(_selectedField, _isAscending);
        Navigator.of(context).pop();
      },
      borderRadius: BorderRadius.circular(4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: isSelected ? hoverColor : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children: [
            if (prefixWidget != null)
              prefixWidget
            else
              Icon(
                icon,
                size: 12,
                color: iconColor ?? AppTheme.textSecondaryOf(context),
              ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: textPrimary,
                ),
              ),
            ),
            if (fieldName == 'Lead ID' && isSelected) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF475569)
                      : const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  _isAscending ? 'A→Z' : 'Z→A',
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : const Color(0xFF475569),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme.isDark(context);
    final textPrimary = AppTheme.textPrimaryOf(context);

    return SizedBox(
      width: 250,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Icon(
                  LucideIcons.arrowUpDown,
                  size: 14,
                  color: isDark ? Colors.white70 : const Color(0xFF475569),
                ),
                const SizedBox(width: 8),
                Text(
                  'Sort by',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: textPrimary,
                  ),
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Column(
              children: [
                _buildOptionRow(
                  fieldName: 'Lead ID',
                  icon: LucideIcons.hash,
                  label: 'Lead ID',
                  prefixWidget: Container(
                    width: 12,
                    alignment: Alignment.center,
                    child: Text(
                      '#',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: isDark
                            ? const Color(0xFF94A3B8)
                            : const Color(0xFF64748B),
                      ),
                    ),
                  ),
                ),
                _buildOptionRow(
                  fieldName: 'Name',
                  icon: LucideIcons.type,
                  label: 'Name',
                  prefixWidget: Container(
                    width: 12,
                    alignment: Alignment.center,
                    child: const Text(
                      'T',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF10B981),
                      ),
                    ),
                  ),
                ),
                _buildOptionRow(
                  fieldName: 'Stage',
                  icon: LucideIcons.barChart,
                  label: 'Stage',
                  iconColor: const Color(0xFFF59E0B),
                ),
                _buildOptionRow(
                  fieldName: 'Created Date',
                  icon: LucideIcons.calendar,
                  label: 'Created Date',
                  iconColor: const Color(0xFF8B5CF6),
                ),
                _buildOptionRow(
                  fieldName: 'Modified Date',
                  icon: LucideIcons.calendar,
                  label: 'Modified Date',
                  iconColor: const Color(0xFFEF4444),
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _isAscending = true;
                      });
                      widget.onChanged(_selectedField, _isAscending);
                      Navigator.of(context).pop();
                    },
                    borderRadius: BorderRadius.circular(4),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        color: _isAscending
                            ? const Color(0xFFFE3856)
                            : (isDark
                                  ? const Color(0xFF334155)
                                  : const Color(0xFFF1F5F9)),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            LucideIcons.arrowUp,
                            size: 12,
                            color: _isAscending
                                ? Colors.white
                                : (isDark
                                      ? Colors.white70
                                      : const Color(0xFF475569)),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Ascending',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: _isAscending
                                  ? Colors.white
                                  : (isDark
                                        ? Colors.white70
                                        : const Color(0xFF475569)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _isAscending = false;
                      });
                      widget.onChanged(_selectedField, _isAscending);
                      Navigator.of(context).pop();
                    },
                    borderRadius: BorderRadius.circular(4),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        color: !_isAscending
                            ? const Color(0xFFFE3856)
                            : (isDark
                                  ? const Color(0xFF334155)
                                  : const Color(0xFFF1F5F9)),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            LucideIcons.arrowDown,
                            size: 12,
                            color: !_isAscending
                                ? Colors.white
                                : (isDark
                                      ? Colors.white70
                                      : const Color(0xFF475569)),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Descending',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: !_isAscending
                                  ? Colors.white
                                  : (isDark
                                        ? Colors.white70
                                        : const Color(0xFF475569)),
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
        ],
      ),
    );
  }
}
