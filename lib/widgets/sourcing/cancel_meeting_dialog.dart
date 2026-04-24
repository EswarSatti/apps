import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../theme/app_theme.dart';

class CancelMeetingDialog extends StatefulWidget {
  final Map<String, dynamic> meeting;
  final Function(Map<String, dynamic>) onCancel;

  const CancelMeetingDialog({
    super.key,
    required this.meeting,
    required this.onCancel,
  });

  static void show(BuildContext context, {
    required Map<String, dynamic> meeting,
    required Function(Map<String, dynamic>) onCancel,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CancelMeetingDialog(
        meeting: meeting,
        onCancel: onCancel,
      ),
    );
  }

  @override
  State<CancelMeetingDialog> createState() => _CancelMeetingDialogState();
}

class _CancelMeetingDialogState extends State<CancelMeetingDialog> {
  final List<String> _cancellationReasons = [
    "Broker Unavailable",
    "Schedule Conflict",
    "Emergency Situation",
    "Client Request",
    "Weather Conditions",
    "Location Issues",
    "Technical Problems"
  ];

  final List<String> _selectedReasons = [];
  final TextEditingController _customReasonController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  bool _showReasonDropdown = false;
  
  // Mock location for parity with React logic
  final Map<String, dynamic> _location = {
    'lat': 18.556972,
    'lng': 73.786508,
    'name': 'Baner, Pune'
  };

  void _toggleReason(String reason) {
    setState(() {
      if (_selectedReasons.contains(reason)) {
        _selectedReasons.remove(reason);
      } else {
        _selectedReasons.add(reason);
      }
    });
  }

  void _addCustomReason() {
    final reason = _customReasonController.text.trim();
    if (reason.isNotEmpty && !_selectedReasons.contains(reason)) {
      setState(() {
        _selectedReasons.add(reason);
        _customReasonController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: AppTheme.backgroundOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Drawer Handle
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
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.rose500.withAlpha(20),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(LucideIcons.xCircle, size: 20, color: AppTheme.rose500),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Cancel Meeting',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimaryOf(context),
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
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Warning Message
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.rose500.withAlpha(15),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.rose500.withAlpha(30)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(LucideIcons.alertTriangle, size: 18, color: AppTheme.rose500),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Are you sure you want to cancel?',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.rose500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Meeting with ${widget.meeting['cpName']} will be permanently cancelled. A notification will be sent to the broker.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.rose500.withAlpha(200),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Reasons Section
                  Row(
                    children: [
                      const Icon(LucideIcons.target, size: 14, color: AppTheme.rose500),
                      const SizedBox(width: 8),
                      Text(
                        'REASON FOR CANCELLATION',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                          color: AppTheme.textSecondaryOf(context),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  
                  GestureDetector(
                    onTap: () => setState(() => _showReasonDropdown = !_showReasonDropdown),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: AppTheme.cardOf(context).withAlpha(100),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.borderOf(context).withAlpha(60)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _selectedReasons.isEmpty 
                                ? 'Select cancellation reasons...' 
                                : '${_selectedReasons.length} reason(s) selected',
                            style: TextStyle(
                              color: _selectedReasons.isEmpty 
                                  ? AppTheme.textSecondaryOf(context).withAlpha(100)
                                  : AppTheme.textPrimaryOf(context),
                              fontSize: 14,
                            ),
                          ),
                          Icon(
                            _showReasonDropdown ? LucideIcons.chevronUp : LucideIcons.chevronDown,
                            size: 18,
                            color: AppTheme.textSecondaryOf(context),
                          ),
                        ],
                      ),
                    ),
                  ),

                  if (_showReasonDropdown) ...[
                    const SizedBox(height: 8),
                    Container(
                      constraints: const BoxConstraints(maxHeight: 200),
                      decoration: BoxDecoration(
                        color: AppTheme.cardOf(context),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.borderOf(context).withAlpha(60)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(10),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: _cancellationReasons.length,
                        separatorBuilder: (context, index) => Divider(height: 1, color: AppTheme.borderOf(context).withAlpha(30)),
                        itemBuilder: (context, index) {
                          final reason = _cancellationReasons[index];
                          final isSelected = _selectedReasons.contains(reason);
                          return InkWell(
                            onTap: () => _toggleReason(reason),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              child: Row(
                                children: [
                                  Container(
                                    width: 18,
                                    height: 18,
                                    decoration: BoxDecoration(
                                      color: isSelected ? AppTheme.rose500 : Colors.transparent,
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(
                                        color: isSelected ? AppTheme.rose500 : AppTheme.borderOf(context).withAlpha(100),
                                      ),
                                    ),
                                    child: isSelected 
                                        ? const Icon(LucideIcons.check, size: 12, color: Colors.white)
                                        : null,
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    reason,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: isSelected ? AppTheme.rose500 : AppTheme.textPrimaryOf(context),
                                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],

                  if (_selectedReasons.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _selectedReasons.map((reason) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppTheme.rose500.withAlpha(15),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppTheme.rose500.withAlpha(40)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(reason, style: const TextStyle(fontSize: 12, color: AppTheme.rose500, fontWeight: FontWeight.w600)),
                            const SizedBox(width: 6),
                            GestureDetector(
                                onTap: () => _toggleReason(reason),
                                child: const Icon(LucideIcons.x, size: 12, color: AppTheme.rose500),
                            ),
                          ],
                        ),
                      )).toList(),
                    ),
                  ],

                  const SizedBox(height: 20),

                  // Custom Reason Input
                  Text(
                    'OR ADD CUSTOM REASON',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textSecondaryOf(context),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _customReasonController,
                          decoration: InputDecoration(
                            hintText: 'Type custom reason...',
                            hintStyle: TextStyle(color: AppTheme.textSecondaryOf(context).withAlpha(100), fontSize: 14),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            filled: true,
                            fillColor: AppTheme.cardOf(context).withAlpha(100),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: AppTheme.borderOf(context).withAlpha(60)),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: _addCustomReason,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.blue500,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        ),
                        child: const Text('Add'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Location Section
                  Row(
                    children: [
                      const Icon(LucideIcons.mapPin, size: 14, color: AppTheme.rose500),
                      const SizedBox(width: 8),
                      Text(
                        'CURRENT LOCATION',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textSecondaryOf(context),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.blue500.withAlpha(10),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.blue500.withAlpha(30)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppTheme.emerald500.withAlpha(20),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(LucideIcons.mapPin, size: 18, color: AppTheme.emerald500),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Location Captured',
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.emerald500),
                              ),
                              Text(
                                _location['name'],
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textPrimaryOf(context)),
                              ),
                              Text(
                                '${_location['lat']}°N, ${_location['lng']}°E',
                                style: TextStyle(fontSize: 11, color: AppTheme.textSecondaryOf(context), fontFamily: 'monospace'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Notes Section
                  Row(
                    children: [
                      const Icon(LucideIcons.fileText, size: 14, color: AppTheme.blue500),
                      const SizedBox(width: 8),
                      Text(
                        'ADDITIONAL NOTES',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textSecondaryOf(context),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _notesController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: 'Provide more details about the cancellation...',
                      hintStyle: TextStyle(color: AppTheme.textSecondaryOf(context).withAlpha(100), fontSize: 13),
                      contentPadding: const EdgeInsets.all(16),
                      filled: true,
                      fillColor: AppTheme.cardOf(context).withAlpha(100),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: AppTheme.borderOf(context).withAlpha(60)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 100), // Space for footer
                ],
              ),
            ),
          ),

          // Footer
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.cardOf(context),
              border: Border(top: BorderSide(color: AppTheme.borderOf(context).withAlpha(50))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      side: BorderSide(color: AppTheme.borderOf(context)),
                    ),
                    child: const Text('Keep Meeting'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _selectedReasons.isEmpty ? null : () {
                      widget.onCancel({
                        'reasons': _selectedReasons,
                        'notes': _notesController.text,
                        'location': _location,
                      });
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.rose500,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 4,
                      disabledBackgroundColor: AppTheme.rose500.withAlpha(80),
                    ),
                    child: const Text('Confirm Cancel'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
