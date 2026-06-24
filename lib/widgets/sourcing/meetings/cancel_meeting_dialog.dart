import 'package:acro_builder/utils/common_ui.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../theme/app_theme.dart';
import '../../dropdown/multi_select_dropdown.dart';

class CancelMeetingDialog extends StatefulWidget {
  final Map<String, dynamic> meeting;
  final Function(Map<String, dynamic>) onCancel;

  const CancelMeetingDialog({
    super.key,
    required this.meeting,
    required this.onCancel,
  });

  static void show(
    BuildContext context, {
    required Map<String, dynamic> meeting,
    required Function(Map<String, dynamic>) onCancel,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          CancelMeetingDialog(meeting: meeting, onCancel: onCancel),
    );
  }

  @override
  State<CancelMeetingDialog> createState() => _CancelMeetingDialogState();
}

class _CancelMeetingDialogState extends State<CancelMeetingDialog> {
  final List<String> _cancellationReasons = [
    "Channel Partner Unavailable",
    "Schedule Conflict",
    "Emergency Situation",
    "Client Request",
    "Weather Conditions",
    "Location Issues",
    "Technical Problems",
    "Other Reason",
  ];

  final List<String> _selectedReasons = [];
  final TextEditingController _notesController = TextEditingController();

  // Mock location for parity with React logic
  final Map<String, dynamic> _location = {
    'lat': 18.556972,
    'lng': 73.786508,
    'name': 'Baner, Pune',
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

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme.isDark(context);
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final warningBg = isDark
        ? const Color(0xFF450A0A).withAlpha(102)
        : const Color(0xFFFEF2F2);
    final warningBorder = isDark
        ? const Color(0xFF991B1B).withAlpha(102)
        : const Color(0xFFFEE2E2);
    final warningTitleColor = isDark
        ? const Color(0xFFFCA5A5)
        : const Color(0xFF991B1B);
    final warningTextColor = isDark
        ? const Color(0xFFFCA5A5).withAlpha(204)
        : const Color(0xFFB91C1C);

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
                    color: AppTheme.borderOf(context).withAlpha(80),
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
                  color: AppTheme.rose500.withAlpha(15),
                  border: Border(
                    bottom: BorderSide(
                      color: AppTheme.rose500.withAlpha(30),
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
                            color: AppTheme.rose500,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            LucideIcons.xCircle,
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
                              'Cancel Meeting',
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
                              'This action cannot be undone',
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
                      // Warning Message
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: warningBg,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: warningBorder),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              LucideIcons.alertTriangle,
                              size: 18,
                              color: AppTheme.rose500,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Are you sure you want to cancel this meeting?',
                                    style: TextStyle(
                                      fontSize: CommonUI.getFontSize(
                                        context,
                                        min: 11,
                                        max: 13,
                                      ),
                                      fontWeight: FontWeight.w600,
                                      color: warningTitleColor,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Meeting with ${widget.meeting['cpName']} (${widget.meeting['meetingId']}) will be permanently cancelled. A notification will be sent to the channel partner.',
                                    style: TextStyle(
                                      fontSize: CommonUI.getFontSize(
                                        context,
                                        min: 9,
                                        max: 11,
                                      ),
                                      color: AppTheme.rose500,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      Row(
                        children: [
                          const Icon(
                            LucideIcons.xCircle,
                            size: 14,
                            color: AppTheme.rose500,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Reason for Cancellation',
                            style: TextStyle(
                              fontSize: CommonUI.getFontSize(
                                context,
                                min: 11,
                                max: 13,
                              ),
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textPrimaryOf(context),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Select reasons (multiple allowed) *',
                        style: TextStyle(
                          fontSize: CommonUI.getFontSize(
                            context,
                            min: 9,
                            max: 11,
                          ),
                          color: AppTheme.textSecondaryOf(context),
                        ),
                      ),
                      const SizedBox(height: 12),

                      MultiSelectDropdown(
                        options: _cancellationReasons,
                        selected: _selectedReasons,
                        placeholder: 'Select cancellation reasons...',
                        activeColor: AppTheme.rose500,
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
                                    color: AppTheme.rose500.withAlpha(15),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: AppTheme.rose500.withAlpha(40),
                                    ),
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
                                          color: AppTheme.rose500,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      GestureDetector(
                                        onTap: () => _toggleReason(reason),
                                        child: const Icon(
                                          LucideIcons.x,
                                          size: 12,
                                          color: AppTheme.rose500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],

                      const SizedBox(height: 20),

                      // Location Section
                      Row(
                        children: [
                          const Icon(
                            LucideIcons.mapPin,
                            size: 14,
                            color: AppTheme.rose500,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Current Location',
                            style: TextStyle(
                              fontSize: CommonUI.getFontSize(
                                context,
                                min: 11,
                                max: 13,
                              ),
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textPrimaryOf(context),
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
                          border: Border.all(
                            color: AppTheme.blue500.withAlpha(30),
                          ),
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
                                      fontSize: CommonUI.getFontSize(
                                        context,
                                        min: 10,
                                        max: 12,
                                      ),
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.emerald500,
                                    ),
                                  ),
                                  Text(
                                    _location['name'],
                                    style: TextStyle(
                                      fontSize: CommonUI.getFontSize(
                                        context,
                                        min: 14,
                                        max: 16,
                                      ),
                                      fontWeight: FontWeight.w800,
                                      color: AppTheme.textPrimaryOf(context),
                                    ),
                                  ),
                                  Text(
                                    '${_location['lat']}°N, ${_location['lng']}°E',
                                    style: TextStyle(
                                      fontSize: CommonUI.getFontSize(
                                        context,
                                        min: 9,
                                        max: 11,
                                      ),
                                      color: AppTheme.textSecondaryOf(context),
                                      fontFamily: 'monospace',
                                    ),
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
                          const Icon(
                            LucideIcons.fileText,
                            size: 14,
                            color: AppTheme.blue500,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Additional Notes',
                            style: TextStyle(
                              fontSize: CommonUI.getFontSize(
                                context,
                                min: 11,
                                max: 13,
                              ),
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textPrimaryOf(context),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _notesController,
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText:
                              'Provide more details about the cancellation reason, next steps, or any other relevant information...',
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
                          contentPadding: const EdgeInsets.all(16),
                          filled: true,
                          fillColor: AppTheme.textFieldBgOf(context),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                              color: AppTheme.borderOf(context).withAlpha(60),
                            ),
                          ),
                        ),
                      ),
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
              Container(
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
                      color: AppTheme.borderOf(
                        context,
                      ).withAlpha(isDark ? 200 : 230),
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
                          'Keep Meeting',
                          style: TextStyle(
                            fontSize: CommonUI.getFontSize(
                              context,
                              min: 11,
                              max: 13,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _selectedReasons.isEmpty
                            ? null
                            : () {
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
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 4,
                          disabledBackgroundColor: AppTheme.rose500.withAlpha(
                            80,
                          ),
                        ),
                        icon: Icon(
                          LucideIcons.xCircle,
                          size: CommonUI.getFontSize(context, min: 12, max: 16),
                        ),
                        label: Text(
                          'Confirm Cancellation',
                          style: TextStyle(
                            fontSize: CommonUI.getFontSize(
                              context,
                              min: 11,
                              max: 13,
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
        );
      },
    );
  }
}
