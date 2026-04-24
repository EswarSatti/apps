import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../theme/app_theme.dart';

class MeetingsFilterBottomSheet extends StatefulWidget {
  final Map<String, dynamic> initialFilters;
  final Function(Map<String, dynamic>) onApply;

  const MeetingsFilterBottomSheet({
    super.key,
    required this.initialFilters,
    required this.onApply,
  });

  static void show(BuildContext context, {
    required Map<String, dynamic> initialFilters,
    required Function(Map<String, dynamic>) onApply,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => MeetingsFilterBottomSheet(
        initialFilters: initialFilters,
        onApply: onApply,
      ),
    );
  }

  @override
  State<MeetingsFilterBottomSheet> createState() => _MeetingsFilterBottomSheetState();
}

class _MeetingsFilterBottomSheetState extends State<MeetingsFilterBottomSheet> {
  late TextEditingController _searchController;
  late String _selectedStatus;
  late String _selectedPriority;
  late String _selectedDateRange;
  late String _selectedLocation;
  late String _selectedReason;
  late String _selectedPartner;
  late String _selectedScheduledBy;

  final List<String> _dateRangeOptions = ["All Time", "Today", "This Week", "This Month", "Custom"];
  final List<String> _scheduledByOptions = ["All Users", "Amit Sharma", "Sanjay Desai", "Rahul Joshi", "Neha Kulkarni", "Pooja Verma"];
  final List<String> _reasonOptions = ["All Reasons", "Performance Review", "New Property Discussion", "Training Session", "Territory Planning", "Commission Discussion", "Issue Resolution"];
  final List<String> _locationOptions = ["All Locations", "Phoenix Market City", "Koregaon Park", "Viman Nagar", "Hinjewadi", "Baner"];
  final List<String> _partnerOptions = ["All Partners", "Rajesh Kumar", "Priya Singh", "Anil Mehta", "Sunita Reddy", "Manoj Iyer"];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialFilters['search'] ?? '');
    _selectedStatus = widget.initialFilters['status'] ?? 'All Status';
    _selectedPriority = widget.initialFilters['priority'] ?? 'All';
    _selectedDateRange = widget.initialFilters['dateRange'] ?? 'All Time';
    _selectedLocation = widget.initialFilters['location'] ?? 'All Locations';
    _selectedReason = widget.initialFilters['reason'] ?? 'All Reasons';
    _selectedPartner = widget.initialFilters['partner'] ?? 'All Partners';
    _selectedScheduledBy = widget.initialFilters['scheduledBy'] ?? 'All Users';
  }

  void _clearAll() {
    setState(() {
      _searchController.clear();
      _selectedStatus = 'All Status';
      _selectedPriority = 'All';
      _selectedDateRange = 'All Time';
      _selectedLocation = 'All Locations';
      _selectedReason = 'All Reasons';
      _selectedPartner = 'All Partners';
      _selectedScheduledBy = 'All Users';
    });
  }

  void _applyFilters() {
    widget.onApply({
      'search': _searchController.text,
      'status': _selectedStatus,
      'priority': _selectedPriority,
      'dateRange': _selectedDateRange,
      'location': _selectedLocation,
      'reason': _selectedReason,
      'partner': _selectedPartner,
      'scheduledBy': _selectedScheduledBy,
    });
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: BoxDecoration(
        color: AppTheme.backgroundOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
            BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 20, offset: const Offset(0, -5))
        ]
      ),
      child: Column(
        children: [
          // Handle
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.borderOf(context).withAlpha(100),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 16, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppTheme.blue500.withAlpha(15),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(LucideIcons.slidersHorizontal, size: 20, color: AppTheme.blue500),
                    ),
                    const SizedBox(width: 16),
                    const Text(
                      'Filters',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(LucideIcons.x, size: 22),
                  style: IconButton.styleFrom(
                    backgroundColor: AppTheme.cardOf(context).withAlpha(150),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Search
                  _buildSectionHeader(LucideIcons.search, 'SEARCH', AppTheme.blue500),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search name, ID, mobile...',
                      prefixIcon: const Icon(LucideIcons.search, size: 18),
                      filled: true,
                      fillColor: AppTheme.cardOf(context).withAlpha(100),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Status
                  _buildSectionHeader(LucideIcons.flag, 'STATUS', AppTheme.emerald500),
                  const SizedBox(height: 12),
                  _buildStatusPills(),

                  const SizedBox(height: 24),

                  // Priority
                  _buildSectionHeader(LucideIcons.alertCircle, 'PRIORITY', AppTheme.orange500),
                  const SizedBox(height: 12),
                  _buildPriorityPills(),

                  const SizedBox(height: 24),

                  // 2-Col Grid Dropdowns
                  Row(
                    children: [
                      Expanded(child: _buildDropdownField('DATE RANGE', LucideIcons.calendar, _selectedDateRange, _dateRangeOptions, (v) => setState(() => _selectedDateRange = v!))),
                      const SizedBox(width: 16),
                      Expanded(child: _buildDropdownField('LOCATION', LucideIcons.mapPin, _selectedLocation, _locationOptions, (v) => setState(() => _selectedLocation = v!))),
                    ],
                  ),

                  const SizedBox(height: 20),
                  _buildDropdownField('MEETING REASON', LucideIcons.messageSquare, _selectedReason, _reasonOptions, (v) => setState(() => _selectedReason = v!)),
                  
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(child: _buildDropdownField('CHANNEL PARTNER', LucideIcons.user, _selectedPartner, _partnerOptions, (v) => setState(() => _selectedPartner = v!))),
                      const SizedBox(width: 16),
                      Expanded(child: _buildDropdownField('SCHEDULED BY', LucideIcons.userCheck, _selectedScheduledBy, _scheduledByOptions, (v) => setState(() => _selectedScheduledBy = v!))),
                    ],
                  ),
                  
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

          // Footer
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.cardOf(context),
              border: Border(top: BorderSide(color: AppTheme.borderOf(context).withAlpha(50))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _clearAll,
                    icon: const Icon(LucideIcons.rotateCcw, size: 16),
                    label: const Text('Clear All'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _applyFilters,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.blue500,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 4,
                    ),
                    child: const Text('Apply Filters'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title, Color color) {
    return Row(
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.8,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusPills() {
    final options = ['All Status', 'Scheduled', 'Completed', 'In-Progress', 'Cancelled'];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.map((opt) {
        final isSelected = _selectedStatus == opt;
        Color color = AppTheme.blue500;
        if (opt == 'Completed') color = AppTheme.emerald500;
        if (opt == 'In-Progress') color = AppTheme.orange500;
        if (opt == 'Cancelled') color = AppTheme.rose500;
        if (opt == 'All Status') color = AppTheme.textSecondaryOf(context);

        return GestureDetector(
          onTap: () => setState(() => _selectedStatus = opt),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? color.withAlpha(25) : AppTheme.cardOf(context).withAlpha(100),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isSelected ? color : AppTheme.borderOf(context).withAlpha(60)),
            ),
            child: Text(
              opt,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? color : AppTheme.textSecondaryOf(context),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPriorityPills() {
    final options = ['All', 'High', 'Medium', 'Low'];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.map((opt) {
        final isSelected = _selectedPriority == opt;
        Color color = AppTheme.blue500;
        if (opt == 'High') color = AppTheme.rose500;
        if (opt == 'Medium') color = AppTheme.orange500;
        if (opt == 'Low') color = AppTheme.emerald500;
        if (opt == 'All') color = AppTheme.textSecondaryOf(context);

        return GestureDetector(
          onTap: () => setState(() => _selectedPriority = opt),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? color.withAlpha(25) : AppTheme.cardOf(context).withAlpha(100),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isSelected ? color : AppTheme.borderOf(context).withAlpha(60)),
            ),
            child: Text(
              opt,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? color : AppTheme.textSecondaryOf(context),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDropdownField(String label, IconData icon, String value, List<String> options, ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 12, color: AppTheme.textSecondaryOf(context).withAlpha(150)),
            const SizedBox(width: 8),
            Text(label, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: AppTheme.textSecondaryOf(context))),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: AppTheme.cardOf(context).withAlpha(100),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppTheme.borderOf(context).withAlpha(60)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: const Icon(LucideIcons.chevronDown, size: 16),
              style: TextStyle(fontSize: 13, color: AppTheme.textPrimaryOf(context), fontWeight: FontWeight.w600),
              items: options.map((String opt) {
                return DropdownMenuItem<String>(
                  value: opt,
                  child: Text(opt),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
