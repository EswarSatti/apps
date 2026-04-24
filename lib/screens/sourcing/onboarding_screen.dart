import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../constants/sourcing_data.dart';
import '../../models/sourcing/sourcing_entities.dart';
import '../../theme/app_theme.dart';
import '../../widgets/sourcing/onboarding_filter_bottom_sheet.dart';
import '../../widgets/sourcing/onboarding_list_card.dart';
import '../../widgets/sourcing/sourcing_widgets.dart';
import 'onboarding_profile_screen.dart';

class SourcingOnboardingScreen extends StatefulWidget {
  const SourcingOnboardingScreen({super.key});

  @override
  State<SourcingOnboardingScreen> createState() =>
      _SourcingOnboardingScreenState();
}

class _SourcingOnboardingScreenState extends State<SourcingOnboardingScreen> {
  Map<String, dynamic> _filters = {
    'search': '',
    'status': 'All',
    'type': 'All Types',
  };
  String? _expandedRequestId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      /*   appBar: AppBar(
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
              title: 'Onboarding',
              subtitle: 'Review partner requests',
              icon: LucideIcons.clipboardList,
              iconColor: AppTheme.orange500,
              iconGradient: AppTheme.amberToOrange,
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
                                _buildFilterTab(
                                  'All',
                                  'All',
                                  color: const Color(0xFF1E293B),
                                ),
                                _buildFilterTab(
                                  'Pending',
                                  'Pending',
                                  color: AppTheme.amber500,
                                ),
                                _buildFilterTab(
                                  'Approved',
                                  'Approved',
                                  color: AppTheme.sourcingPartners,
                                ),
                                _buildFilterTab(
                                  'Rejected',
                                  'Rejected',
                                  color: AppTheme.rose500,
                                ),
                                _buildFilterTab(
                                  'Active',
                                  'Active',
                                  color: AppTheme.emerald500,
                                ),
                                _buildFilterTab(
                                  'Inactive',
                                  'Inactive',
                                  color: const Color(0xFF64748B),
                                ),
                                _buildFilterTab(
                                  'Blocked',
                                  'Blocked',
                                  color: const Color(0xFFEF4444),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          ..._filteredRequests.map(
                            (item) => OnboardingListCard(
                              request: item,
                              isExpanded: _expandedRequestId == item.id,
                              onToggleExpand: () => setState(() {
                                _expandedRequestId =
                                    _expandedRequestId == item.id
                                    ? null
                                    : item.id;
                              }),
                              onOpenProfile: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) =>
                                      OnboardingProfileScreen(request: item),
                                ),
                              ),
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
    final hasActiveFilters = _filters.values.any(
      (v) => v != '' && v != 'All' && v != 'All Types',
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SourcingCircleIconButton(
          icon: LucideIcons.filter,
          onTap: () => _showOnboardingFilterPopup(context),
          size: 38,
          iconSize: 18,
          highlighted: hasActiveFilters,
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  Widget _buildFilterTab(String label, String statusFilter, {Color? color}) {
    final isSelected = _filters['status'] == statusFilter;
    final activeColor = color ?? AppTheme.blue500;
    final count = SourcingData.onboardingRequests
        .where((e) => _matchesStatusFilter(e.status, statusFilter))
        .length;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: SourcingFilterChip(
        label: label,
        color: activeColor,
        isSelected: isSelected,
        count: count,
        onTap: () {
          final newFilters = Map<String, dynamic>.from(_filters);
          newFilters['status'] = statusFilter;
          setState(() => _filters = newFilters);
        },
      ),
    );
  }

  bool _matchesStatusFilter(String status, String statusFilter) {
    final normalizedStatus = status.toLowerCase();
    final normalizedFilter = _normalizeStatusFilter(statusFilter).toLowerCase();

    if (normalizedFilter == 'all') return true;
    return normalizedStatus == normalizedFilter;
  }

  String _normalizeStatusFilter(String statusFilter) {
    switch (statusFilter) {
      case 'All Status':
        return 'All';
      case 'Pending':
        return 'Pending Review';
      default:
        return statusFilter;
    }
  }

  Future<void> _showOnboardingFilterPopup(BuildContext context) async {
    OnboardingFilterBottomSheet.show(
      context,
      initialFilters: _filters,
      onApply: (filters) {
        setState(() {
          _filters = filters;
        });
      },
    );
  }

  List<OnboardingRequestModel> get _filteredRequests {
    return SourcingData.onboardingRequests.where((item) {
      final search = (_filters['search'] ?? '').toString().toLowerCase();
      final statusLabel = item.status;
      final matchesSearch =
          search.isEmpty ||
          item.firmName.toLowerCase().contains(search) ||
          item.id.toLowerCase().contains(search) ||
          item.owner.toLowerCase().contains(search) ||
          item.contactEmail.toLowerCase().contains(search);
      final statusFilter = (_filters['status'] ?? 'All').toString();
      final typeFilter = (_filters['type'] ?? 'All Types').toString();
      final createdByFilter = (_filters['createdBy'] ?? 'All Users').toString();
      final locationFilter = (_filters['location'] ?? 'All Locations')
          .toString()
          .toLowerCase();

      final matchesStatus = _matchesStatusFilter(statusLabel, statusFilter);
      final matchesType =
          typeFilter == 'All Types' ||
          item.type.toLowerCase() == typeFilter.toLowerCase();
      final matchesCreatedBy =
          createdByFilter == 'All Users' || item.createdBy == createdByFilter;
      final matchesLocation =
          locationFilter == 'all locations' ||
          '${item.city}, ${item.state}'.toLowerCase() == locationFilter;

      return matchesSearch &&
          matchesStatus &&
          matchesType &&
          matchesCreatedBy &&
          matchesLocation;
    }).toList();
  }
}
