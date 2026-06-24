import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../models/sourcing/sourcing_entities.dart';
import '../../../theme/app_theme.dart';

class MeetingListCard extends StatelessWidget {
  final SourcingMeetingModel meeting;
  final bool isExpanded;
  final VoidCallback onToggleExpand;
  final VoidCallback onOpenDetails;
  final VoidCallback onReschedule;
  final VoidCallback onComplete;
  final VoidCallback onCancel;
  final bool isSelected;
  final bool isSelectionMode;
  final VoidCallback? onLongPress;
  final VoidCallback? onTap;

  const MeetingListCard({
    super.key,
    required this.meeting,
    required this.isExpanded,
    required this.onToggleExpand,
    required this.onOpenDetails,
    required this.onReschedule,
    required this.onComplete,
    required this.onCancel,
    this.isSelected = false,
    this.isSelectionMode = false,
    this.onLongPress,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final style = _statusStyle(meeting.status);
    final textPrimary = AppTheme.textPrimaryOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);
    final border = AppTheme.borderOf(context);

    return GestureDetector(
      onLongPress: onLongPress,
      onTap: isSelectionMode ? onTap : null,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppTheme.cardOf(context),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? AppTheme.emerald500
                : style.borderColor.withAlpha(120),
            width: isSelected ? 2.0 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: textPrimary.withAlpha(16),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Column(
            children: [
              Stack(
                children: [
                  /* Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    child: Container(width: 4, color: style.accentColor),
                  ), */
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 12, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  if (isSelectionMode) ...[
                                    Padding(
                                      padding: const EdgeInsets.only(top: 12),
                                      child: isSelected
                                          ? Container(
                                              width: 16,
                                              height: 16,
                                              decoration: BoxDecoration(
                                                color: AppTheme.textPrimaryOf(
                                                  context,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                              alignment: Alignment.center,
                                              child: Icon(
                                                Icons.check,
                                                size: 11,
                                                color:
                                                    AppTheme.textPrimaryOfReverse(
                                                      context,
                                                    ),
                                              ),
                                            )
                                          : Icon(
                                              LucideIcons.square,
                                              size: 16,
                                              color: AppTheme.textSecondaryOf(
                                                context,
                                              ),
                                            ),
                                    ),
                                    const SizedBox(width: 8),
                                  ],
                                  Text(
                                    meeting.meetingId,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                      color: textSecondary,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  _statusBadge(style),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: onOpenDetails,
                              child: Text(
                                meeting.cpName,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.blue600,
                                  decorationColor: AppTheme.blue600,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(
                                  LucideIcons.phone,
                                  size: 10,
                                  color: Color(0xFF10B981),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  meeting.mobile,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    letterSpacing: 0.5,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF059669),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        AnimatedCrossFade(
                          duration: const Duration(milliseconds: 220),
                          crossFadeState: isExpanded
                              ? CrossFadeState.showSecond
                              : CrossFadeState.showFirst,
                          firstChild: const SizedBox.shrink(),
                          secondChild: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 12),
                              Divider(height: 1, color: border),
                              const SizedBox(height: 12),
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
                                      color: textSecondary,
                                      fontWeight: FontWeight.w600,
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
                                ],
                              ),
                              const SizedBox(height: 10),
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
                                      meeting.location,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: textSecondary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Wrap(
                                    spacing: 6,
                                    runSpacing: 6,
                                    children: meeting.reasons
                                        .map((r) => _reasonChip(r))
                                        .toList(),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.only(top: 10),
                                decoration: BoxDecoration(
                                  border: Border(
                                    top: BorderSide(color: border),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Row(
                                        children: [
                                          const Icon(
                                            LucideIcons.user,
                                            size: 14,
                                            color: Color(0xFF94A3B8),
                                          ),
                                          const SizedBox(width: 6),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                'Scheduled By',
                                                style: TextStyle(
                                                  fontSize: 10,
                                                  color: Color(0xFF94A3B8),
                                                ),
                                              ),
                                              Text(
                                                meeting.scheduledBy,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: textPrimary,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    _actionIcon(
                                      icon: LucideIcons.refreshCw,
                                      bg: const Color(0xFFDBEAFE),
                                      color: const Color(0xFF2563EB),
                                      onTap: onReschedule,
                                    ),
                                    const SizedBox(width: 6),
                                    _actionIcon(
                                      icon: LucideIcons.checkCircle,
                                      bg: const Color(0xFFD1FAE5),
                                      color: const Color(0xFF059669),
                                      onTap: onComplete,
                                    ),
                                    const SizedBox(width: 6),
                                    _actionIcon(
                                      icon: LucideIcons.xCircle,
                                      bg: const Color(0xFFFEE2E2),
                                      color: const Color(0xFFEF4444),
                                      onTap: onCancel,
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
                ],
              ),
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(18),
                  bottomRight: Radius.circular(18),
                ),
                child: Material(
                  color: AppTheme.bgOfExpandOf(context),
                  child: InkWell(
                    onTap: onToggleExpand,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                            color: AppTheme.borderOf(context).withAlpha(90),
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            isExpanded ? 'Less Details' : 'More Details',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.blue600,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            isExpanded
                                ? LucideIcons.chevronUp
                                : LucideIcons.chevronDown,
                            size: 16,
                            color: AppTheme.blue600,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statusBadge(_MeetingStatusStyle style) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2.5),
      decoration: BoxDecoration(
        color: style.badgeBg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: style.badgeBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(style.icon, size: 10, color: style.badgeText),
          const SizedBox(width: 4),
          Text(
            style.label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: style.badgeText,
            ),
          ),
        ],
      ),
    );
  }

  // ignore: unused_element
  Widget _roundIconButton({
    required IconData icon,
    required VoidCallback onTap,
    required BuildContext context,
    bool highlighted = false,
  }) {
    final border = AppTheme.borderOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: border.withAlpha(40),
          shape: BoxShape.circle,
          border: Border.all(
            color: highlighted ? const Color(0xFF2563EB) : border,
            width: highlighted ? 1.6 : 1,
          ),
        ),
        child: Icon(
          icon,
          size: 16,
          color: highlighted ? const Color(0xFF2563EB) : textSecondary,
        ),
      ),
    );
  }

  Widget _reasonChip(String reason) {
    final style = _reasonStyle(reason);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: style.$1,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: style.$2),
      ),
      child: Text(
        reason,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: style.$3,
        ),
      ),
    );
  }

  Widget _actionIcon({
    required IconData icon,
    required Color bg,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: bg,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 15, color: color),
      ),
    );
  }

  _MeetingStatusStyle _statusStyle(MeetingStatus status) {
    switch (status) {
      case MeetingStatus.completed:
        return const _MeetingStatusStyle(
          label: 'Completed',
          icon: LucideIcons.checkCircle,
          accentColor: Color(0xFF10B981),
          borderColor: Color(0xFFA7F3D0),
          badgeBg: Color(0xFFECFDF5),
          badgeBorder: Color(0xFFA7F3D0),
          badgeText: Color(0xFF059669),
        );
      case MeetingStatus.scheduled:
        return const _MeetingStatusStyle(
          label: 'Scheduled',
          icon: LucideIcons.clock3,
          accentColor: Color(0xFF3B82F6),
          borderColor: Color(0xFFBFDBFE),
          badgeBg: Color(0xFFEFF6FF),
          badgeBorder: Color(0xFFBFDBFE),
          badgeText: Color(0xFF2563EB),
        );
      case MeetingStatus.inProgress:
        return const _MeetingStatusStyle(
          label: 'In-progress',
          icon: LucideIcons.clock3,
          accentColor: Color(0xFFF59E0B),
          borderColor: Color(0xFFFDE68A),
          badgeBg: Color(0xFFFEF3C7),
          badgeBorder: Color(0xFFFDE68A),
          badgeText: Color(0xFFD97706),
        );
      case MeetingStatus.cancelled:
        return const _MeetingStatusStyle(
          label: 'Cancelled',
          icon: LucideIcons.xCircle,
          accentColor: Color(0xFFEF4444),
          borderColor: Color(0xFFFECACA),
          badgeBg: Color(0xFFFEF2F2),
          badgeBorder: Color(0xFFFECACA),
          badgeText: Color(0xFFDC2626),
        );
    }
  }

  (Color, Color, Color) _reasonStyle(String reason) {
    if (reason.contains('Performance')) {
      return (
        const Color(0xFFFFF7ED),
        const Color(0xFFFED7AA),
        const Color(0xFFEA580C),
      );
    }
    if (reason.contains('Property')) {
      return (
        const Color(0xFFEFF6FF),
        const Color(0xFFBFDBFE),
        const Color(0xFF2563EB),
      );
    }
    if (reason.contains('Training') || reason.contains('Territory')) {
      return (
        const Color(0xFFFFF1F2),
        const Color(0xFFFDA4AF),
        const Color(0xFFE11D48),
      );
    }
    if (reason.contains('Commission') || reason.contains('Issue')) {
      return (
        const Color(0xFFFEF2F2),
        const Color(0xFFFECACA),
        const Color(0xFFDC2626),
      );
    }
    return (
      const Color(0xFFF8FAFC),
      const Color(0xFFE2E8F0),
      const Color(0xFF64748B),
    );
  }
}

class _MeetingStatusStyle {
  final String label;
  final IconData icon;
  final Color accentColor;
  final Color borderColor;
  final Color badgeBg;
  final Color badgeBorder;
  final Color badgeText;

  const _MeetingStatusStyle({
    required this.label,
    required this.icon,
    required this.accentColor,
    required this.borderColor,
    required this.badgeBg,
    required this.badgeBorder,
    required this.badgeText,
  });
}
