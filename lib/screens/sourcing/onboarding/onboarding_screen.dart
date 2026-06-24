import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../constants/sourcing_data.dart';
import '../../../models/sourcing/sourcing_entities.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/sourcing/onboarding/onboarding_filter_bottom_sheet.dart';
import '../../../widgets/sourcing/onboarding/onboarding_list_card.dart';
import '../../../widgets/sourcing/onboarding/onboarding_selection_bar.dart';
import '../../../widgets/sourcing/onboarding/onboarding_selection_sheet.dart';
import '../../../widgets/sourcing/sourcing_widgets.dart';
import '../../../widgets/button/header_button.dart';
import 'onboarding_profile_screen.dart';

class SourcingOnboardingScreen extends StatefulWidget {
  const SourcingOnboardingScreen({super.key});

  @override
  State<SourcingOnboardingScreen> createState() =>
      _SourcingOnboardingScreenState();
}

class _SourcingOnboardingScreenState extends State<SourcingOnboardingScreen> {
  OnboardingFilterState _filters = OnboardingFilterState.initial;
  String _sortOption = 'Recently Submitted';
  String? _expandedRequestId;
  final Set<String> _selectedRequestIds = {};
  bool get _isSelectionMode => _selectedRequestIds.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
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
                    padding: const EdgeInsets.only(bottom: 120),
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
                                      'All Status',
                                      color: const Color(0xFF1E293B),
                                      icon: LucideIcons.layers,
                                    ),
                                    _buildFilterTab(
                                      'Pending',
                                      'Pending Review',
                                      color: AppTheme.amber500,
                                      icon: LucideIcons.clock3,
                                    ),
                                    _buildFilterTab(
                                      'Approved',
                                      'Approved',
                                      color: AppTheme.emerald500,
                                      icon: LucideIcons.checkCircle,
                                    ),
                                    _buildFilterTab(
                                      'Rejected',
                                      'Rejected',
                                      color: AppTheme.rose500,
                                      icon: LucideIcons.xCircle,
                                    ),
                                    /*  _buildFilterTab(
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
                                    ),*/
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              ..._filteredRequests.map(
                                (item) => OnboardingListCard(
                                  request: item,
                                  isExpanded: _expandedRequestId == item.id,
                                  isSelected: _selectedRequestIds.contains(
                                    item.id,
                                  ),
                                  isSelectionMode: _isSelectionMode,
                                  onLongPress: () {
                                    setState(() {
                                      if (_selectedRequestIds.contains(
                                        item.id,
                                      )) {
                                        _selectedRequestIds.remove(item.id);
                                      } else {
                                        _selectedRequestIds.add(item.id);
                                      }
                                    });
                                  },
                                  onTap: () {
                                    setState(() {
                                      if (_selectedRequestIds.contains(
                                        item.id,
                                      )) {
                                        _selectedRequestIds.remove(item.id);
                                      } else {
                                        _selectedRequestIds.add(item.id);
                                      }
                                    });
                                  },
                                  onToggleExpand: () => setState(() {
                                    _expandedRequestId =
                                        _expandedRequestId == item.id
                                        ? null
                                        : item.id;
                                  }),
                                  onOpenProfile: () =>
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              OnboardingProfileScreen(
                                                request: item,
                                              ),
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
            if (_isSelectionMode)
              OnboardingSelectionBar(
                selectedCount: _selectedRequestIds.length,
                onClear: () {
                  setState(() {
                    _selectedRequestIds.clear();
                  });
                },
                onApprove: () {
                  OnboardingSelectionSheet.show(
                    context,
                    action: OnboardingBulkAction.approve,
                    count: _selectedRequestIds.length,
                    onConfirm: (remarks) {
                      final count = _selectedRequestIds.length;
                      setState(() {
                        _selectedRequestIds.clear();
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '$count item(s) approved${remarks.isNotEmpty ? " with remarks" : ""}.',
                          ),
                        ),
                      );
                    },
                  );
                },
                onReject: () {
                  OnboardingSelectionSheet.show(
                    context,
                    action: OnboardingBulkAction.reject,
                    count: _selectedRequestIds.length,
                    onConfirm: (remarks) {
                      final count = _selectedRequestIds.length;
                      setState(() {
                        _selectedRequestIds.clear();
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '$count item(s) rejected${remarks.isNotEmpty ? " with remarks" : ""}.',
                          ),
                        ),
                      );
                    },
                  );
                },
                onBlock: () {
                  OnboardingSelectionSheet.show(
                    context,
                    action: OnboardingBulkAction.block,
                    count: _selectedRequestIds.length,
                    onConfirm: (remarks) {
                      final count = _selectedRequestIds.length;
                      setState(() {
                        _selectedRequestIds.clear();
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '$count item(s) blocked${remarks.isNotEmpty ? " with remarks" : ""}.',
                          ),
                        ),
                      );
                    },
                  );
                },
                onActive: () {
                  final count = _selectedRequestIds.length;
                  setState(() {
                    _selectedRequestIds.clear();
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Marking $count requests as active'),
                    ),
                  );
                },
                onDeactive: () {
                  final count = _selectedRequestIds.length;
                  setState(() {
                    _selectedRequestIds.clear();
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Marking $count requests as inactive'),
                    ),
                  );
                },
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
        Builder(
          builder: (buttonContext) => HeaderFilterButton(
            icon: LucideIcons.arrowUpDown,
            onTap: () => _showSortMenu(buttonContext),
            width: 38,
            height: 38,
          ),
        ),
        const SizedBox(width: 8),
        HeaderFilterButton(
          icon: LucideIcons.filter,
          onTap: () => _showOnboardingFilterPopup(context),
          activeCount: _filters.activeCount,
          width: 38,
          height: 38,
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  Widget _buildFilterTab(
    String label,
    String statusFilter, {
    Color? color,
    IconData? icon,
  }) {
    final isSelected = _filters.status == statusFilter;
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
        icon: icon,
        onTap: () {
          setState(() {
            _filters = _filters.copyWith(status: statusFilter);
          });
        },
      ),
    );
  }

  bool _matchesStatusFilter(String status, String statusFilter) {
    final normalizedStatus = status.toLowerCase();
    final normalizedFilter = statusFilter.toLowerCase();

    if (normalizedFilter == 'all status' || normalizedFilter == 'all') {
      return true;
    }
    if (normalizedFilter == 'pending' && normalizedStatus == 'pending review') {
      return true;
    }
    if (normalizedFilter == 'pending review' &&
        normalizedStatus == 'pending review') {
      return true;
    }
    return normalizedStatus == normalizedFilter;
  }

  Future<void> _showOnboardingFilterPopup(BuildContext context) async {
    OnboardingFilterBottomSheet.show(
      context,
      initial: _filters,
      onApply: (filters) {
        setState(() {
          _filters = filters;
        });
      },
    );
  }

  List<OnboardingRequestModel> get _filteredRequests {
    final list = SourcingData.onboardingRequests.where((item) {
      final search = _filters.search.toLowerCase();
      final statusLabel = item.status;
      final matchesSearch =
          search.isEmpty ||
          item.firmName.toLowerCase().contains(search) ||
          item.id.toLowerCase().contains(search) ||
          item.owner.toLowerCase().contains(search) ||
          item.contactEmail.toLowerCase().contains(search);

      final statusFilter = _filters.status;
      final typeFilter = _filters.type;
      final createdByFilter = _filters.createdBy;
      final locationFilter = _filters.location.toLowerCase();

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

    if (_sortOption == 'Recently Submitted') {
      list.sort((a, b) => b.requestedOn.compareTo(a.requestedOn));
    } else if (_sortOption == 'Oldest First') {
      list.sort((a, b) => a.requestedOn.compareTo(b.requestedOn));
    } else if (_sortOption == 'Name (A-Z)') {
      list.sort(
        (a, b) => a.firmName.toLowerCase().compareTo(b.firmName.toLowerCase()),
      );
    } else if (_sortOption == 'Status') {
      list.sort((a, b) => a.status.compareTo(b.status));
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
        OnboardingSortPopupMenu(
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

class OnboardingSortPopupMenu extends PopupMenuEntry<void> {
  final String currentOption;
  final ValueChanged<String> onChanged;

  const OnboardingSortPopupMenu({
    super.key,
    required this.currentOption,
    required this.onChanged,
  });

  @override
  double get height => 110.0;

  @override
  bool represents(void value) => false;

  @override
  State<OnboardingSortPopupMenu> createState() =>
      _OnboardingSortPopupMenuState();
}

class _OnboardingSortPopupMenuState extends State<OnboardingSortPopupMenu> {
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
          _buildOption('Recently Submitted'),
          _buildOption('Oldest First'),
          _buildOption('Name (A-Z)'),
          _buildOption('Status'),
        ],
      ),
    );
  }
}
