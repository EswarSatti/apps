import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../models/sourcing/sourcing_entities.dart';
import '../../../services/sourcing_action_service.dart';
import '../../../theme/app_theme.dart';

class OnboardingListCard extends StatelessWidget {
  final OnboardingRequestModel request;
  final bool isExpanded;
  final VoidCallback onToggleExpand;
  final VoidCallback onOpenProfile;
  final bool isSelected;
  final bool isSelectionMode;
  final VoidCallback? onLongPress;
  final VoidCallback? onTap;

  const OnboardingListCard({
    super.key,
    required this.request,
    required this.isExpanded,
    required this.onToggleExpand,
    required this.onOpenProfile,
    this.isSelected = false,
    this.isSelectionMode = false,
    this.onLongPress,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final statusStyle = _statusStyle(request.status);
    final cardBorderColor = statusStyle.accent.withAlpha(80);
    final textSecondary = AppTheme.textSecondaryOf(context);

    return GestureDetector(
      onLongPress: onLongPress,
      onTap: isSelectionMode ? onTap : null,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppTheme.cardOf(context),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppTheme.emerald500 : cardBorderColor,
            width: isSelected ? 2.0 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.textPrimaryOf(context).withAlpha(10),
              blurRadius: 14,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Column(
            children: [
              Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    child: Container(width: 4, color: statusStyle.accent),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 12, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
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
                                    request.id,
                                    style: TextStyle(
                                      color: textSecondary,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.4,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  _pill(
                                    icon: statusStyle.icon,
                                    label: statusStyle.label,
                                    textColor: statusStyle.text,
                                    bgColor: statusStyle.background,
                                    borderColor: statusStyle.border,
                                  ),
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
                              onTap: onOpenProfile,
                              child: Text(
                                request.firmName,
                                style: TextStyle(
                                  color: AppTheme.blue600,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  decorationColor: AppTheme.blue600,
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              request.rera,
                              style: TextStyle(
                                color: textSecondary,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _pill(
                              icon: request.type == 'CP Firm'
                                  ? LucideIcons.building2
                                  : LucideIcons.users,
                              label: request.type,
                              textColor: request.type == 'CP Firm'
                                  ? const Color(0xFF1D4ED8)
                                  : AppTheme.partnerTypeAssociates,
                              bgColor: request.type == 'CP Firm'
                                  ? const Color(0xFFEFF6FF)
                                  : AppTheme.partnerTypeAssociatesBg,
                              borderColor: request.type == 'CP Firm'
                                  ? const Color(0xFFBFDBFE)
                                  : AppTheme.partnerTypeAssociatesBorder,
                            ),
                            if (request.isFreelancer)
                              _pill(
                                icon: LucideIcons.user,
                                label: 'Freelancer',
                                textColor: const Color(0xFFB45309),
                                bgColor: const Color(0xFFFFFBEB),
                                borderColor: const Color(0xFFFDE68A),
                              ),
                          ],
                        ),
                        AnimatedCrossFade(
                          duration: const Duration(milliseconds: 250),
                          crossFadeState: isExpanded
                              ? CrossFadeState.showSecond
                              : CrossFadeState.showFirst,
                          firstChild: const SizedBox.shrink(),
                          secondChild: Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Divider(
                                  color: AppTheme.borderOf(
                                    context,
                                  ).withAlpha(120),
                                  height: 1,
                                ),
                                const SizedBox(height: 12),
                                Wrap(
                                  spacing: 14,
                                  runSpacing: 8,
                                  children: [
                                    _contactLink(
                                      icon: LucideIcons.phone,
                                      text: request.contactPhone,
                                      textColor: AppTheme.emerald500,
                                      onTap: () =>
                                          SourcingActionService.makeCall(
                                            context,
                                            request.contactPhone,
                                          ),
                                    ),
                                    _contactLink(
                                      icon: LucideIcons.mail,
                                      text: request.contactEmail,
                                      textColor: AppTheme.blue600,
                                      onTap: () =>
                                          SourcingActionService.sendMail(
                                            context,
                                            email: request.contactEmail,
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
                                        '${request.city},${request.state}',
                                        style: TextStyle(
                                          color: textSecondary,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  padding: const EdgeInsets.only(top: 10),
                                  decoration: BoxDecoration(
                                    border: Border(
                                      top: BorderSide(
                                        color: AppTheme.borderOf(
                                          context,
                                        ).withAlpha(90),
                                      ),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: _metaTile(
                                          icon: LucideIcons.user,
                                          label: 'Created By',
                                          value: request.createdBy.isEmpty
                                              ? request.owner
                                              : request.createdBy,
                                          textAlign: TextAlign.left,
                                          valueWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Expanded(
                                        child: _metaTile(
                                          icon: LucideIcons.calendar,
                                          label: 'Created On',
                                          value: request.createdOn.isEmpty
                                              ? request.requestedOn
                                              : request.createdOn,
                                          textAlign: TextAlign.right,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10),
                                if (statusStyle.isPending)
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _actionButton(
                                          icon: LucideIcons.checkCircle,
                                          label: 'Approve',
                                          textColor: const Color(0xFF047857),
                                          bgColor: const Color(0xFFD1FAE5),
                                          onTap: () {},
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: _actionButton(
                                          icon: LucideIcons.xCircle,
                                          label: 'Reject',
                                          textColor: const Color(0xFFB91C1C),
                                          bgColor: const Color(0xFFFEE2E2),
                                          onTap: () {},
                                        ),
                                      ),
                                    ],
                                  )
                                else
                                  _actionButton(
                                    icon: LucideIcons.eye,
                                    label: 'View Details',
                                    textColor: const Color(0xFF1D4ED8),
                                    bgColor: const Color(0xFFDBEAFE),
                                    onTap: onOpenProfile,
                                    fullWidth: true,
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
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                child: Material(
                  color: AppTheme.bgOfExpandOf(context),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Positioned(
                            left: 0,
                            top: 0,
                            bottom: 0,
                            child: Container(
                              width: 4,
                              color: statusStyle.accent,
                            ),
                          ),
                          InkWell(
                            onTap: onToggleExpand,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                border: Border(
                                  top: BorderSide(
                                    color: AppTheme.borderOf(
                                      context,
                                    ).withAlpha(90),
                                  ),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    isExpanded
                                        ? 'Less Details'
                                        : 'More Details',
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
                        ],
                      ),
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

  _OnboardingStatusStyle _statusStyle(String status) {
    switch (status) {
      case 'Pending Review':
      case 'Pending KYC':
        return const _OnboardingStatusStyle(
          label: 'Pending Review',
          icon: LucideIcons.clock3,
          text: Color(0xFFB45309),
          background: Color(0xFFFFFBEB),
          border: Color(0xFFFDE68A),
          accent: Color(0xFFF59E0B),
          isPending: true,
        );
      case 'Approved':
      case 'Active':
        return const _OnboardingStatusStyle(
          label: 'Approved',
          icon: LucideIcons.checkCircle,
          text: Color(0xFF047857),
          background: Color(0xFFECFDF5),
          border: Color(0xFFA7F3D0),
          accent: Color(0xFF10B981),
        );
      case 'Rejected':
      case 'Blocked':
        return const _OnboardingStatusStyle(
          label: 'Rejected',
          icon: LucideIcons.xCircle,
          text: Color(0xFFB91C1C),
          background: Color(0xFFFEF2F2),
          border: Color(0xFFFECACA),
          accent: Color(0xFFEF4444),
        );
      case 'Inactive':
      case 'Agreement Review':
      default:
        return const _OnboardingStatusStyle(
          label: 'Agreement Review',
          icon: LucideIcons.clock3,
          text: Color(0xFF475569),
          background: Color(0xFFF1F5F9),
          border: Color(0xFFCBD5E1),
          accent: Color(0xFF94A3B8),
        );
    }
  }

  Widget _pill({
    required IconData icon,
    required String label,
    required Color textColor,
    required Color bgColor,
    required Color borderColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: textColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  // ignore: unused_element
  Widget _roundActionIcon({
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: 17, color: iconColor),
      ),
    );
  }

  Widget _metaTile({
    required IconData icon,
    required String label,
    required String value,
    required TextAlign textAlign,
    FontWeight valueWeight = FontWeight.w600,
  }) {
    return Row(
      mainAxisAlignment: textAlign == TextAlign.right
          ? MainAxisAlignment.end
          : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 13, color: const Color(0xFF94A3B8)),
        const SizedBox(width: 6),
        Flexible(
          child: Column(
            crossAxisAlignment: textAlign == TextAlign.right
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            children: [
              Text(
                label,
                textAlign: textAlign,
                style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFF94A3B8),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                value,
                textAlign: textAlign,
                style: TextStyle(
                  fontSize: 12,
                  color: const Color(0xFF334155),
                  fontWeight: valueWeight,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required Color textColor,
    required Color bgColor,
    required VoidCallback onTap,
    bool fullWidth = false,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        width: fullWidth ? double.infinity : null,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: textColor),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: textColor,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contactLink({
    required IconData icon,
    required String text,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: textColor),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingStatusStyle {
  final String label;
  final IconData icon;
  final Color text;
  final Color background;
  final Color border;
  final Color accent;
  final bool isPending;

  const _OnboardingStatusStyle({
    required this.label,
    required this.icon,
    required this.text,
    required this.background,
    required this.border,
    required this.accent,
    this.isPending = false,
  });
}
