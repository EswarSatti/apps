import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../theme/app_theme.dart';

class LogsFilterSheet extends StatefulWidget {
  final Map<String, dynamic> currentFilters;
  final Function(Map<String, dynamic>) onApply;

  const LogsFilterSheet({
    super.key,
    required this.currentFilters,
    required this.onApply,
  });

  @override
  State<LogsFilterSheet> createState() => _LogsFilterSheetState();
}

class _LogsFilterSheetState extends State<LogsFilterSheet> {
  late String _searchQuery;
  late String _selectedStatus;
  late String _selectedDate;
  late String _selectedOutcome;
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchQuery = widget.currentFilters['searchQuery'] ?? '';
    _selectedStatus = widget.currentFilters['status'] ?? 'all';
    _selectedDate = widget.currentFilters['date'] ?? 'all';
    _selectedOutcome = widget.currentFilters['outcome'] ?? 'all';
    _searchController = TextEditingController(text: _searchQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    setState(() {
      _selectedStatus = 'all';
      _selectedDate = 'all';
      _selectedOutcome = 'all';
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme.isDark(context);
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return FractionallySizedBox(
      heightFactor: 0.85,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.cardOf(context),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border.all(color: AppTheme.borderOf(context)),
        ),
        padding: EdgeInsets.fromLTRB(
          16,
          12,
          16,
          bottomPadding > 0 ? bottomPadding + 8 : 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.borderOf(context),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filters',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimaryOf(context),
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE4E6),
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFFECDD3)),
                    ),
                    child: const Icon(
                      LucideIcons.x,
                      size: 16,
                      color: Color(0xFFE11D48),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle(context, 'SEARCH'),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _searchController,
                      onChanged: (val) => _searchQuery = val,
                      style: TextStyle(color: AppTheme.textPrimaryOf(context)),
                      decoration: InputDecoration(
                        hintText: 'Search name, ID, mobile...',
                        hintStyle: TextStyle(
                          color: AppTheme.textSecondaryOf(context),
                          fontSize: 14,
                        ),
                        prefixIcon: Icon(
                          LucideIcons.search,
                          size: 16,
                          color: AppTheme.textSecondaryOf(context),
                        ),
                        filled: true,
                        fillColor: isDark
                            ? const Color(0xFF0B1220)
                            : const Color(0xFFF8FAFC),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppTheme.borderOf(context),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppTheme.borderOf(context),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: AppTheme.blue500),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildSectionTitle(context, 'STATUS'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: ['all', 'checked-in', 'checked-out', 'no-show']
                          .map(
                            (status) => _buildFilterChip(
                              label: status == 'all'
                                  ? 'All Status'
                                  : _toTitleCase(status.replaceAll('-', ' ')),
                              isSelected: _selectedStatus == status,
                              onTap: () =>
                                  setState(() => _selectedStatus = status),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 16),
                    _buildSectionTitle(context, 'DATE RANGE'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children:
                          const [
                                {'id': 'all', 'label': 'All Time'},
                                {'id': 'today', 'label': 'Today'},
                                {'id': 'week', 'label': 'This Week'},
                                {'id': 'month', 'label': 'This Month'},
                              ]
                              .map(
                                (date) => _buildFilterChip(
                                  label: date['label']!,
                                  isSelected: _selectedDate == date['id'],
                                  onTap: () => setState(
                                    () => _selectedDate = date['id']!,
                                  ),
                                ),
                              )
                              .toList(),
                    ),
                    const SizedBox(height: 16),
                    _buildSectionTitle(context, 'OUTCOME'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children:
                          const [
                                {'id': 'all', 'label': 'All Outcomes'},
                                {'id': 'hot-lead', 'label': 'Hot Lead'},
                                {'id': 'in-progress', 'label': 'In Progress'},
                                {'id': 'no-show', 'label': 'No Show'},
                              ]
                              .map(
                                (outcome) => _buildFilterChip(
                                  label: outcome['label']!,
                                  isSelected: _selectedOutcome == outcome['id'],
                                  onTap: () => setState(
                                    () => _selectedOutcome = outcome['id']!,
                                  ),
                                ),
                              )
                              .toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _clearFilters,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: BorderSide(color: AppTheme.borderOf(context)),
                      backgroundColor: isDark
                          ? const Color(0xFF1E293B)
                          : const Color(0xFFF1F5F9),
                    ),
                    child: Text(
                      'Clear All',
                      style: TextStyle(
                        color: AppTheme.textPrimaryOf(context),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: AppTheme.blueToIndigo,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x403B82F6),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        widget.onApply({
                          'searchQuery': _searchQuery,
                          'status': _selectedStatus,
                          'date': _selectedDate,
                          'outcome': _selectedOutcome,
                        });
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        shadowColor: Colors.transparent,
                        backgroundColor: Colors.transparent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Apply Filters',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppTheme.textSecondaryOf(context),
        letterSpacing: 1,
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.blue500 : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.transparent : AppTheme.borderOf(context),
          ),
          boxShadow: isSelected
              ? const [
                  BoxShadow(
                    color: Color(0x403B82F6),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : const Color(0xFF334155),
          ),
        ),
      ),
    );
  }

  String _toTitleCase(String text) {
    return text
        .split(' ')
        .where((part) => part.isNotEmpty)
        .map((part) => '${part[0].toUpperCase()}${part.substring(1)}')
        .join(' ');
  }
}
