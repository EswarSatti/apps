import 'package:acro_builder/utils/common_ui.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../theme/app_theme.dart';
import '../../../services/sourcing_action_service.dart';
import '../../dropdown/multi_select_dropdown.dart';

class CompleteMeetingDialog extends StatefulWidget {
  final Map<String, dynamic> meeting;
  final Function(Map<String, dynamic>) onComplete;

  const CompleteMeetingDialog({
    super.key,
    required this.meeting,
    required this.onComplete,
  });

  static void show(
    BuildContext context, {
    required Map<String, dynamic> meeting,
    required Function(Map<String, dynamic>) onComplete,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          CompleteMeetingDialog(meeting: meeting, onComplete: onComplete),
    );
  }

  @override
  State<CompleteMeetingDialog> createState() => _CompleteMeetingDialogState();
}

class _CompleteMeetingDialogState extends State<CompleteMeetingDialog> {
  final List<String> _outcomeOptions = [
    "Property Discussion Completed",
    "Commission Terms Agreed",
    "Training Delivered",
    "Issue Resolved",
    "Follow-up Required",
    "Contract Signed",
    "Site Visit Scheduled",
    "Other Reason",
  ];

  final List<String> _selectedOutcomes = [];
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  bool _otpSent = false;
  bool _otpVerified = false;
  bool _selfieUploaded = false;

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

  void _toggleOutcome(String outcome) {
    setState(() {
      if (_selectedOutcomes.contains(outcome)) {
        _selectedOutcomes.remove(outcome);
      } else {
        _selectedOutcomes.add(outcome);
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
                  color: AppTheme.emerald500.withAlpha(15),
                  border: Border(
                    bottom: BorderSide(
                      color: AppTheme.emerald500.withAlpha(30),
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
                            color: AppTheme.emerald500,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            LucideIcons.checkCircle,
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
                              'Complete Meeting',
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
                              'Verify and close this meeting',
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
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Meeting Summary Card
                      _buildSummaryCard(),

                      const SizedBox(height: 24),

                      // Channel Partner Verification
                      _buildSectionHeader(
                        constraints,
                        LucideIcons.send,
                        'Channel Partner Verification',
                        null,
                      ),
                      const SizedBox(height: 12),
                      _buildOtpSection(),

                      const SizedBox(height: 24),

                      // Selfie Section
                      _buildSectionHeader(
                        constraints,
                        LucideIcons.camera,
                        'Selfie with Channel Partner',
                        null,
                      ),
                      const SizedBox(height: 12),
                      _buildSelfieSection(),

                      const SizedBox(height: 24),

                      // Location Section
                      _buildSectionHeader(
                        constraints,
                        LucideIcons.mapPin,
                        'Meeting Location',
                        AppTheme.rose500,
                      ),
                      const SizedBox(height: 12),
                      _buildLocationSection(),

                      const SizedBox(height: 24),

                      // Outcome Section
                      _buildSectionHeader(
                        constraints,
                        LucideIcons.target,
                        'Meeting Outcome',
                        AppTheme.emerald500,
                      ),
                      const SizedBox(height: 12),
                      _buildOutcomeSelection(),

                      const SizedBox(height: 24),

                      // Notes Section
                      _buildSectionHeader(
                        constraints,
                        LucideIcons.fileText,
                        'Meeting Notes & Discussion Points',
                        AppTheme.blue500,
                      ),
                      const SizedBox(height: 12),
                      _buildNotesSection(),
                      const SizedBox(height: 10),
                      Text(
                        'These notes will be saved in the meeting history for future reference',
                        style: TextStyle(
                          fontSize: CommonUI.getFontSize(
                            context,
                            min: 9,
                            max: 11,
                          ),

                          color: AppTheme.textSecondaryOf(context),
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

  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 5),
      decoration: BoxDecoration(
        color: AppTheme.textFieldBgOf(context).withAlpha(100),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.borderOfBorder(context).withAlpha(80),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text(
              'Meeting Summary',
              style: TextStyle(
                fontSize: CommonUI.getFontSize(context, min: 11.0, max: 13.0),
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimaryOf(context),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Table(
            columnWidths: const {
              0: FlexColumnWidth(1.2),
              1: FlexColumnWidth(1.0),
            },
            children: [
              TableRow(
                children: [
                  TableCell(
                    verticalAlignment: TableCellVerticalAlignment.middle,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppTheme.borderOf(context),
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Channel Partner',
                              style: TextStyle(
                                fontSize: CommonUI.getFontSize(
                                  context,
                                  min: 8.0,
                                  max: 10.0,
                                ),
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textPrimaryOf(context),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              widget.meeting['cpName'] ?? 'Rajesh Kumar',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: CommonUI.getFontSize(
                                  context,
                                  min: 9.0,
                                  max: 11.0,
                                ),
                                fontWeight: FontWeight.w600,
                                color: AppTheme.emerald500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  TableCell(
                    verticalAlignment: TableCellVerticalAlignment.middle,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Row(
                        children: [
                          Icon(
                            LucideIcons.calendar,
                            size: CommonUI.getFontSize(
                              context,
                              min: 12.0,
                              max: 14.0,
                            ),
                            color: AppTheme.blue500,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              widget.meeting['date'] ?? 'Jan 25, 2025',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: CommonUI.getFontSize(
                                  context,
                                  min: 9.0,
                                  max: 11.0,
                                ),
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textPrimaryOf(context),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              TableRow(
                children: [
                  TableCell(
                    verticalAlignment: TableCellVerticalAlignment.middle,
                    child: Row(
                      children: [
                        Icon(
                          LucideIcons.clock,
                          size: CommonUI.getFontSize(
                            context,
                            min: 12.0,
                            max: 14.0,
                          ),
                          color: AppTheme.textSecondaryOf(
                            context,
                          ).withAlpha(120),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Scheduled: ${widget.meeting['time'] ?? '10:00 AM'}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: CommonUI.getFontSize(
                                context,
                                min: 9.0,
                                max: 11.0,
                              ),
                              fontWeight: FontWeight.w600,
                              color: AppTheme.emerald500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  TableCell(
                    verticalAlignment: TableCellVerticalAlignment.middle,
                    child: Row(
                      children: [
                        Icon(
                          LucideIcons.clock,
                          size: CommonUI.getFontSize(
                            context,
                            min: 12.0,
                            max: 14.0,
                          ),
                          color: AppTheme.emerald500,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Completed: 10:30:35 AM',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: CommonUI.getFontSize(
                                context,
                                min: 9.0,
                                max: 11.0,
                              ),
                              fontWeight: FontWeight.w600,
                              color: AppTheme.emerald500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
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
            fontSize: CommonUI.getFontSize(context, min: 10, max: 14),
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
              'Channel Partner will send OTP to manager for completion verification',
              style: TextStyle(
                fontSize: CommonUI.getFontSize(context, min: 10.0, max: 12.0),
                color: AppTheme.textPrimaryOf(context),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _sendOtp,
              icon: const Icon(LucideIcons.send, size: 16),
              label: Text('Send OTP Request to Channel Partner'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.amber500,
                foregroundColor: Colors.white,
                textStyle: TextStyle(
                  fontSize: CommonUI.getFontSize(context, min: 12, max: 14),
                  inherit: false,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ] else if (!_otpVerified) ...[
            Text(
              'OTP sent to channel partner!',
              style: TextStyle(
                fontSize: CommonUI.getFontSize(context, min: 11, max: 13),
                fontWeight: FontWeight.w600,
                color: AppTheme.emerald500,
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
                    onChanged: (val) {
                      setState(() {});
                    },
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
                      ),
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
                Icon(
                  LucideIcons.checkCircle2,
                  color: AppTheme.emerald500,
                  size: CommonUI.getFontSize(context, min: 12, max: 14),
                ),
                SizedBox(width: 12),
                Text(
                  'OTP Verified Successfully',
                  style: TextStyle(
                    fontSize: CommonUI.getFontSize(context, min: 12, max: 14),
                    fontWeight: FontWeight.w700,
                    color: AppTheme.emerald500,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSelfieSection() {
    return GestureDetector(
      onTap: _selfieUploaded
          ? null
          : () {
              SourcingActionService.triggerPhotoSelection(
                context,
                onPhotoSelected: (photo) {
                  setState(() {
                    _selfieUploaded = true;
                  });
                },
              );
            },
      child: CustomPaint(
        painter: DashedRectPainter(
          color: _selfieUploaded
              ? AppTheme.violet500.withAlpha(80)
              : AppTheme.blue500.withAlpha(80),
          borderRadius: 12.0,
          strokeWidth: 1.2,
          dashLength: 6.0,
          gap: 4.0,
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          decoration: BoxDecoration(
            color: _selfieUploaded
                ? AppTheme.violet500.withAlpha(8)
                : AppTheme.textFieldBgOf(context),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (_selfieUploaded) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.violet500.withAlpha(20),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    LucideIcons.check,
                    size: 28,
                    color: AppTheme.violet500,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Selfie Uploaded Successfully!',
                  style: TextStyle(
                    fontSize: CommonUI.getFontSize(context, min: 11, max: 13),
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimaryOf(context),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Verification requirements met',
                  style: TextStyle(
                    fontSize: CommonUI.getFontSize(context, min: 9, max: 11),
                    color: AppTheme.textSecondaryOf(context),
                  ),
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      _selfieUploaded = false;
                    });
                  },
                  icon: const Icon(
                    LucideIcons.trash2,
                    size: 14,
                    color: AppTheme.rose500,
                  ),
                  label: Text(
                    'Remove Selfie',
                    style: TextStyle(
                      color: AppTheme.rose500,
                      fontSize: CommonUI.getFontSize(context, min: 10, max: 12),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppTheme.rose500, width: 1),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ] else ...[
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.textFieldBgOf(
                      context,
                    ), //AppTheme.blue500.withAlpha(10),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    LucideIcons.camera,
                    size: CommonUI.getFontSize(context, min: 24, max: 28),
                    color: AppTheme.textSecondaryOf(context),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Upload selfie with channel partner',
                  style: TextStyle(
                    fontSize: CommonUI.getFontSize(context, min: 11, max: 13),
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimaryOf(context),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Required for meeting verification',
                  style: TextStyle(
                    fontSize: CommonUI.getFontSize(context, min: 9, max: 11),
                    color: AppTheme.textSecondaryOf(context).withAlpha(160),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    SourcingActionService.triggerPhotoSelection(
                      context,
                      onPhotoSelected: (photo) {
                        setState(() {
                          _selfieUploaded = true;
                        });
                      },
                    );
                  },
                  icon: Icon(
                    LucideIcons.upload,
                    size: CommonUI.getFontSize(context, min: 16, max: 20),
                    color: Colors.white,
                  ),
                  label: Text(
                    'Upload Selfie',
                    style: TextStyle(
                      fontSize: CommonUI.getFontSize(context, min: 12, max: 14),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.blue500,
                    elevation: 0,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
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
            child: Icon(
              LucideIcons.mapPin,
              size: CommonUI.getFontSize(context, min: 16, max: 18),
              color: AppTheme.emerald500,
            ),
          ),
          SizedBox(width: 16),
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

  Widget _buildOutcomeSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select outcomes (multiple allowed) *',
          style: TextStyle(
            fontSize: CommonUI.getFontSize(context, min: 10, max: 12),
            color: AppTheme.textSecondaryOf(context),
          ),
        ),
        SizedBox(height: 8),
        MultiSelectDropdown(
          options: _outcomeOptions,
          selected: _selectedOutcomes,
          placeholder: 'Select meeting outcomes...',
          activeColor: AppTheme.emerald500,
          selectedLabel: 'outcome(s) selected',
          onChange: (outcomes) {
            setState(() {
              _selectedOutcomes.clear();
              _selectedOutcomes.addAll(outcomes);
            });
          },
        ),
        if (_selectedOutcomes.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _selectedOutcomes
                .map(
                  (o) => Chip(
                    label: Text(
                      o,
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppTheme.emerald500,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    backgroundColor: AppTheme.emerald500.withAlpha(20),
                    side: BorderSide.none,
                    padding: EdgeInsets.zero,
                    onDeleted: () => _toggleOutcome(o),
                    deleteIcon: const Icon(
                      LucideIcons.x,
                      size: 12,
                      color: AppTheme.emerald500,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
        /*   const SizedBox(height: 16),
        Text(
          'OR ADD CUSTOM OUTCOME',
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
                controller: _customOutcomeController,
                decoration: InputDecoration(
                  hintText: 'Type custom outcome...',
                  hintStyle: TextStyle(
                    color: AppTheme.textSecondaryOf(context).withAlpha(100),
                    fontSize: 14,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  filled: true,
                  fillColor: AppTheme.cardOf(context).withAlpha(100),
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
              onPressed: _addCustomOutcome,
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

  Widget _buildNotesSection() {
    return TextField(
      controller: _notesController,
      maxLines: 4,
      decoration: InputDecoration(
        hintText:
            'Document key discussion points, action items, client feedback, follow-up requirements, and any other relevant information from the meeting...',
        hintStyle: TextStyle(
          color: AppTheme.textSecondaryOf(context).withAlpha(100),
          fontSize: CommonUI.getFontSize(context, min: 11, max: 13),
        ),
        filled: true,
        fillColor: AppTheme.textFieldBgOf(context).withAlpha(100),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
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
              onPressed: (_otpVerified && _selectedOutcomes.isNotEmpty)
                  ? () {
                      widget.onComplete({
                        'outcomes': _selectedOutcomes,
                        'notes': _notesController.text,
                        'location': _location,
                        'selfieUploaded': _selfieUploaded,
                      });
                      Navigator.of(context).pop();
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.emerald500,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                disabledBackgroundColor: AppTheme.emerald500.withAlpha(80),
              ),
              icon: Icon(
                LucideIcons.checkCircle,
                size: CommonUI.getFontSize(context, min: 12, max: 16),
              ),
              label: Text(
                'Complete Meeting',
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

class DashedRectPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;
  final double dashLength;
  final double borderRadius;

  DashedRectPainter({
    this.color = const Color(0xFFBFDBFE),
    this.strokeWidth = 1.0,
    this.gap = 4.0,
    this.dashLength = 6.0,
    this.borderRadius = 12.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          Radius.circular(borderRadius),
        ),
      );

    final dashPath = Path();
    for (final metric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < metric.length) {
        dashPath.addPath(
          metric.extractPath(distance, distance + dashLength),
          Offset.zero,
        );
        distance += dashLength + gap;
      }
    }
    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(covariant DashedRectPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.gap != gap ||
        oldDelegate.dashLength != dashLength ||
        oldDelegate.borderRadius != borderRadius;
  }
}
