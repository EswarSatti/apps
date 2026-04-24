import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../theme/app_theme.dart';

enum SourcingFilterPopupType { cpFirms, partners, onboarding, meetings }

class SourcingFilterState {
  final String search;
  final String status;
  final String dateRange;
  final String? partnerType;

  const SourcingFilterState({
    required this.search,
    required this.status,
    required this.dateRange,
    this.partnerType,
  });

  static const initial = SourcingFilterState(
    search: '',
    status: 'All Status',
    dateRange: 'All Time',
    partnerType: 'All Types',
  );

  int get activeCount {
    final checks = [
      search.trim().isNotEmpty,
      status != 'All Status',
      dateRange != 'All Time',
      (partnerType ?? 'All Types') != 'All Types',
    ];
    return checks.where((v) => v).length;
  }

  SourcingFilterState copyWith({
    String? search,
    String? status,
    String? dateRange,
    String? partnerType,
  }) {
    return SourcingFilterState(
      search: search ?? this.search,
      status: status ?? this.status,
      dateRange: dateRange ?? this.dateRange,
      partnerType: partnerType ?? this.partnerType,
    );
  }
}

class SourcingFilterPopupSheet extends StatefulWidget {
  final SourcingFilterPopupType type;
  final SourcingFilterState initial;
  final ValueChanged<SourcingFilterState> onApply;

  const SourcingFilterPopupSheet({
    super.key,
    required this.type,
    required this.initial,
    required this.onApply,
  });

  @override
  State<SourcingFilterPopupSheet> createState() =>
      _SourcingFilterPopupSheetState();
}

class _SourcingFilterPopupSheetState extends State<SourcingFilterPopupSheet> {
  late final TextEditingController _searchController;
  late String _status;
  late String _dateRange;
  late String _partnerType;

  static const _dateRangeOptions = [
    'All Time',
    'Today',
    'This Week',
    'This Month',
  ];
  static const _partnerTypeOptions = ['All Types', 'Freelancer', 'Associates'];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initial.search);
    _status = widget.initial.status;
    _dateRange = widget.initial.dateRange;
    _partnerType = widget.initial.partnerType ?? 'All Types';
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPartners = widget.type == SourcingFilterPopupType.partners;
    final statusOptions = _resolvedStatusOptions();

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
        decoration: BoxDecoration(
          color: AppTheme.cardOf(context),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppTheme.borderOf(context).withAlpha(85),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    LucideIcons.slidersHorizontal,
                    size: 17,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Filters',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimaryOf(context),
                    ),
                  ),
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppTheme.borderOf(context).withAlpha(82),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      LucideIcons.x,
                      size: 18,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _buildSectionTitle(
              context,
              LucideIcons.search,
              'SEARCH',
              AppTheme.primary,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search name, ID, mobile...',
                hintStyle: TextStyle(
                  color: AppTheme.textSecondaryOf(context).withAlpha(150),
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                ),
                prefixIcon: Icon(
                  LucideIcons.search,
                  size: 17,
                  color: AppTheme.textSecondaryOf(context).withAlpha(150),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 15),
                filled: true,
                fillColor: AppTheme.borderOf(context).withAlpha(36),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18.5),
                  borderSide: BorderSide(
                    color: AppTheme.borderOf(context).withAlpha(130),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18.5),
                  borderSide: BorderSide(
                    color: AppTheme.borderOf(context).withAlpha(130),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18.5),
                  borderSide: BorderSide(
                    color: AppTheme.primary.withAlpha(130),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            _buildSectionTitle(
              context,
              LucideIcons.circleDot,
              'STATUS',
              AppTheme.emerald500,
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: statusOptions
                    .asMap()
                    .entries
                    .map(
                      (entry) => Padding(
                        padding: EdgeInsets.only(
                          right: entry.key == statusOptions.length - 1 ? 0 : 8,
                        ),
                        child: _statusChip(
                          context,
                          label: entry.value.label,
                          selected: _status == entry.value.value,
                          selectedTextColor: entry.value.selectedTextColor,
                          selectedBorderColor: entry.value.selectedBorderColor,
                          onTap: () =>
                              setState(() => _status = entry.value.value),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 18),
            _buildSectionTitle(
              context,
              LucideIcons.calendarClock,
              'DATE RANGE',
              AppTheme.blue500,
            ),
            const SizedBox(height: 10),
            LayoutBuilder(
              builder: (context, c) {
                final chipWidth = (c.maxWidth - 8) / 2;
                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _dateRangeOptions
                      .map(
                        (opt) => _dateChip(
                          context,
                          label: opt,
                          selected: _dateRange == opt,
                          width: chipWidth,
                          onTap: () => setState(() => _dateRange = opt),
                        ),
                      )
                      .toList(),
                );
              },
            ),
            if (isPartners) ...[
              const SizedBox(height: 18),
              _buildSectionTitle(
                context,
                LucideIcons.briefcase,
                'TYPE',
                AppTheme.violet500,
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _partnerTypeOptions
                    .map(
                      (opt) => _statusChip(
                        context,
                        label: opt == 'All Types' ? 'All' : opt,
                        selected: _partnerType == opt,
                        onTap: () => setState(() => _partnerType = opt),
                      ),
                    )
                    .toList(),
              ),
            ],
            const SizedBox(height: 16),
            Divider(
              height: 1,
              thickness: 1,
              color: AppTheme.borderOf(context).withAlpha(120),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 12, 0, 14),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        setState(() {
                          _searchController.clear();
                          _status = 'All Status';
                          _dateRange = 'All Time';
                          _partnerType = 'All Types';
                        });
                      },
                      icon: const Icon(LucideIcons.rotateCcw, size: 14),
                      label: const Text('Clear All'),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        side: BorderSide(
                          color: AppTheme.borderOf(context).withAlpha(160),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        foregroundColor: const Color(0xFF6B7280),
                        backgroundColor: AppTheme.cardOf(context),
                        textStyle: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        widget.onApply(
                          SourcingFilterState(
                            search: _searchController.text,
                            status: _status,
                            dateRange: _dateRange,
                            partnerType: _partnerType,
                          ),
                        );
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E335B),
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        textStyle: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13.5,
                        ),
                      ),
                      child: const Text('Apply Filters'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(
    BuildContext context,
    IconData icon,
    String text,
    Color color,
  ) {
    return Row(
      children: [
        Icon(icon, size: 13, color: color),
        const SizedBox(width: 6),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.45,
            color: color,
          ),
        ),
      ],
    );
  }

  List<_StatusOption> _resolvedStatusOptions() {
    switch (widget.type) {
      case SourcingFilterPopupType.cpFirms:
        return const [
          _StatusOption(
            'All Status',
            'All',
            Color(0xFF475569),
            Color(0xFF7C879A),
          ),
          _StatusOption(
            'Active',
            'Active',
            AppTheme.partnerStatusActive,
            AppTheme.partnerStatusActive,
          ),
          _StatusOption(
            'Inactive',
            'Inactive',
            AppTheme.partnerStatusInactive,
            AppTheme.partnerStatusInactive,
          ),
        ];
      case SourcingFilterPopupType.partners:
        return const [
          _StatusOption(
            'All Status',
            'All',
            Color(0xFF475569),
            Color(0xFF7C879A),
          ),
          _StatusOption(
            'Active',
            'Active',
            AppTheme.partnerStatusActive,
            AppTheme.partnerStatusActive,
          ),
          _StatusOption(
            'Inactive',
            'Inactive',
            AppTheme.partnerStatusInactive,
            AppTheme.partnerStatusInactive,
          ),
          _StatusOption(
            'Blocked',
            'Blocked',
            AppTheme.partnerStatusBlocked,
            AppTheme.partnerStatusBlocked,
          ),
          _StatusOption(
            'Deactivated',
            'Deactivated',
            AppTheme.partnerStatusDeactivated,
            AppTheme.partnerStatusDeactivated,
          ),
        ];
      case SourcingFilterPopupType.onboarding:
        return const [
          _StatusOption(
            'All Status',
            'All',
            Color(0xFF475569),
            Color(0xFF7C879A),
          ),
          _StatusOption(
            'Pending KYC',
            'Pending',
            Color(0xFFF59E0B),
            Color(0xFFF59E0B),
          ),
          _StatusOption(
            'Agreement Review',
            'Review',
            Color(0xFFF97316),
            Color(0xFFF97316),
          ),
          _StatusOption(
            'Approved',
            'Approved',
            Color(0xFF16A34A),
            Color(0xFF16A34A),
          ),
        ];
      case SourcingFilterPopupType.meetings:
        return const [
          _StatusOption(
            'All Status',
            'All',
            Color(0xFF475569),
            Color(0xFF7C879A),
          ),
          _StatusOption(
            'Scheduled',
            'Scheduled',
            Color(0xFF2563EB),
            Color(0xFF2563EB),
          ),
          _StatusOption(
            'In Progress',
            'In Progress',
            Color(0xFFF59E0B),
            Color(0xFFF59E0B),
          ),
          _StatusOption(
            'Completed',
            'Completed',
            Color(0xFF16A34A),
            Color(0xFF16A34A),
          ),
          _StatusOption(
            'Cancelled',
            'Cancelled',
            Color(0xFFDC2626),
            Color(0xFFDC2626),
          ),
        ];
    }
  }

  Widget _statusChip(
    BuildContext context, {
    required String label,
    required bool selected,
    Color? selectedTextColor,
    Color? selectedBorderColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        constraints: const BoxConstraints(minWidth: 54, minHeight: 34),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? AppTheme.cardOf(context)
              : AppTheme.borderOf(context).withAlpha(30),
          borderRadius: BorderRadius.circular(17),
          border: Border.all(
            color: selected
                ? (selectedBorderColor ?? const Color(0xFF2563EB))
                : Colors.transparent,
            width: selected ? 1.2 : 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14 * 0.85,
            fontWeight: FontWeight.w600,
            color: selected
                ? (selectedTextColor ?? const Color(0xFF2563EB))
                : const Color(0xFF667085),
          ),
        ),
      ),
    );
  }

  Widget _dateChip(
    BuildContext context, {
    required String label,
    required bool selected,
    required double width,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFEAF3FF)
              : AppTheme.borderOf(context).withAlpha(32),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected
                ? const Color(0xFF9BC0FF)
                : AppTheme.borderOf(context).withAlpha(22),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: selected
                ? const Color(0xFF2563EB)
                : AppTheme.textSecondaryOf(context),
          ),
        ),
      ),
    );
  }
}

class _StatusOption {
  final String value;
  final String label;
  final Color selectedTextColor;
  final Color selectedBorderColor;

  const _StatusOption(
    this.value,
    this.label,
    this.selectedTextColor,
    this.selectedBorderColor,
  );
}
