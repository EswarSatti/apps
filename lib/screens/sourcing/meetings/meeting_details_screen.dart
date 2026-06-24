import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../models/sourcing/sourcing_entities.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/sourcing/meetings/cancel_meeting_dialog.dart';
import '../../../widgets/sourcing/meetings/complete_meeting_dialog.dart';
import '../../../widgets/sourcing/meetings/reschedule_meeting_dialog.dart';

class MeetingDetailsScreen extends StatelessWidget {
  final SourcingMeetingModel meeting;

  const MeetingDetailsScreen({super.key, required this.meeting});

  @override
  Widget build(BuildContext context) {
    final status = _statusStyle(meeting.status);
    final cardColor = AppTheme.cardOf(context);
    final borderColor = AppTheme.borderOf(context);
    final textPrimary = AppTheme.textPrimaryOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);

    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
              decoration: BoxDecoration(
                color: cardColor,
                border: Border(
                  bottom: BorderSide(color: borderColor.withAlpha(120)),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: borderColor.withAlpha(40),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            LucideIcons.arrowLeft,
                            size: 18,
                            color: textSecondary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 20,
                                  backgroundColor: const Color(0xFF3B82F6),
                                  child: Text(
                                    _initials(meeting.cpName),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            meeting.cpName,
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w800,
                                              color: textPrimary,
                                            ),
                                          ),

                                          Text(
                                            '• ${meeting.meetingId}',
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                      Row(
                                        children: [
                                          const Icon(
                                            LucideIcons.phone,
                                            size: 12,
                                            color: Color(0xFF3B82F6),
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            meeting.mobile,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF2563EB),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                _contactIcon(
                                  icon: LucideIcons.phone,
                                  bg: const Color(0xFFEFF6FF),
                                  color: const Color(0xFF2563EB),
                                ),
                                const SizedBox(width: 6),
                                _contactIcon(
                                  icon: LucideIcons.mail,
                                  bg: const Color(0xFFECFDF5),
                                  color: const Color(0xFF059669),
                                ),
                                const SizedBox(width: 6),
                                _contactIcon(
                                  icon: LucideIcons.messageCircle,
                                  bg: const Color(0xFFF3E8FF),
                                  color: const Color(0xFF9333EA),
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: status.bg,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    status.label,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: status.text,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: borderColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Icon(
                              LucideIcons.calendar,
                              size: 14,
                              color: Color(0xFF3B82F6),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              meeting.date,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: textSecondary,
                              ),
                            ),
                            const SizedBox(width: 14),
                            const Icon(
                              LucideIcons.clock3,
                              size: 14,
                              color: Color(0xFF94A3B8),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              meeting.time,
                              style: TextStyle(
                                fontSize: 12,
                                color: textSecondary,
                              ),
                            ),
                            const SizedBox(width: 14),
                            const Icon(
                              LucideIcons.timer,
                              size: 14,
                              color: Color(0xFF10B981),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              meeting.duration,
                              style: TextStyle(
                                fontSize: 12,
                                color: textSecondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(
                              LucideIcons.mapPin,
                              size: 14,
                              color: Color(0xFFEF4444),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                meeting.fullAddress,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _topAction(
                          label: 'Reschedule',
                          icon: LucideIcons.refreshCw,
                          bg: borderColor,
                          color: const Color(0xFF334155),
                          onTap: () => RescheduleMeetingDialog.show(
                            context,
                            meeting: _meetingMap(),
                            onReschedule: (_) {},
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _topAction(
                          label: 'Cancel',
                          icon: LucideIcons.xCircle,
                          bg: const Color(0xFFFEF2F2),
                          color: const Color(0xFFDC2626),
                          onTap: () => CancelMeetingDialog.show(
                            context,
                            meeting: _meetingMap(),
                            onCancel: (_) {},
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _topAction(
                          label: 'Complete',
                          icon: LucideIcons.checkCircle,
                          bg: const Color(0xFF10B981),
                          color: Colors.white,
                          onTap: () => CompleteMeetingDialog.show(
                            context,
                            meeting: _meetingMap(),
                            onComplete: (_) {},
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 14),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24, right: 8, left: 8),
                child: Column(
                  children: [
                    _detailCard(
                      context,
                      title: 'Meeting Purpose',
                      titleColor: const Color(0xFF059669),
                      icon: LucideIcons.target,
                      borderColor: const Color(0xFFBBF7D0),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: meeting.reasons
                            .map(
                              (r) => Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFECFDF5),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: const Color(0xFFA7F3D0),
                                  ),
                                ),
                                child: Text(
                                  r,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF047857),
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _detailCard(
                      context,
                      title: 'Meeting Location',
                      titleColor: const Color(0xFF059669),
                      icon: LucideIcons.mapPin,
                      borderColor: const Color(0xFF86EFAC),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _kv(
                            context,
                            'Location Name',
                            meeting.location,
                            icon: LucideIcons.building2,
                            iconColor: AppTheme.blue600,
                            labelColor: AppTheme.blue600,
                          ),
                          const SizedBox(height: 10),
                          Divider(height: 1, color: AppTheme.borderOf(context)),
                          const SizedBox(height: 10),
                          _kv(
                            context,
                            'Full Address',
                            meeting.fullAddress,
                            icon: LucideIcons.mapPin,
                            fontWeight: FontWeight.w500,
                            iconColor: AppTheme.partnerTypeAssociates,
                            labelColor: AppTheme.partnerTypeAssociates,
                          ),
                          const SizedBox(height: 10),
                          Divider(height: 1, color: AppTheme.borderOf(context)),
                          const SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              // color: const Color(0xFFFFFAE9),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: _kv(
                              context,
                              'Pin Code',
                              meeting.pinCode,
                              highlight: true,
                              icon: LucideIcons.target,
                              iconColor: AppTheme.orange500,
                              labelColor: AppTheme.orange600,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            decoration: BoxDecoration(
                              color: AppTheme.cardOf(context),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: AppTheme.borderOfBorder(
                                  context,
                                ).withAlpha(80),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(11),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 144,
                                    child: Stack(
                                      children: [
                                        // Gradient Background & Custom Painted Map Paths
                                        Positioned.fill(
                                          child: Container(
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                                colors: [
                                                  const Color(
                                                    0xFF10B981,
                                                  ).withOpacity(
                                                    0.05,
                                                  ), // emerald-50
                                                  const Color(
                                                    0xFF3B82F6,
                                                  ).withOpacity(
                                                    0.05,
                                                  ), // blue-50
                                                  const Color(
                                                    0xFF6366F1,
                                                  ).withOpacity(
                                                    0.05,
                                                  ), // indigo-50
                                                ],
                                              ),
                                            ),
                                            child: CustomPaint(
                                              painter: _MapBackgroundPainter(),
                                            ),
                                          ),
                                        ),
                                        // Map Pin in Center
                                        Align(
                                          alignment: Alignment.center,
                                          child: FractionalTranslation(
                                            translation: const Offset(
                                              0.0,
                                              -0.5,
                                            ),
                                            child: SizedBox(
                                              width: 40,
                                              height: 44,
                                              child: Stack(
                                                clipBehavior: Clip.none,
                                                children: [
                                                  // Pin Tail (triangle shape at bottom)
                                                  Positioned(
                                                    bottom: 0,
                                                    left: 14,
                                                    child: Transform.rotate(
                                                      angle: 45 * 3.14159 / 180,
                                                      child: Container(
                                                        width: 12,
                                                        height: 12,
                                                        color: const Color(
                                                          0xFFEF4444,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  // Pin Main Circle
                                                  Container(
                                                    width: 40,
                                                    height: 40,
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                        0xFFEF4444,
                                                      ),
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                        color: Colors.white,
                                                        width: 4,
                                                      ),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.black
                                                              .withOpacity(0.2),
                                                          blurRadius: 6,
                                                          offset: const Offset(
                                                            0,
                                                            3,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    child: const Center(
                                                      child: Icon(
                                                        LucideIcons.mapPin,
                                                        size: 16,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        // Coordinates Badge
                                        Positioned(
                                          top: 8,
                                          left: 8,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.white.withOpacity(
                                                0.9,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withOpacity(0.05),
                                                  blurRadius: 2,
                                                ),
                                              ],
                                            ),
                                            child: const Text(
                                              "19°05'22.2\"N 72°53'08.2\"E",
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontFamily: 'monospace',
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xFF334155),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {},
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 12,
                                      ),
                                      decoration: const BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0xFF3B82F6),
                                            Color(0xFF2563EB),
                                          ],
                                        ),
                                      ),
                                      child: const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            LucideIcons.navigation,
                                            size: 14,
                                            color: Colors.white,
                                          ),
                                          SizedBox(width: 8),
                                          Text(
                                            'Get Directions',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    _detailCard(
                      context,
                      title: 'Meeting Details',
                      titleColor: const Color(0xFFEF4444),
                      icon: LucideIcons.building2,
                      borderColor: const Color(0xFFFECACA),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _label(
                            context,
                            'Reason For Meeting',
                            icon: LucideIcons.target,
                            textColor: AppTheme.emerald500,
                            iconColor: AppTheme.emerald500,
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: meeting.reasons
                                .map(
                                  (r) => Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF10B981),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      r,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 10),
                          Divider(height: 1, color: AppTheme.borderOf(context)),
                          const SizedBox(height: 10),
                          _label(
                            context,
                            'Description',
                            icon: LucideIcons.fileText,
                            textColor: AppTheme.blue400,
                            iconColor: AppTheme.blue400,
                          ),
                          Row(
                            children: [
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  meeting.description,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppTheme.textSecondaryOf(context),
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Divider(height: 1, color: AppTheme.borderOf(context)),
                          const SizedBox(height: 10),
                          _label(
                            context,
                            'Meeting Notes',
                            icon: LucideIcons.stickyNote,
                            textColor: AppTheme.orange400,
                            iconColor: AppTheme.orange400,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const SizedBox(width: 10),
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFFAE9),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    meeting.notes,
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: AppTheme.textSecondaryOf(context),
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ),
                              ),
                            ],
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
      ),
    );
  }

  Widget _contactIcon({
    required IconData icon,
    required Color bg,
    required Color color,
  }) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: Icon(icon, size: 14, color: color),
    );
  }

  Widget _topAction({
    required String label,
    required IconData icon,
    required Color bg,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailCard(
    BuildContext context, {
    required String title,
    required Color titleColor,
    required IconData icon,
    required Color borderColor,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor.withAlpha(140)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.textPrimaryOf(context).withAlpha(10),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 4, color: titleColor),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(icon, size: 15, color: titleColor),
                          const SizedBox(width: 6),
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: titleColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      child,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _kv(
    BuildContext context,
    String label,
    String value, {
    bool highlight = false,
    IconData? icon,
    double? fontSize,
    FontWeight? fontWeight,
    double? iconSize,
    double? labelFontSize,
    FontWeight? labelFontWeight,
    Color? iconColor,
    Color? labelColor,
  }) {
    final textSecondary = AppTheme.textSecondaryOf(context);
    final textPrimary = AppTheme.textPrimaryOf(context);
    final isPin = label.toLowerCase().contains('pin');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: iconSize ?? 12,
                color: iconColor ?? textSecondary,
              ),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: labelFontSize ?? 10,
                color: labelColor ?? textSecondary,
                fontWeight: labelFontWeight ?? FontWeight.bold,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
        const SizedBox(height: 3),
        Row(
          children: [
            SizedBox(width: iconSize ?? 12),
            Text(
              value,
              style: TextStyle(
                fontSize: fontSize ?? (highlight ? 18 : 13),
                fontWeight:
                    fontWeight ??
                    (highlight ? FontWeight.w800 : FontWeight.w600),
                color: textPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _label(
    BuildContext context,
    String text, {
    IconData? icon,
    Color? textColor,
    Color? iconColor,
  }) {
    final textSecondary = AppTheme.textSecondaryOf(context);
    return Row(
      children: [
        if (icon != null) ...[
          Icon(icon, size: 12, color: iconColor ?? textSecondary),
          const SizedBox(width: 4),
        ],
        Text(
          text,
          style: TextStyle(
            fontSize: 10,
            color: textColor ?? textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  String _initials(String name) {
    final parts = name.split(' ').where((e) => e.trim().isNotEmpty).toList();
    if (parts.isEmpty) return 'CP';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
  }

  Map<String, dynamic> _meetingMap() {
    return {
      'id': meeting.id,
      'meetingId': meeting.meetingId,
      'cpName': meeting.cpName,
      'date': meeting.date,
      'time': meeting.time,
      'status': _statusStyle(meeting.status).label.toLowerCase(),
      'location': meeting.location,
      'fullAddress': meeting.fullAddress,
      'mobile': meeting.mobile,
      'email': meeting.email,
      'duration': meeting.duration,
      'description': meeting.description,
      'notes': meeting.notes,
      'reasons': meeting.reasons,
    };
  }

  _StatusStyle _statusStyle(MeetingStatus status) {
    switch (status) {
      case MeetingStatus.completed:
        return const _StatusStyle(
          label: 'Completed',
          bg: Color(0xFF10B981),
          text: Colors.white,
        );
      case MeetingStatus.scheduled:
        return const _StatusStyle(
          label: 'Scheduled',
          bg: Color(0xFF3B82F6),
          text: Colors.white,
        );
      case MeetingStatus.inProgress:
        return const _StatusStyle(
          label: 'In-progress',
          bg: Color(0xFFF59E0B),
          text: Colors.white,
        );
      case MeetingStatus.cancelled:
        return const _StatusStyle(
          label: 'Cancelled',
          bg: Color(0xFFEF4444),
          text: Colors.white,
        );
    }
  }
}

class _StatusStyle {
  final String label;
  final Color bg;
  final Color text;

  const _StatusStyle({
    required this.label,
    required this.bg,
    required this.text,
  });
}

class _MapBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // 1. Draw Grid Lines
    final paintGrid = Paint()
      ..color = const Color(0xFF3B82F6).withOpacity(0.08)
      ..strokeWidth = 1.0;

    const double step = 24.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paintGrid);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paintGrid);
    }

    // 2. Draw Radial Gradients
    final center1 = Offset(size.width * 0.20, size.height * 0.30);
    final radius1 = size.width * 0.40;
    final paintRadial1 = Paint()
      ..shader = RadialGradient(
        colors: [const Color(0xFF10B981).withOpacity(0.18), Colors.transparent],
      ).createShader(Rect.fromCircle(center: center1, radius: radius1));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paintRadial1);

    final center2 = Offset(size.width * 0.75, size.height * 0.70);
    final radius2 = size.width * 0.45;
    final paintRadial2 = Paint()
      ..shader = RadialGradient(
        colors: [const Color(0xFF6366F1).withOpacity(0.15), Colors.transparent],
      ).createShader(Rect.fromCircle(center: center2, radius: radius2));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paintRadial2);

    // 3. Draw Styled Map Paths (Scaled from 300x144 viewBox)
    final scaleX = size.width / 300.0;
    final scaleY = size.height / 144.0;

    Path scalePath(Path path) {
      return path.transform(
        (Matrix4.identity()..scale(scaleX, scaleY)).storage,
      );
    }

    // Path 1 (M 0 100 Q 80 80 150 90 T 300 60)
    final path1 = Path()
      ..moveTo(0, 100)
      ..quadraticBezierTo(80, 80, 150, 90)
      ..quadraticBezierTo(220, 100, 300, 60);

    final pathScaled1 = scalePath(path1);

    // Draw main grey path (cbd5e1)
    canvas.drawPath(
      pathScaled1,
      Paint()
        ..color = const Color(0xFFCBD5E1)
        ..strokeWidth = 6.0
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Draw overlay white dashed path
    try {
      final metrics = pathScaled1.computeMetrics();
      for (final metric in metrics) {
        double distance = 0.0;
        const double dashLength = 6.0;
        const double spaceLength = 6.0;
        final paintDash = Paint()
          ..color = Colors.white
          ..strokeWidth = 2.0
          ..style = PaintingStyle.stroke;
        while (distance < metric.length) {
          final pathSegment = metric.extractPath(
            distance,
            distance + dashLength,
          );
          canvas.drawPath(pathSegment, paintDash);
          distance += dashLength + spaceLength;
        }
      }
    } catch (_) {}

    // Path 2 (M 200 0 Q 180 60 220 100 T 260 144)
    final path2 = Path()
      ..moveTo(200, 0)
      ..quadraticBezierTo(180, 60, 220, 100)
      ..quadraticBezierTo(260, 140, 260, 144);

    canvas.drawPath(
      scalePath(path2),
      Paint()
        ..color = const Color(0xFFE2E8F0)
        ..strokeWidth = 4.0
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Path 3 (M 60 144 L 80 80 L 140 60)
    final path3 = Path()
      ..moveTo(60, 144)
      ..lineTo(80, 80)
      ..lineTo(140, 60);

    canvas.drawPath(
      scalePath(path3),
      Paint()
        ..color = const Color(0xFFE2E8F0)
        ..strokeWidth = 3.0
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
