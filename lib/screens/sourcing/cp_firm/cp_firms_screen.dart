import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../constants/sourcing_data.dart';
import '../../../models/sourcing/sourcing_entities.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/sourcing/cp_firms/cp_firm_list_card.dart';
import '../../../widgets/sourcing/cp_firms/cp_firms_filter_bottom_sheet.dart';
import '../../../widgets/sourcing/cp_firms/cp_firms_selection_bar.dart';
import '../../../widgets/sourcing/sourcing_widgets.dart';
import '../../../widgets/sourcing/sheet/bulk_upload_sheet.dart';
import '../../../widgets/sourcing/sheet/edit_partner_sheet.dart';
import '../../../widgets/sourcing/sheet/update_projects_sheet.dart';
import '../../../widgets/sourcing/sheet/change_owner_sheet.dart';
import '../../../widgets/sourcing/sheet/schedule_meeting_sheet.dart';
import '../../../widgets/sourcing/sheet/send_email_sheet.dart';
import '../../../widgets/sourcing/sheet/send_whatsapp_sheet.dart';
import '../../../widgets/sourcing/sheet/confirm_action_sheet.dart';
import '../../../widgets/sourcing/sheet/add_cp_firm_sheet.dart';
import '../../../widgets/sourcing/draggable_fab.dart';
import '../../../widgets/button/header_button.dart';
import 'cp_firm_profile_screen.dart';

class SourcingCpFirmsScreen extends StatefulWidget {
  const SourcingCpFirmsScreen({super.key});

  @override
  State<SourcingCpFirmsScreen> createState() => _SourcingCpFirmsScreenState();
}

class _SourcingCpFirmsScreenState extends State<SourcingCpFirmsScreen> {
  late final Set<String> _expandedFirmIds;
  CpFirmsFilterState _filters = CpFirmsFilterState.initial;
  String _sortOption = 'Name (A-Z)';
  final Set<String> _selectedFirmIds = {};
  bool get _isSelectionMode => _selectedFirmIds.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _expandedFirmIds = SourcingData.cpFirms.map((firm) => firm.id).toSet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                Column(
                  children: [
                    SourcingHeader(
                      title: 'CP Firms',
                      subtitle: 'Manage CP organizations',
                      icon: LucideIcons.building2,
                      iconColor: AppTheme.emerald500,
                      iconGradient: AppTheme.sourcingCpFirmsGradient,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Builder(
                            builder: (buttonContext) => HeaderFilterButton(
                              onTap: () => _showSortMenu(buttonContext),
                              icon: LucideIcons.arrowUpDown,
                            ),
                          ),
                          const SizedBox(width: 8),
                          HeaderFilterButton(
                            onTap: _openFilterPopup,
                            activeCount: _filters.activeCount,
                            icon: LucideIcons.filter,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.only(bottom: 120),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Column(
                                children: [
                                  ..._filteredFirms.map(
                                    (firm) => CpFirmListCard(
                                      firm: firm,
                                      isExpanded: _expandedFirmIds.contains(
                                        firm.id,
                                      ),
                                      isSelected: _selectedFirmIds.contains(
                                        firm.id,
                                      ),
                                      isSelectionMode: _isSelectionMode,
                                      onLongPress: () {
                                        setState(() {
                                          if (_selectedFirmIds.contains(
                                            firm.id,
                                          )) {
                                            _selectedFirmIds.remove(firm.id);
                                          } else {
                                            _selectedFirmIds.add(firm.id);
                                          }
                                        });
                                      },
                                      onTap: () {
                                        setState(() {
                                          if (_selectedFirmIds.contains(
                                            firm.id,
                                          )) {
                                            _selectedFirmIds.remove(firm.id);
                                          } else {
                                            _selectedFirmIds.add(firm.id);
                                          }
                                        });
                                      },
                                      onToggleExpand: () => setState(() {
                                        if (_expandedFirmIds.contains(
                                          firm.id,
                                        )) {
                                          _expandedFirmIds.remove(firm.id);
                                        } else {
                                          _expandedFirmIds.add(firm.id);
                                        }
                                      }),
                                      onOpenProfile: () {
                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                SourcingCpFirmProfileScreen(
                                                  firm: firm,
                                                ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                if (_isSelectionMode)
                  (() {
                    final selectedFirms = _filteredFirms
                        .where((f) => _selectedFirmIds.contains(f.id))
                        .toList();
                    final allSelectedInactive =
                        selectedFirms.isNotEmpty &&
                        selectedFirms.every(
                          (f) => f.status == CPFirmStatus.inactive,
                        );
                    final allSelectedActive =
                        selectedFirms.isNotEmpty &&
                        selectedFirms.every(
                          (f) => f.status == CPFirmStatus.active,
                        );
                    final isSingleSelected = _selectedFirmIds.length == 1;

                    return CpFirmsSelectionBar(
                      selectedCount: _selectedFirmIds.length,
                      onClear: () {
                        setState(() {
                          _selectedFirmIds.clear();
                        });
                      },
                      onUpdate: isSingleSelected
                          ? () {
                              final ids = _selectedFirmIds.toList();
                              final names = selectedFirms
                                  .map((f) => f.name)
                                  .toList();
                              setState(() {
                                _selectedFirmIds.clear();
                              });
                              EditPartnerSheet.show(
                                context,
                                partnerIds: ids,
                                partnerNames: names,
                              );
                            }
                          : null,
                      onProjects: () {
                        final ids = _selectedFirmIds.toList();
                        final names = selectedFirms.map((f) => f.name).toList();
                        setState(() {
                          _selectedFirmIds.clear();
                        });
                        UpdateProjectsSheet.show(
                          context,
                          partnerIds: ids,
                          partnerNames: names,
                        );
                      },
                      onOwner: () {
                        final ids = _selectedFirmIds.toList();
                        final names = selectedFirms.map((f) => f.name).toList();
                        setState(() {
                          _selectedFirmIds.clear();
                        });
                        ChangeOwnerSheet.show(
                          context,
                          partnerIds: ids,
                          partnerNames: names,
                        );
                      },
                      onUpload: () {
                        setState(() {
                          _selectedFirmIds.clear();
                        });
                        BulkUploadSheet.show(context);
                      },
                      onMeeting: isSingleSelected
                          ? () {
                              final ids = _selectedFirmIds.toList();
                              final names = selectedFirms
                                  .map((f) => f.name)
                                  .toList();
                              setState(() {
                                _selectedFirmIds.clear();
                              });
                              ScheduleMeetingSheet.show(
                                context,
                                partnerIds: ids,
                                partnerNames: names,
                              );
                            }
                          : null,
                      onEmail: () {
                        final ids = _selectedFirmIds.toList();
                        final names = selectedFirms.map((f) => f.name).toList();
                        setState(() {
                          _selectedFirmIds.clear();
                        });
                        SendEmailSheet.show(
                          context,
                          partnerIds: ids,
                          partnerNames: names,
                        );
                      },
                      onWhatsApp: () {
                        final ids = _selectedFirmIds.toList();
                        final names = selectedFirms.map((f) => f.name).toList();
                        setState(() {
                          _selectedFirmIds.clear();
                        });
                        SendWhatsAppSheet.show(
                          context,
                          partnerIds: ids,
                          partnerNames: names,
                        );
                      },
                      onActivate: (isSingleSelected && allSelectedInactive)
                          ? () {
                              final ids = _selectedFirmIds.toList();
                              final names = selectedFirms
                                  .map((f) => f.name)
                                  .toList();
                              setState(() {
                                _selectedFirmIds.clear();
                              });
                              ConfirmActionSheet.show(
                                context,
                                kind: "activate",
                                partnerIds: ids,
                                partnerNames: names,
                              );
                            }
                          : null,
                      onDeactivate: (isSingleSelected && allSelectedActive)
                          ? () {
                              final ids = _selectedFirmIds.toList();
                              final names = selectedFirms
                                  .map((f) => f.name)
                                  .toList();
                              setState(() {
                                _selectedFirmIds.clear();
                              });
                              ConfirmActionSheet.show(
                                context,
                                kind: "deactivate",
                                partnerIds: ids,
                                partnerNames: names,
                              );
                            }
                          : null,
                      onBlock: allSelectedActive
                          ? () {
                              final ids = _selectedFirmIds.toList();
                              final names = selectedFirms
                                  .map((f) => f.name)
                                  .toList();
                              setState(() {
                                _selectedFirmIds.clear();
                              });
                              ConfirmActionSheet.show(
                                context,
                                kind: "block",
                                partnerIds: ids,
                                partnerNames: names,
                              );
                            }
                          : null,
                      onDelete: () {
                        final ids = _selectedFirmIds.toList();
                        final names = selectedFirms.map((f) => f.name).toList();
                        setState(() {
                          _selectedFirmIds.clear();
                        });
                        ConfirmActionSheet.show(
                          context,
                          kind: "delete",
                          partnerIds: ids,
                          partnerNames: names,
                        );
                      },
                    );
                  })(),
                if (!_isSelectionMode)
                  DraggableFab(
                    parentWidth: constraints.maxWidth,
                    parentHeight: constraints.maxHeight,
                    onTap: () {
                      AddCpFirmSheet.show(context);
                    },
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  // ignore: unused_element
  Widget _buildHeaderFilterButton(BuildContext context) {
    return InkWell(
      onTap: _openFilterPopup,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFE2E8F0),
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFCBD5E1)),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Icon(LucideIcons.filter, size: 16, color: Color(0xFF475569)),
            if (_filters.activeCount > 0)
              const Positioned(
                top: -2,
                right: -2,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppTheme.blue500,
                    shape: BoxShape.circle,
                  ),
                  child: SizedBox(width: 8, height: 8),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _openFilterPopup() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CpFirmsFilterBottomSheet(
        initial: _filters,
        onApply: (state) => setState(() => _filters = state),
      ),
    );
  }

  List<CPFirmModel> get _filteredFirms {
    final list = SourcingData.cpFirms.where((firm) {
      final search = _filters.search.toLowerCase();
      final matchesSearch =
          search.isEmpty ||
          firm.name.toLowerCase().contains(search) ||
          firm.id.toLowerCase().contains(search) ||
          firm.contact.toLowerCase().contains(search) ||
          firm.phone.toLowerCase().contains(search);

      final statusLabel = firm.status == CPFirmStatus.active
          ? 'Active'
          : 'Inactive';
      final matchesStatus =
          _filters.status == 'All Status' || _filters.status == statusLabel;

      return matchesSearch && matchesStatus;
    }).toList();

    if (_sortOption == 'Name (A-Z)') {
      list.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    } else if (_sortOption == 'Name (Z-A)') {
      list.sort((a, b) => b.name.toLowerCase().compareTo(a.name.toLowerCase()));
    } else if (_sortOption == 'Recently Added') {
      list.sort((a, b) => b.createdDate.compareTo(a.createdDate));
    } else if (_sortOption == 'Most Brokers') {
      list.sort((a, b) => b.activeBrokers.compareTo(a.activeBrokers));
    } else if (_sortOption == 'Most Site Visits') {
      list.sort((a, b) => b.siteVisits.compareTo(a.siteVisits));
    }

    return list;
  }

  void _showSortMenu(BuildContext context) {
    final RenderBox button = context.findRenderObject() as RenderBox;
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

    showMenu<void>(
      context: context,
      position: position,
      elevation: 8,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: AppTheme.cardOf(context),
      items: [
        CpFirmsSortPopupMenu(
          currentOption: _sortOption,
          onChanged: (option) {
            setState(() {
              _sortOption = option;
            });
          },
        ),
      ],
    );
  }
}

class CpFirmsSortPopupMenu extends PopupMenuEntry<void> {
  final String currentOption;
  final ValueChanged<String> onChanged;

  const CpFirmsSortPopupMenu({
    super.key,
    required this.currentOption,
    required this.onChanged,
  });

  @override
  double get height => 120.0;

  @override
  bool represents(void value) => false;

  @override
  State<CpFirmsSortPopupMenu> createState() => _CpFirmsSortPopupMenuState();
}

class _CpFirmsSortPopupMenuState extends State<CpFirmsSortPopupMenu> {
  late String _selectedOption;

  @override
  void initState() {
    super.initState();
    _selectedOption = widget.currentOption;
  }

  Widget _buildOption(String option) {
    final isSelected = _selectedOption == option;
    final isDark = AppTheme.isDark(context);

    return InkWell(
      onTap: () {
        setState(() {
          _selectedOption = option;
        });
        widget.onChanged(option);
        Navigator.of(context).pop();
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark
                    ? const Color(0xFF1E3A8A).withAlpha(100)
                    : const Color(0xFFEFF6FF))
              : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: isSelected ? const Color(0xFF2563EB) : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              option,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected
                    ? const Color(0xFF2563EB)
                    : AppTheme.textPrimaryOf(context),
              ),
            ),
            if (isSelected)
              const Icon(LucideIcons.check, size: 10, color: Color(0xFF2563EB)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 8, bottom: 8),
            child: Text(
              'SORT BY',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w900,
                color: AppTheme.textSecondaryOf(context).withAlpha(150),
                letterSpacing: 1.2,
              ),
            ),
          ),
          _buildOption('Name (A-Z)'),
          _buildOption('Name (Z-A)'),
          _buildOption('Recently Added'),
          _buildOption('Most Brokers'),
          _buildOption('Most Site Visits'),
        ],
      ),
    );
  }
}
