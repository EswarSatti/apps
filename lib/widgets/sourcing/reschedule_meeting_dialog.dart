import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../theme/app_theme.dart';

class RescheduleMeetingDialog extends StatefulWidget {
  final Map<String, dynamic> meeting;
  final Function(Map<String, dynamic>) onReschedule;

  const RescheduleMeetingDialog({
    super.key,
    required this.meeting,
    required this.onReschedule,
  });

  static void show(BuildContext context, {
    required Map<String, dynamic> meeting,
    required Function(Map<String, dynamic>) onReschedule,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => RescheduleMeetingDialog(
        meeting: meeting,
        onReschedule: onReschedule,
      ),
    );
  }

  @override
  State<RescheduleMeetingDialog> createState() => _RescheduleMeetingDialogState();
}

class _RescheduleMeetingDialogState extends State<RescheduleMeetingDialog> {
  final List<String> _reschedulingReasons = [
    "Broker Unavailable",
    "Schedule Conflict",
    "Client Request",
    "Weather Conditions",
    "Location Change Required",
    "Priority Meeting",
    "Travel Delays"
  ];

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  final List<String> _selectedReasons = [];
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  
  bool _otpSent = false;
  bool _otpVerified = false;
  bool _showReasonDropdown = false;

  // Mock location for parity
  final Map<String, dynamic> _location = {
    'lat': 18.556972,
    'lng': 73.786508,
    'name': 'Baner, Pune'
  };

  void _sendOtp() {
    setState(() => _otpSent = true);
  }

  void _verifyOtp() {
    if (_otpController.text.length == 4) {
      setState(() => _otpVerified = true);
    }
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) {
      setState(() => _selectedDate = date);
    }
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time != null) {
      setState(() => _selectedTime = time);
    }
  }

  void _toggleReason(String reason) {
    setState(() {
      if (_selectedReasons.contains(reason)) {
        _selectedReasons.remove(reason);
      } else {
        _selectedReasons.add(reason);
      }
    });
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
                        color: AppTheme.blue500.withAlpha(20),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(LucideIcons.refreshCw, size: 20, color: AppTheme.blue500),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Reschedule Meeting',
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
                  // Current Schedule Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.cardOf(context).withAlpha(100),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppTheme.borderOf(context).withAlpha(40)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CURRENT SCHEDULE',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.textSecondaryOf(context),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            _buildInfoBadge(LucideIcons.calendar, widget.meeting['date'], AppTheme.blue500),
                            const SizedBox(width: 12),
                            _buildInfoBadge(LucideIcons.clock, widget.meeting['time'], AppTheme.orange500),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Broker Verification
                  _buildSectionHeader(LucideIcons.send, 'BROKER VERIFICATION', AppTheme.blue500),
                  const SizedBox(height: 12),
                  _buildOtpSection(),

                  const SizedBox(height: 24),

                  // New Schedule
                  _buildSectionHeader(LucideIcons.clock, 'NEW SCHEDULE', AppTheme.emerald500),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: _pickDate,
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppTheme.cardOf(context).withAlpha(100),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppTheme.borderOf(context).withAlpha(60)),
                            ),
                            child: Row(
                              children: [
                                const Icon(LucideIcons.calendar, size: 16, color: AppTheme.blue500),
                                const SizedBox(width: 12),
                                Text(
                                  _selectedDate == null ? 'Select Date' : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                                  style: TextStyle(fontSize: 14, color: _selectedDate == null ? AppTheme.textSecondaryOf(context).withAlpha(120) : AppTheme.textPrimaryOf(context)),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: _pickTime,
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppTheme.cardOf(context).withAlpha(100),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppTheme.borderOf(context).withAlpha(60)),
                            ),
                            child: Row(
                              children: [
                                const Icon(LucideIcons.clock, size: 16, color: AppTheme.orange500),
                                const SizedBox(width: 12),
                                Text(
                                  _selectedTime == null ? 'Select Time' : _selectedTime!.format(context),
                                  style: TextStyle(fontSize: 14, color: _selectedTime == null ? AppTheme.textSecondaryOf(context).withAlpha(120) : AppTheme.textPrimaryOf(context)),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Reasons Section
                  _buildSectionHeader(LucideIcons.target, 'REASON FOR RESCHEDULING', AppTheme.rose500),
                  const SizedBox(height: 12),
                  _buildReasonSelection(),

                  const SizedBox(height: 24),

                  // Location Section
                  _buildSectionHeader(LucideIcons.mapPin, 'CURRENT LOCATION', AppTheme.rose500),
                  const SizedBox(height: 12),
                  _buildLocationSection(),

                  const SizedBox(height: 24),

                  // Notes Section
                  _buildSectionHeader(LucideIcons.fileText, 'ADDITIONAL NOTES', AppTheme.blue500),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _notesController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'Add any additional information...',
                      filled: true,
                      fillColor: AppTheme.cardOf(context).withAlpha(100),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                  ),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

          // Footer
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildInfoBadge(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withAlpha(15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 8),
          Text(text, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: color)),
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
            letterSpacing: 0.5,
            color: AppTheme.textSecondaryOf(context),
          ),
        ),
      ],
    );
  }

  Widget _buildOtpSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.amber500.withAlpha(10),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.amber500.withAlpha(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!_otpSent) ...[
            Text(
              'OTP will be sent to ${widget.meeting['cpName']} (${widget.meeting['mobile']}) for verification',
              style: TextStyle(fontSize: 12, color: AppTheme.textSecondaryOf(context)),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _sendOtp,
              icon: const Icon(LucideIcons.send, size: 16),
              label: const Text('Send OTP to Broker'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.blue500,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ] else if (!_otpVerified) ...[
            const Text(
              'OTP sent to broker!',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.emerald500),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _otpController,
                    keyboardType: TextInputType.number,
                    maxLength: 4,
                    textAlign: TextAlign.center,
                    style: const TextStyle(letterSpacing: 8, fontWeight: FontWeight.w800),
                    decoration: InputDecoration(
                      hintText: '0000',
                      counterText: '',
                      filled: true,
                      fillColor: AppTheme.cardOf(context),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _verifyOtp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.emerald500,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  ),
                  child: const Text('Verify'),
                ),
              ],
            ),
          ] else ...[
            const Row(
              children: [
                Icon(LucideIcons.checkCircle2, color: AppTheme.emerald500, size: 20),
                SizedBox(width: 12),
                Text('Verification Success', style: TextStyle(fontWeight: FontWeight.w700, color: AppTheme.emerald500)),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildReasonSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
                  _selectedReasons.isEmpty ? 'Select rescheduling reasons...' : '${_selectedReasons.length} selected',
                  style: TextStyle(fontSize: 14, color: _selectedReasons.isEmpty ? AppTheme.textSecondaryOf(context).withAlpha(100) : AppTheme.textPrimaryOf(context)),
                ),
                Icon(_showReasonDropdown ? LucideIcons.chevronUp : LucideIcons.chevronDown, size: 18),
              ],
            ),
          ),
        ),
        if (_showReasonDropdown) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.cardOf(context),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.borderOf(context).withAlpha(60)),
            ),
            child: Column(
              children: _reschedulingReasons.map((reason) {
                final isSelected = _selectedReasons.contains(reason);
                return InkWell(
                  onTap: () => _toggleReason(reason),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                    child: Row(
                      children: [
                        Icon(isSelected ? LucideIcons.checkCircle2 : LucideIcons.circle, size: 18, color: isSelected ? AppTheme.blue500 : AppTheme.textSecondaryOf(context)),
                        const SizedBox(width: 12),
                        Text(reason, style: TextStyle(fontSize: 13, color: isSelected ? AppTheme.blue500 : AppTheme.textPrimaryOf(context))),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
        if (_selectedReasons.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _selectedReasons.map((r) => Chip(
              label: Text(r, style: const TextStyle(fontSize: 10, color: AppTheme.blue500, fontWeight: FontWeight.w700)),
              backgroundColor: AppTheme.blue500.withAlpha(20),
              side: BorderSide.none,
              padding: EdgeInsets.zero,
              onDeleted: () => _toggleReason(r),
              deleteIcon: const Icon(LucideIcons.x, size: 12, color: AppTheme.blue500),
            )).toList(),
          ),
        ],
      ],
    );
  }

  Widget _buildLocationSection() {
    return Container(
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
            decoration: BoxDecoration(color: AppTheme.emerald500.withAlpha(20), shape: BoxShape.circle),
            child: const Icon(LucideIcons.mapPin, size: 18, color: AppTheme.emerald500),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Location Captured', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.emerald500)),
                Text(_location['name'], style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textPrimaryOf(context))),
                Text('${_location['lat']}°N, ${_location['lng']}°E', style: TextStyle(fontSize: 11, color: AppTheme.textSecondaryOf(context))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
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
              ),
              child: const Text('Cancel'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: (_otpVerified && _selectedDate != null && _selectedTime != null && _selectedReasons.isNotEmpty) ? () {
                widget.onReschedule({
                  'newDate': _selectedDate.toString(),
                  'newTime': _selectedTime!.format(context),
                  'reasons': _selectedReasons,
                  'notes': _notesController.text,
                  'location': _location,
                });
                Navigator.of(context).pop();
              } : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.blue500,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                disabledBackgroundColor: AppTheme.blue500.withAlpha(80),
              ),
              child: const Text('Confirm Reschedule'),
            ),
          ),
        ],
      ),
    );
  }
}
