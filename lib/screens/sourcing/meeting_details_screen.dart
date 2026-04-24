import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../models/sourcing/sourcing_entities.dart';
import '../../theme/app_theme.dart';
import '../../widgets/sourcing/cancel_meeting_dialog.dart';
import '../../widgets/sourcing/complete_meeting_dialog.dart';
import '../../widgets/sourcing/reschedule_meeting_dialog.dart';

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
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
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
                                            Expanded(
                                              child: Text(
                                                meeting.cpName,
                                                style: TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w800,
                                                  color: textPrimary,
                                                ),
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
                        color: borderColor.withAlpha(40),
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
                            bg: AppTheme.borderOf(context).withAlpha(40),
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
              Padding(
                padding: const EdgeInsets.all(16),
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
                          _kv(context, 'Location Name', meeting.location),
                          const SizedBox(height: 10),
                          _kv(context, 'Full Address', meeting.fullAddress),
                          const SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFFBEB),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: _kv(
                              context,
                              'Pin Code',
                              meeting.pinCode,
                              highlight: true,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 24),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: AppTheme.borderOf(context),
                                style: BorderStyle.solid,
                              ),
                            ),
                            child: const Column(
                              children: [
                                Icon(
                                  LucideIcons.navigation,
                                  size: 22,
                                  color: Color(0xFF10B981),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  'Get Directions',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF2563EB),
                                  ),
                                ),
                              ],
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
                          _label(context, 'Reason For Meeting'),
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
                          const SizedBox(height: 12),
                          _label(context, 'Description'),
                          const SizedBox(height: 4),
                          Text(
                            meeting.description,
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.textSecondaryOf(context),
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _label(context, 'Meeting Notes'),
                          const SizedBox(height: 4),
                          Text(
                            meeting.notes,
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.textSecondaryOf(context),
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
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
      padding: const EdgeInsets.all(14),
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
    );
  }

  Widget _kv(
    BuildContext context,
    String label,
    String value, {
    bool highlight = false,
  }) {
    final textSecondary = AppTheme.textSecondaryOf(context);
    final textPrimary = AppTheme.textPrimaryOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 10,
            color: textSecondary,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: TextStyle(
            fontSize: highlight ? 18 : 13,
            fontWeight: highlight ? FontWeight.w800 : FontWeight.w600,
            color: highlight ? const Color(0xFF059669) : textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _label(BuildContext context, String text) {
    final textSecondary = AppTheme.textSecondaryOf(context);
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 10,
        color: textSecondary,
        fontWeight: FontWeight.w600,
      ),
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
