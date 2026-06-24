import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../constants/sourcing_data.dart';
import '../../../models/sourcing/sourcing_entities.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/sourcing/partners/partners_filter_bottom_sheet.dart';
import '../../../widgets/sourcing/partners/partner_list_card.dart';
import '../../../widgets/sourcing/partners/partners_selection_bar.dart';
import '../../../widgets/sourcing/partners/add_channel_partner_sheet.dart';
import '../../../widgets/sourcing/draggable_fab.dart';
import '../../../widgets/sourcing/sourcing_widgets.dart';
import '../../../widgets/button/header_button.dart';
import '../../../widgets/sourcing/sheet/bulk_upload_sheet.dart';
import '../../../widgets/sourcing/sheet/edit_partner_sheet.dart';
import '../../../widgets/sourcing/sheet/update_projects_sheet.dart';
import '../../../widgets/sourcing/sheet/change_owner_sheet.dart';
import '../../../widgets/sourcing/sheet/schedule_meeting_sheet.dart';
import '../../../widgets/sourcing/sheet/send_email_sheet.dart';
import '../../../widgets/sourcing/sheet/send_whatsapp_sheet.dart';
import '../../../widgets/sourcing/sheet/confirm_action_sheet.dart';
import 'channel_partner_profile_screen.dart';

class SourcingPartnersScreen extends StatefulWidget {
  const SourcingPartnersScreen({super.key});

  @override
  State<SourcingPartnersScreen> createState() => _SourcingPartnersScreenState();
}

class _SourcingPartnersScreenState extends State<SourcingPartnersScreen> {
  PartnersFilterState _filters = PartnersFilterState.initial;
  String _sortOption = 'Name (A-Z)';
  late final Set<String> _expandedPartnerIds;
  final Set<String> _selectedPartnerIds = {};
  bool get _isSelectionMode => _selectedPartnerIds.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _expandedPartnerIds = SourcingData.channelPartners
        .map((partner) => partner.id)
        .toSet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final selectedPartners = _filteredPartners
                .where((p) => _selectedPartnerIds.contains(p.id))
                .toList();
            final allSelectedInactive =
                selectedPartners.isNotEmpty &&
                selectedPartners.every(
                  (p) => p.status == PartnerStatus.inactive,
                );
            final isSingleSelected = _selectedPartnerIds.length == 1;

            return Stack(
              children: [
                Column(
                  children: [
                    SourcingHeader(
                      title: 'Channel Partners',
                      subtitle: 'Track partner performance',
                      icon: LucideIcons.users,
                      iconGradient: const [
                        Color(0xFF8B5CF6),
                        Color(0xFF9333EA),
                      ], // violet to purple
                      trailing: _buildHeaderActions(context),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: _filteredPartners.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    LucideIcons.users,
                                    size: 48,
                                    color: AppTheme.textSecondaryOf(
                                      context,
                                    ).withAlpha(100),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'No partners found',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.textSecondaryOf(context),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Try adjusting your filter settings',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppTheme.textSecondaryOf(
                                        context,
                                      ).withAlpha(180),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.only(
                                bottom: 120,
                                top: 16,
                                left: 16,
                                right: 16,
                              ),
                              itemCount: _filteredPartners.length,
                              itemBuilder: (context, index) {
                                final partner = _filteredPartners[index];
                                final isExpanded = _expandedPartnerIds.contains(
                                  partner.id,
                                );
                                return PartnerListCard(
                                  partner: partner,
                                  isExpanded: isExpanded,
                                  isSelected: _selectedPartnerIds.contains(
                                    partner.id,
                                  ),
                                  isSelectionMode: _isSelectionMode,
                                  onLongPress: () {
                                    setState(() {
                                      if (_selectedPartnerIds.contains(
                                        partner.id,
                                      )) {
                                        _selectedPartnerIds.remove(partner.id);
                                      } else {
                                        _selectedPartnerIds.add(partner.id);
                                      }
                                    });
                                  },
                                  onTap: () {
                                    setState(() {
                                      if (_selectedPartnerIds.contains(
                                        partner.id,
                                      )) {
                                        _selectedPartnerIds.remove(partner.id);
                                      } else {
                                        _selectedPartnerIds.add(partner.id);
                                      }
                                    });
                                  },
                                  onToggleExpand: () {
                                    setState(() {
                                      if (isExpanded) {
                                        _expandedPartnerIds.remove(partner.id);
                                      } else {
                                        _expandedPartnerIds.add(partner.id);
                                      }
                                    });
                                  },
                                  onOpenProfile: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) =>
                                            SourcingChannelPartnerProfileScreen(
                                              partner: partner,
                                            ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                    ),
                    SizedBox(height: 16),
                  ],
                ),
                if (_isSelectionMode)
                  PartnersSelectionBar(
                    selectedCount: _selectedPartnerIds.length,
                    onClear: () {
                      setState(() {
                        _selectedPartnerIds.clear();
                      });
                    },
                    onUpdate: () {
                      final ids = _selectedPartnerIds.toList();
                      final names = selectedPartners
                          .map((p) => p.name)
                          .toList();
                      setState(() {
                        _selectedPartnerIds.clear();
                      });
                      EditPartnerSheet.show(
                        context,
                        partnerIds: ids,
                        partnerNames: names,
                      );
                    },
                    onProjects: () {
                      final ids = _selectedPartnerIds.toList();
                      final names = selectedPartners
                          .map((p) => p.name)
                          .toList();
                      setState(() {
                        _selectedPartnerIds.clear();
                      });
                      UpdateProjectsSheet.show(
                        context,
                        partnerIds: ids,
                        partnerNames: names,
                      );
                    },
                    onOwner: () {
                      final ids = _selectedPartnerIds.toList();
                      final names = selectedPartners
                          .map((p) => p.name)
                          .toList();
                      setState(() {
                        _selectedPartnerIds.clear();
                      });
                      ChangeOwnerSheet.show(
                        context,
                        partnerIds: ids,
                        partnerNames: names,
                      );
                    },
                    onUpload: () {
                      setState(() {
                        _selectedPartnerIds.clear();
                      });
                      BulkUploadSheet.show(context);
                    },
                    onMeeting: () {
                      final ids = _selectedPartnerIds.toList();
                      final names = selectedPartners
                          .map((p) => p.name)
                          .toList();
                      setState(() {
                        _selectedPartnerIds.clear();
                      });
                      ScheduleMeetingSheet.show(
                        context,
                        partnerIds: ids,
                        partnerNames: names,
                      );
                    },
                    onEmail: () {
                      final ids = _selectedPartnerIds.toList();
                      final names = selectedPartners
                          .map((p) => p.name)
                          .toList();
                      setState(() {
                        _selectedPartnerIds.clear();
                      });
                      SendEmailSheet.show(
                        context,
                        partnerIds: ids,
                        partnerNames: names,
                      );
                    },
                    onWhatsApp: () {
                      final ids = _selectedPartnerIds.toList();
                      final names = selectedPartners
                          .map((p) => p.name)
                          .toList();
                      setState(() {
                        _selectedPartnerIds.clear();
                      });
                      SendWhatsAppSheet.show(
                        context,
                        partnerIds: ids,
                        partnerNames: names,
                      );
                    },
                    onActivate: (isSingleSelected && allSelectedInactive)
                        ? () {
                            final ids = _selectedPartnerIds.toList();
                            final names = selectedPartners
                                .map((p) => p.name)
                                .toList();
                            setState(() {
                              _selectedPartnerIds.clear();
                            });
                            ConfirmActionSheet.show(
                              context,
                              kind: "activate",
                              partnerIds: ids,
                              partnerNames: names,
                            );
                          }
                        : null,
                    onDeactivate: () {
                      final ids = _selectedPartnerIds.toList();
                      final names = selectedPartners
                          .map((p) => p.name)
                          .toList();
                      setState(() {
                        _selectedPartnerIds.clear();
                      });
                      ConfirmActionSheet.show(
                        context,
                        kind: "deactivate",
                        partnerIds: ids,
                        partnerNames: names,
                      );
                    },
                    onBlock: () {
                      final ids = _selectedPartnerIds.toList();
                      final names = selectedPartners
                          .map((p) => p.name)
                          .toList();
                      setState(() {
                        _selectedPartnerIds.clear();
                      });
                      ConfirmActionSheet.show(
                        context,
                        kind: "block",
                        partnerIds: ids,
                        partnerNames: names,
                      );
                    },
                    onDelete: () {
                      final ids = _selectedPartnerIds.toList();
                      final names = selectedPartners
                          .map((p) => p.name)
                          .toList();
                      setState(() {
                        _selectedPartnerIds.clear();
                      });
                      ConfirmActionSheet.show(
                        context,
                        kind: "delete",
                        partnerIds: ids,
                        partnerNames: names,
                      );
                    },
                  ),
                if (!_isSelectionMode)
                  DraggableFab(
                    parentWidth: constraints.maxWidth,
                    parentHeight: constraints.maxHeight,
                    onTap: () {
                      _showAddChannelPartnerDrawer(context);
                    },
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeaderActions(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        HeaderFilterButton(
          onTap: () => _showAddChannelPartnerDrawer(context),
          icon: LucideIcons.plus,
          width: 38,
          height: 38,
        ),
        const SizedBox(width: 8),
        Builder(
          builder: (buttonContext) => HeaderFilterButton(
            onTap: () => _showSortMenu(buttonContext),
            icon: LucideIcons.arrowUpDown,
            width: 38,
            height: 38,
          ),
        ),
        const SizedBox(width: 8),
        HeaderFilterButton(
          onTap: _openFilterPopup,
          icon: LucideIcons.filter,
          activeCount: _filters.activeCount,
          width: 38,
          height: 38,
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  Future<void> _openFilterPopup() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => PartnersFilterBottomSheet(
        initial: _filters,
        onApply: (state) => setState(() => _filters = state),
      ),
    );
  }

  Future<void> _showAddChannelPartnerDrawer(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AddChannelPartnerSheet(),
    );
  }

  List<ChannelPartnerModel> get _filteredPartners {
    final list = SourcingData.channelPartners.where((partner) {
      final search = _filters.search.toLowerCase();
      final matchesSearch =
          search.isEmpty ||
          partner.name.toLowerCase().contains(search) ||
          partner.id.toLowerCase().contains(search) ||
          partner.firm.toLowerCase().contains(search) ||
          partner.phone.toLowerCase().contains(search) ||
          partner.email.toLowerCase().contains(search);

      final statusLabel = switch (partner.status) {
        PartnerStatus.active => 'Active',
        PartnerStatus.inactive => 'Inactive',
        PartnerStatus.blocked => 'Blocked',
        PartnerStatus.deactivated => 'Deactivated',
      };
      final matchesStatus =
          _filters.status == 'All Status' || _filters.status == statusLabel;

      final type = _filters.type;
      final matchesType = type == 'All Types' || partner.partnerType == type;

      return matchesSearch && matchesStatus && matchesType;
    }).toList();

    if (_sortOption == 'Name (A-Z)') {
      list.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    } else if (_sortOption == 'Name (Z-A)') {
      list.sort((a, b) => b.name.toLowerCase().compareTo(a.name.toLowerCase()));
    } else if (_sortOption == 'Recently Added') {
      list.sort((a, b) => b.createdDate.compareTo(a.createdDate));
    } else if (_sortOption == 'Most Leads') {
      list.sort((a, b) => b.siteVisits.compareTo(a.siteVisits));
    } else if (_sortOption == 'Most Bookings') {
      list.sort((a, b) => b.bookings.compareTo(a.bookings));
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
        PartnersSortPopupMenu(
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

  Widget _buildFilterTab(String label, String status, {Color? color}) {
    final isSelected = _filters.status == status;
    final activeColor = color ?? AppTheme.blue500;
    final count = SourcingData.channelPartners
        .where(
          (e) =>
              status == 'All Status' ||
              (e.status.toString().split('.').last.toLowerCase() ==
                  status.toLowerCase()),
        )
        .length;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: SourcingFilterChip(
        label: label,
        color: activeColor,
        isSelected: isSelected,
        count: count,
        onTap: () =>
            setState(() => _filters = _filters.copyWith(status: status)),
      ),
    );
  }
}

class PartnersSortPopupMenu extends PopupMenuEntry<void> {
  final String currentOption;
  final ValueChanged<String> onChanged;

  const PartnersSortPopupMenu({
    super.key,
    required this.currentOption,
    required this.onChanged,
  });

  @override
  double get height => 120.0;

  @override
  bool represents(void value) => false;

  @override
  State<PartnersSortPopupMenu> createState() => _PartnersSortPopupMenuState();
}

class _PartnersSortPopupMenuState extends State<PartnersSortPopupMenu> {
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
      borderRadius: BorderRadius.circular(4),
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
          _buildOption('Most Leads'),
          _buildOption('Most Bookings'),
        ],
      ),
    );
  }
}
