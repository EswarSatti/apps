import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../theme/app_theme.dart';
import '../../dropdown/multi_select_dropdown.dart';
import '../../../utils/common_ui.dart';

class RescheduleMeetingDialog extends StatefulWidget {
  final Map<String, dynamic> meeting;
  final Function(Map<String, dynamic>) onReschedule;

  const RescheduleMeetingDialog({
    super.key,
    required this.meeting,
    required this.onReschedule,
  });

  static void show(
    BuildContext context, {
    required Map<String, dynamic> meeting,
    required Function(Map<String, dynamic>) onReschedule,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          RescheduleMeetingDialog(meeting: meeting, onReschedule: onReschedule),
    );
  }

  @override
  State<RescheduleMeetingDialog> createState() =>
      _RescheduleMeetingDialogState();
}

class _RescheduleMeetingDialogState extends State<RescheduleMeetingDialog> {
  final List<String> _reschedulingReasons = [
    "Channel Partner Unavailable",
    "Schedule Conflict",
    "Client Request",
    "Weather Conditions",
    "Location Change Required",
    "Priority Meeting",
    "Travel Delays",
    "Other Reason",
  ];

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  final List<String> _selectedReasons = [];
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  // final TextEditingController _customReasonController = TextEditingController();

  bool _otpSent = false;
  bool _otpVerified = false;

  // Mock location for parity
  final Map<String, dynamic> _location = {
    'lat': 18.556972,
    'lng': 73.786508,
    'name': 'Baner, Pune',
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

  /*
  void _addCustomReason() {
    final reason = _customReasonController.text.trim();
    if (reason.isNotEmpty && !_selectedReasons.contains(reason)) {
      setState(() {
        _selectedReasons.add(reason);
        _customReasonController.clear();
      });
    }
  }
  */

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
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final isDark = AppTheme.isDark(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: BoxDecoration(
            color: AppTheme.cardOf(context),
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
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.blue500.withAlpha(15),
                  border: Border(
                    bottom: BorderSide(
                      color: AppTheme.blue500.withAlpha(30),
                      width: 1,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.blue500,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            LucideIcons.calendar,
                            size: CommonUI.getFontSize(
                              context,
                              min: 18,
                              max: 20,
                            ),
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Reschedule Meeting',
                              style: TextStyle(
                                fontSize: CommonUI.getFontSize(
                                  context,
                                  min: 16,
                                  max: 18,
                                ),
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textPrimaryOf(context),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Pick a new date and time',
                              style: TextStyle(
                                fontSize: CommonUI.getFontSize(
                                  context,
                                  min: 10,
                                  max: 11,
                                ),
                                fontWeight: FontWeight.w500,
                                color: AppTheme.textSecondaryOf(context),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppTheme.rose500.withAlpha(15),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppTheme.rose500.withAlpha(40),
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          LucideIcons.x,
                          size: 16,
                          color: AppTheme.rose500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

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
                          color: AppTheme.textFieldBgOf(context).withAlpha(100),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AppTheme.borderOfBorder(
                              context,
                            ).withAlpha(40),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Current Schedule',
                              style: TextStyle(
                                fontSize: CommonUI.getFontSize(
                                  context,
                                  min: 11,
                                  max: 13,
                                ),
                                fontWeight: FontWeight.w800,
                                color: AppTheme.textSecondaryOf(context),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                _buildInfoBadge(
                                  LucideIcons.calendar,
                                  widget.meeting['date'],
                                  AppTheme.textSecondaryOf(context),
                                ),
                                const SizedBox(width: 12),
                                _buildInfoBadge(
                                  LucideIcons.clock,
                                  widget.meeting['time'],
                                  AppTheme.textSecondaryOf(context),
                                  // AppTheme.orange500,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Broker Verification
                      _buildSectionHeader(
                        constraints,
                        LucideIcons.send,
                        'Channel Partner Verification',
                        null,
                      ),
                      const SizedBox(height: 12),
                      _buildOtpSection(),

                      const SizedBox(height: 24),

                      // New Schedule
                      _buildSectionHeader(
                        constraints,
                        LucideIcons.clock,
                        'New Schedule',
                        null,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'New Date *',
                                  style: TextStyle(
                                    fontSize: CommonUI.getFontSize(
                                      context,
                                      min: 9,
                                      max: 11,
                                    ),
                                    fontWeight: FontWeight.w500,
                                    color: AppTheme.textSecondaryOf(context),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                GestureDetector(
                                  onTap: _pickDate,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppTheme.textFieldBgOf(context),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: AppTheme.borderOf(context),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          LucideIcons.calendar,
                                          size: 16,
                                          color: AppTheme.textSecondaryOf(
                                            context,
                                          ).withAlpha(120),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            _selectedDate == null
                                                ? 'dd/mm/yyyy'
                                                : '${_selectedDate!.day.toString().padLeft(2, '0')}/${_selectedDate!.month.toString().padLeft(2, '0')}/${_selectedDate!.year}',
                                            style: TextStyle(
                                              fontSize: CommonUI.getFontSize(
                                                context,
                                                min: 11,
                                                max: 13,
                                              ),
                                              color: _selectedDate == null
                                                  ? AppTheme.textSecondaryOf(
                                                      context,
                                                    ).withAlpha(120)
                                                  : AppTheme.textPrimaryOf(
                                                      context,
                                                    ),
                                            ),
                                          ),
                                        ),
                                        Icon(
                                          LucideIcons.calendar,
                                          size: 14,
                                          color: AppTheme.textPrimaryOf(
                                            context,
                                          ).withAlpha(150),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'New Time *',
                                  style: TextStyle(
                                    fontSize: CommonUI.getFontSize(
                                      context,
                                      min: 9,
                                      max: 11,
                                    ),
                                    fontWeight: FontWeight.w500,
                                    color: AppTheme.textSecondaryOf(context),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                GestureDetector(
                                  onTap: _pickTime,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppTheme.textFieldBgOf(context),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: AppTheme.borderOf(context),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          LucideIcons.clock,
                                          size: 16,
                                          color: AppTheme.textSecondaryOf(
                                            context,
                                          ).withAlpha(120),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            _selectedTime == null
                                                ? '--:-- --'
                                                : _selectedTime!.format(
                                                    context,
                                                  ),
                                            style: TextStyle(
                                              fontSize: CommonUI.getFontSize(
                                                context,
                                                min: 11,
                                                max: 13,
                                              ),
                                              color: _selectedTime == null
                                                  ? AppTheme.textSecondaryOf(
                                                      context,
                                                    ).withAlpha(120)
                                                  : AppTheme.textPrimaryOf(
                                                      context,
                                                    ),
                                            ),
                                          ),
                                        ),
                                        Icon(
                                          LucideIcons.clock,
                                          size: 14,
                                          color: AppTheme.textPrimaryOf(
                                            context,
                                          ).withAlpha(150),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Reasons Section
                      _buildSectionHeader(
                        constraints,
                        LucideIcons.target,
                        'Reason for Rescheduling',
                        AppTheme.rose500,
                      ),
                      const SizedBox(height: 12),
                      _buildReasonSelection(),

                      const SizedBox(height: 24),

                      // Location Section
                      _buildSectionHeader(
                        constraints,
                        LucideIcons.mapPin,
                        'Current Location',
                        AppTheme.rose500,
                      ),
                      const SizedBox(height: 12),
                      _buildLocationSection(),

                      const SizedBox(height: 24),

                      // Notes Section
                      _buildSectionHeader(
                        constraints,
                        LucideIcons.fileText,
                        'Additional Notes',
                        AppTheme.blue500,
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _notesController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText:
                              'Add any additional information about the rescheduling...',
                          hintStyle: TextStyle(
                            color: AppTheme.textSecondaryOf(
                              context,
                            ).withAlpha(100),
                            fontSize: CommonUI.getFontSize(
                              context,
                              min: 11,
                              max: 13,
                            ),
                          ),
                          filled: true,
                          fillColor: AppTheme.textFieldBgOf(
                            context,
                          ).withAlpha(100),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),

              // Footer
              _buildFooter(context, bottomPadding, isDark),
            ],
          ),
        );
      },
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
          Text(
            text,
            style: TextStyle(
              fontSize: CommonUI.getFontSize(context, min: 11, max: 13),
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    BoxConstraints constraints,
    IconData icon,
    String title,
    Color? color,
  ) {
    return Row(
      children: [
        Icon(icon, size: 14, color: color ?? AppTheme.textPrimaryOf(context)),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: CommonUI.getFontSize(context, min: 11, max: 13),
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
            color: AppTheme.textPrimaryOf(context),
          ),
        ),
      ],
    );
  }

  Widget _buildOtpSection() {
    final isDark = AppTheme.isDark(context);
    final boxBg = isDark
        ? const Color(0xFF78350F).withAlpha(50)
        : const Color(0xFFFFFBEB);
    final boxBorder = isDark
        ? const Color(0xFFD97706).withAlpha(80)
        : const Color(0xFFFEF3C7);
    final titleColor = AppTheme.textPrimaryOf(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: boxBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: boxBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!_otpSent) ...[
            Text(
              'Channel Partner Verification Required',
              style: TextStyle(
                fontSize: CommonUI.getFontSize(context, min: 11, max: 13),
                fontWeight: FontWeight.w700,
                color: titleColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'An OTP will be sent to ${widget.meeting['cpName']} (${widget.meeting['mobile']}) for verification',
              style: TextStyle(
                fontSize: CommonUI.getFontSize(context, min: 9, max: 11),
                color: AppTheme.textSecondaryOf(context),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _sendOtp,
              icon: Icon(
                LucideIcons.send,
                size: CommonUI.getFontSize(context, min: 12, max: 14),
              ),
              label: const Text('Send OTP to Channel Partner'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.blue500,
                foregroundColor: Colors.white,
                textStyle: TextStyle(
                  fontSize: CommonUI.getFontSize(context, min: 10, max: 12),
                  fontWeight: FontWeight.bold,
                  inherit: false,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ] else if (!_otpVerified) ...[
            Text(
              'Enter Verification Code',
              style: TextStyle(
                fontSize: CommonUI.getFontSize(context, min: 11, max: 13),
                fontWeight: FontWeight.w700,
                color: titleColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'OTP sent to ${widget.meeting['cpName']} (${widget.meeting['mobile']})',
              style: TextStyle(
                fontSize: CommonUI.getFontSize(context, min: 9, max: 11),
                color: AppTheme.textSecondaryOf(context),
              ),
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
                    style: TextStyle(
                      fontSize: CommonUI.getFontSize(context, min: 9, max: 11),
                      letterSpacing: 8,
                      fontWeight: FontWeight.w800,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Enter 4-digit OTP',
                      counterText: '',
                      filled: true,
                      fillColor: AppTheme.textFieldBgOf(context),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppTheme.borderOf(context),
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _otpController.text.length == 4
                      ? _verifyOtp
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.emerald500,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: AppTheme.emerald500.withAlpha(80),
                    disabledForegroundColor: Colors.white.withAlpha(150),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                  ),
                  child: Text(
                    'Verify',
                    style: TextStyle(
                      fontSize: CommonUI.getFontSize(context, min: 10, max: 13),
                      inherit: false,
                    ),
                  ),
                ),
              ],
            ),
          ] else ...[
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppTheme.emerald500,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    LucideIcons.check,
                    color: Colors.white,
                    size: 12,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'Verification Success',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppTheme.emerald500,
                    fontSize: CommonUI.getFontSize(context, min: 11, max: 13),
                  ),
                ),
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
        MultiSelectDropdown(
          options: _reschedulingReasons,
          selected: _selectedReasons,
          placeholder: 'Select rescheduling reasons...',
          activeColor: AppTheme.blue500,
          selectedLabel: 'reason(s) selected',
          onChange: (reasons) {
            setState(() {
              _selectedReasons.clear();
              _selectedReasons.addAll(reasons);
            });
          },
        ),
        if (_selectedReasons.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _selectedReasons
                .map(
                  (reason) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.blue400.withAlpha(15),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppTheme.blue500.withAlpha(40)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          reason,
                          style: TextStyle(
                            fontSize: CommonUI.getFontSize(
                              context,
                              min: 10,
                              max: 12,
                            ),
                            color: AppTheme.blue500,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: () => _toggleReason(reason),
                          child: Icon(
                            LucideIcons.x,
                            size: 12,
                            color: AppTheme.blue500,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
        /*  const SizedBox(height: 16),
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
                  hintStyle: TextStyle(
                    color: AppTheme.textSecondaryOf(context).withAlpha(100),
                    fontSize: 14,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  filled: true,
                  fillColor: AppTheme.textFieldBgOf(context),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppTheme.borderOf(context).withAlpha(60),
                    ),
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
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              child: const Text('Add'),
            ),
          ],
        ),
      */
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
            decoration: BoxDecoration(
              color: AppTheme.emerald500.withAlpha(20),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              LucideIcons.mapPin,
              size: 18,
              color: AppTheme.emerald500,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Location Captured',
                  style: TextStyle(
                    fontSize: CommonUI.getFontSize(context, min: 10, max: 12),
                    fontWeight: FontWeight.w600,
                    color: AppTheme.emerald500,
                  ),
                ),
                Text(
                  _location['name'],
                  style: TextStyle(
                    fontSize: CommonUI.getFontSize(context, min: 14, max: 16),
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimaryOf(context),
                  ),
                ),
                Text(
                  '${_location['lat']}°N, ${_location['lng']}°E',
                  style: TextStyle(
                    fontSize: CommonUI.getFontSize(context, min: 9, max: 11),
                    color: AppTheme.textSecondaryOf(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context, double bottomPadding, bool isDark) {
    return Container(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 12,
        bottom: bottomPadding > 0 ? bottomPadding + 8 : 16,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? AppTheme.darkSurface.withAlpha(230)
            : AppTheme.cardOf(context).withAlpha(248),
        border: Border(
          top: BorderSide(
            color: AppTheme.borderOf(context).withAlpha(isDark ? 200 : 230),
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                side: BorderSide(color: AppTheme.borderOf(context)),
              ),
              child: Text(
                'Cancel',
                style: TextStyle(
                  fontSize: CommonUI.getFontSize(context, min: 11, max: 13),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed:
                  (_otpVerified &&
                      _selectedDate != null &&
                      _selectedTime != null &&
                      _selectedReasons.isNotEmpty)
                  ? () {
                      widget.onReschedule({
                        'newDate': _selectedDate.toString(),
                        'newTime': _selectedTime!.format(context),
                        'reasons': _selectedReasons,
                        'notes': _notesController.text,
                        'location': _location,
                      });
                      Navigator.of(context).pop();
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.blue500,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                disabledBackgroundColor: AppTheme.blue500.withAlpha(80),
              ),
              icon: Icon(
                LucideIcons.checkCircle,
                size: CommonUI.getFontSize(context, min: 12, max: 16),
              ),
              label: Text(
                'Confirm Reschedule',
                style: TextStyle(
                  fontSize: CommonUI.getFontSize(context, min: 11, max: 13),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
