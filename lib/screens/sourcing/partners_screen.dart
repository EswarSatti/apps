import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../constants/sourcing_data.dart';
import '../../models/sourcing/sourcing_entities.dart';
import '../../theme/app_theme.dart';
import '../../widgets/sourcing/filter_popup_sheet.dart';
import '../../widgets/sourcing/partners/add_channel_partner_sheet.dart';
import '../../widgets/sourcing/partners/partner_list_card.dart';
import '../../widgets/sourcing/sourcing_widgets.dart';
import 'channel_partner_profile_screen.dart';

class SourcingPartnersScreen extends StatefulWidget {
  const SourcingPartnersScreen({super.key});

  @override
  State<SourcingPartnersScreen> createState() => _SourcingPartnersScreenState();
}

class _SourcingPartnersScreenState extends State<SourcingPartnersScreen> {
  SourcingFilterState _filters = SourcingFilterState.initial;
  late final Set<String> _expandedPartnerIds;

  @override
  void initState() {
    super.initState();
    _expandedPartnerIds = SourcingData.channelPartners.map((e) => e.id).toSet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      /* appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: Color(0xFF475569)),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ), */
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            SourcingHeader(
              title: 'Channel Partners',
              subtitle: 'Track partner performance',
              icon: LucideIcons.users,
              iconColor: AppTheme.violet500,
              iconGradient: AppTheme.violetToPurple,
              trailing: _buildHeaderActions(context),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 100),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                _buildFilterTab('All Partners', 'All Status'),
                                _buildFilterTab(
                                  'Active',
                                  'Active',
                                  color: AppTheme.partnerStatusActive,
                                ),
                                _buildFilterTab(
                                  'Inactive',
                                  'Inactive',
                                  color: AppTheme.partnerStatusInactive,
                                ),
                                _buildFilterTab(
                                  'Blocked',
                                  'Blocked',
                                  color: AppTheme.partnerStatusBlocked,
                                ),
                                _buildFilterTab(
                                  'Deactivated',
                                  'Deactivated',
                                  color: AppTheme.partnerStatusDeactivated,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          ..._filteredPartners.map(
                            (partner) => PartnerListCard(
                              partner: partner,
                              isExpanded: _expandedPartnerIds.contains(
                                partner.id,
                              ),
                              onToggleExpand: () => setState(() {
                                if (_expandedPartnerIds.contains(partner.id)) {
                                  _expandedPartnerIds.remove(partner.id);
                                } else {
                                  _expandedPartnerIds.add(partner.id);
                                }
                              }),
                              onOpenProfile: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        SourcingChannelPartnerProfileScreen(
                                          partner: partner,
                                        ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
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

  Widget _buildHeaderActions(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () => _showAddChannelPartnerDrawer(context),
           child: Container(
           width: 38,
          height: 38,
            decoration:  BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.blue500, AppTheme.indigo600],
              ),
              shape: BoxShape.circle,
            ),
            child:  Icon(LucideIcons.plus, size: 18, color: Colors.white),
          ),),
        const SizedBox(width: 8),
        
        
        SourcingCircleIconButton(
          icon: LucideIcons.filter,
          onTap: _openFilterPopup,
          size: 38,
          iconSize: 18,
          highlighted: _filters.activeCount > 0,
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
      builder: (_) => SourcingFilterPopupSheet(
        type: SourcingFilterPopupType.partners,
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
    return SourcingData.channelPartners.where((partner) {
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

      final type = _filters.partnerType ?? 'All Types';
      final matchesType = type == 'All Types' || partner.partnerType == type;

      return matchesSearch && matchesStatus && matchesType;
    }).toList();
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
