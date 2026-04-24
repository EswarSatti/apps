import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../theme/app_theme.dart';

class OnboardingFilterBottomSheet extends StatefulWidget {
  final Map<String, dynamic> initialFilters;
  final Function(Map<String, dynamic>) onApply;

  const OnboardingFilterBottomSheet({
    super.key,
    required this.initialFilters,
    required this.onApply,
  });

  static void show(
    BuildContext context, {
    required Map<String, dynamic> initialFilters,
    required Function(Map<String, dynamic>) onApply,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => OnboardingFilterBottomSheet(
        initialFilters: initialFilters,
        onApply: onApply,
      ),
    );
  }

  @override
  State<OnboardingFilterBottomSheet> createState() =>
      _OnboardingFilterBottomSheetState();
}

class _OnboardingFilterBottomSheetState
    extends State<OnboardingFilterBottomSheet> {
  late TextEditingController _searchController;
  late String _selectedType;
  late String _selectedStatus;
  late String _selectedLocation;
  late String _selectedCreatedBy;
  late String _selectedCreatedRange;

  final List<String> _typeOptions = ["All Types", "Channel Partner", "CP Firm"];
  final List<String> _statusOptions = [
    "All",
    "Pending",
    "Approved",
    "Rejected",
    "Active",
    "Inactive",
    "Blocked",
  ];
  final List<String> _locationOptions = [
    "All Locations",
    "Mumbai, Maharashtra",
    "Delhi, Delhi",
    "Bangalore, Karnataka",
    "Pune, Maharashtra",
    "Chennai, Tamil Nadu",
    "Hyderabad, Telangana",
  ];
  final List<String> _createdByOptions = [
    "All Users",
    "Priya Mehta",
    "Rahul Verma",
    "Amit Kumar",
    "Sneha Patel",
    "Deepa Krishnan",
    "Kiran Reddy",
  ];
  final List<String> _createdRangeOptions = [
    "All Time",
    "Today",
    "This Week",
    "This Month",
    "Custom",
  ];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: widget.initialFilters['search'] ?? '',
    );
    _selectedType = widget.initialFilters['type'] ?? 'All Types';
    _selectedStatus = widget.initialFilters['status'] ?? 'All';
    _selectedLocation = widget.initialFilters['location'] ?? 'All Locations';
    _selectedCreatedBy = widget.initialFilters['createdBy'] ?? 'All Users';
    _selectedCreatedRange = widget.initialFilters['createdRange'] ?? 'All Time';
  }

  void _clearAll() {
    setState(() {
      _searchController.clear();
      _selectedType = 'All Types';
      _selectedStatus = 'All';
      _selectedLocation = 'All Locations';
      _selectedCreatedBy = 'All Users';
      _selectedCreatedRange = 'All Time';
    });
  }

  void _applyFilters() {
    widget.onApply({
      'search': _searchController.text,
      'type': _selectedType,
      'status': _selectedStatus,
      'location': _selectedLocation,
      'createdBy': _selectedCreatedBy,
      'createdRange': _selectedCreatedRange,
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
                        color: AppTheme.orange500.withAlpha(15),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        LucideIcons.filter,
                        size: 20,
                        color: AppTheme.orange500,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Text(
                      'Onboarding Filters',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(LucideIcons.x, size: 20),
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
                  _buildSectionHeader(
                    LucideIcons.search,
                    'SEARCH',
                    AppTheme.blue500,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search name, RERA, ID...',
                      prefixIcon: const Icon(LucideIcons.search, size: 18),
                      filled: true,
                      fillColor: AppTheme.cardOf(context).withAlpha(100),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Type
                  _buildSectionHeader(
                    LucideIcons.users,
                    'PARTNER TYPE',
                    AppTheme.violet500,
                  ),
                  const SizedBox(height: 12),
                  _buildTypePills(),

                  const SizedBox(height: 24),

                  // Status
                  _buildSectionHeader(
                    LucideIcons.flag,
                    'REQUEST STATUS',
                    AppTheme.amber500,
                  ),
                  const SizedBox(height: 12),
                  _buildStatusPills(),

                  const SizedBox(height: 24),

                  // Dropdowns
                  _buildDropdownField(
                    'LOCATION',
                    LucideIcons.mapPin,
                    _selectedLocation,
                    _locationOptions,
                    (v) => setState(() => _selectedLocation = v!),
                  ),
                  const SizedBox(height: 16),
                  _buildDropdownField(
                    'CREATED BY',
                    LucideIcons.user,
                    _selectedCreatedBy,
                    _createdByOptions,
                    (v) => setState(() => _selectedCreatedBy = v!),
                  ),
                  const SizedBox(height: 16),
                  _buildDropdownField(
                    'CREATED RANGE',
                    LucideIcons.calendar,
                    _selectedCreatedRange,
                    _createdRangeOptions,
                    (v) => setState(() => _selectedCreatedRange = v!),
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
              border: Border(
                top: BorderSide(
                  color: AppTheme.borderOf(context).withAlpha(50),
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _clearAll,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text('Clear All'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _applyFilters,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.orange500,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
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
            color: AppTheme.textSecondaryOf(context),
          ),
        ),
      ],
    );
  }

  Widget _buildTypePills() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _typeOptions.map((opt) {
        final isSelected = _selectedType == opt;
        return GestureDetector(
          onTap: () => setState(() => _selectedType = opt),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppTheme.violet500.withAlpha(20)
                  : AppTheme.cardOf(context).withAlpha(100),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? AppTheme.violet500
                    : AppTheme.borderOf(context).withAlpha(60),
              ),
            ),
            child: Text(
              opt,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected
                    ? AppTheme.violet500
                    : AppTheme.textSecondaryOf(context),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildStatusPills() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _statusOptions.map((opt) {
        final isSelected = _selectedStatus == opt;
        Color color = AppTheme.blue500;
        if (opt == 'Pending') color = AppTheme.amber500;
        if (opt == 'Approved' || opt == 'Active') color = AppTheme.emerald500;
        if (opt == 'Rejected' || opt == 'Blocked') color = AppTheme.rose500;
        if (opt == 'Inactive') color = AppTheme.textSecondaryOf(context);

        return GestureDetector(
          onTap: () => setState(() => _selectedStatus = opt),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected
                  ? color.withAlpha(20)
                  : AppTheme.cardOf(context).withAlpha(100),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? color
                    : AppTheme.borderOf(context).withAlpha(60),
              ),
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

  Widget _buildDropdownField(
    String label,
    IconData icon,
    String value,
    List<String> options,
    ValueChanged<String?> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(icon, label, AppTheme.textSecondaryOf(context)),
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
              style: TextStyle(
                fontSize: 13,
                color: AppTheme.textPrimaryOf(context),
                fontWeight: FontWeight.w600,
              ),
              items: options.map((String opt) {
                return DropdownMenuItem<String>(value: opt, child: Text(opt));
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
