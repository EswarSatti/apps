import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../constants/sourcing_data.dart';
import '../../models/sourcing/sourcing_entities.dart';
import '../../theme/app_theme.dart';
import '../../widgets/sourcing/cp_firms/cp_firm_list_card.dart';
import '../../widgets/sourcing/filter_popup_sheet.dart';
import '../../widgets/sourcing/sourcing_widgets.dart';
import 'cp_firm_profile_screen.dart';

class SourcingCpFirmsScreen extends StatefulWidget {
  const SourcingCpFirmsScreen({super.key});

  @override
  State<SourcingCpFirmsScreen> createState() => _SourcingCpFirmsScreenState();
}

class _SourcingCpFirmsScreenState extends State<SourcingCpFirmsScreen> {
  late final Set<String> _expandedFirmIds;
  SourcingFilterState _filters = SourcingFilterState.initial;

  @override
  void initState() {
    super.initState();
    _expandedFirmIds = SourcingData.cpFirms.map((f) => f.id).toSet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
     /*  appBar: AppBar(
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
              title: 'CP Firms',
              subtitle: 'Manage CP organizations',
              icon: LucideIcons.building2,
              iconColor: AppTheme.emerald500,
              iconGradient: AppTheme.sourcingCpFirmsGradient,
              trailing: _buildHeaderFilterButton(context),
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
                          ..._filteredFirms.map(
                            (firm) => CpFirmListCard(
                              firm: firm,
                              isExpanded: _expandedFirmIds.contains(firm.id),
                              onToggleExpand: () => setState(() {
                                if (_expandedFirmIds.contains(firm.id)) {
                                  _expandedFirmIds.remove(firm.id);
                                } else {
                                  _expandedFirmIds.add(firm.id);
                                }
                              }),
                              onOpenProfile: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        SourcingCpFirmProfileScreen(firm: firm),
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
      ),
    );
  }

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
      builder: (_) => SourcingFilterPopupSheet(
        type: SourcingFilterPopupType.cpFirms,
        initial: _filters,
        onApply: (state) => setState(() => _filters = state),
      ),
    );
  }

  List<CPFirmModel> get _filteredFirms {
    return SourcingData.cpFirms.where((firm) {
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
  }
}
