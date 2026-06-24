import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../models/sourcing/sourcing_entities.dart';
import '../../../services/sourcing_action_service.dart';
import '../../../theme/app_theme.dart';

class PartnerListCard extends StatelessWidget {
  final ChannelPartnerModel partner;
  final bool isExpanded;
  final VoidCallback onToggleExpand;
  final VoidCallback onOpenProfile;
  final bool isSelected;
  final bool isSelectionMode;
  final VoidCallback? onLongPress;
  final VoidCallback? onTap;

  const PartnerListCard({
    super.key,
    required this.partner,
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
    final statusColor = AppTheme.partnerStatusColor(partner.status);
    final statusLabel = AppTheme.partnerStatusLabel(partner.status);
    final statusBg = AppTheme.partnerStatusBackgroundColor(partner.status);
    final partnerTypeColor = AppTheme.partnerTypeColor(partner.partnerType);
    final partnerTypeBg = AppTheme.partnerTypeBackgroundColor(
      partner.partnerType,
    );
    final partnerTypeBorder = AppTheme.partnerTypeBorderColor(
      partner.partnerType,
    );
    final contactColor = partner.status == PartnerStatus.blocked
        ? AppTheme.partnerStatusBlocked
        : AppTheme.blue600;
    final textSecondary = AppTheme.textSecondaryOf(context);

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
                : AppTheme.borderOf(context).withAlpha(100),
            width: isSelected ? 2.0 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.textPrimaryOf(context).withAlpha(10),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Left Accent Border
                Container(width: 5, color: statusColor),
                Expanded(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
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
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                        ),
                                        alignment: Alignment.center,
                                        child: Icon(
                                          Icons.check,
                                          size: 11,
                                          color: AppTheme.textPrimaryOfReverse(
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
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    statusColor.withAlpha(200),
                                    statusColor,
                                  ],
                                ),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: statusColor.withAlpha(60),
                                    blurRadius: 2,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                _partnerInitials(partner.name),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                    onTap: onOpenProfile,
                                    child: Text(
                                      partner.name,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        color:
                                            partner.status ==
                                                PartnerStatus.blocked
                                            ? AppTheme.partnerStatusBlocked
                                            : AppTheme.blue600,
                                        decorationColor:
                                            partner.status ==
                                                PartnerStatus.blocked
                                            ? AppTheme.partnerStatusBlocked
                                            : AppTheme.blue600,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    // mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        partner.id,
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          color: AppTheme.textSecondaryOf(
                                            context,
                                          ).withAlpha(180),
                                          letterSpacing: 0.5,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: statusBg,
                                          borderRadius: BorderRadius.circular(
                                            999,
                                          ),
                                          border: Border.all(
                                            color: statusColor.withAlpha(60),
                                          ),
                                        ),
                                        child: Text(
                                          statusLabel,
                                          style: TextStyle(
                                            fontSize: 9,
                                            fontWeight: FontWeight.w700,
                                            color: statusColor,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),

                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: partnerTypeBg,
                                          borderRadius: BorderRadius.circular(
                                            999,
                                          ),
                                          border: Border.all(
                                            color: partnerTypeBorder,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              partner.partnerType
                                                          .toLowerCase() ==
                                                      'associates'
                                                  ? LucideIcons.building
                                                  : LucideIcons.user,
                                              size: 10,
                                              color: partnerTypeColor,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              partner.partnerType,
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w700,
                                                color: partnerTypeColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (partner.firm.isNotEmpty) ...[
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            "• ${partner.firm}",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: AppTheme.textSecondaryOf(
                                                context,
                                              ),
                                              fontWeight: FontWeight.w500,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                          ],
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
                        decoration: BoxDecoration(
                          color: AppTheme.borderOf(context).withAlpha(18),
                          border: Border(
                            top: BorderSide(
                              color: AppTheme.borderOf(context).withAlpha(80),
                            ),
                          ),
                        ),
                        child: Wrap(
                          spacing: 16,
                          runSpacing: 8,
                          children: [
                            _contactLink(
                              icon: LucideIcons.phone,
                              text: partner.phone,
                              color: contactColor,
                              onTap: () => SourcingActionService.makeCall(
                                context,
                                partner.phone,
                              ),
                            ),
                            _contactLink(
                              icon: LucideIcons.mail,
                              text: partner.email,
                              color: contactColor,
                              onTap: () => SourcingActionService.sendMail(
                                context,
                                email: partner.email,
                              ),
                            ),
                            /*  _contactLink(
                            icon: LucideIcons.mapPin,
                            text: partner.city,
                            color: contactColor,
                            onTap: () => SourcingActionService.openMap(
                              context,
                              query: '${partner.city}, ${partner.firm}',
                            ),
                          ), */
                          ],
                        ),
                      ),
                      if (isExpanded) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: AppTheme.borderOf(context).withAlpha(80),
                              ),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Projects',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.textSecondaryOf(
                                    context,
                                  ).withAlpha(180),
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  ...partner.projects
                                      .take(3)
                                      .map(
                                        (project) => Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 5,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppTheme.blue500.withAlpha(
                                              15,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              999,
                                            ),
                                            border: Border.all(
                                              color: AppTheme.blue500.withAlpha(
                                                40,
                                              ),
                                            ),
                                          ),
                                          child: Text(
                                            project,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w700,
                                              color: AppTheme.blue600,
                                            ),
                                          ),
                                        ),
                                      ),
                                  if (partner.projects.length > 3)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppTheme.borderOf(
                                          context,
                                        ).withAlpha(50),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        '+${partner.projects.length - 3} more',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          color: AppTheme.textSecondaryOf(
                                            context,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        IntrinsicHeight(
                          child: Row(
                            children: [
                              _metricTile(
                                context,
                                value: '${partner.siteVisits}',
                                label: 'Visits',
                                color: AppTheme.blue600,
                              ),
                              _metricTile(
                                context,
                                value: '${partner.bookings}',
                                label: 'Bookings',
                                color: AppTheme.green600,
                              ),
                              _metricTile(
                                context,
                                value:
                                    '${partner.visitRate.toStringAsFixed(1)}%',
                                label: 'Visit Rate',
                                color: AppTheme.purple600,
                              ),
                              _metricTile(
                                context,
                                value:
                                    '${partner.bookingRate.toStringAsFixed(1)}%',
                                label: 'Booking',
                                color: AppTheme.orange600,
                                hasRightDivider: false,
                              ),
                            ],
                          ),
                        ),
                        IntrinsicHeight(
                          child: Row(
                            children: [
                              _metricTile(
                                context,
                                value: partner.avgPeriod,
                                label: 'Avg Period',
                                color: AppTheme.textPrimaryOf(context),
                              ),
                              _metricTile(
                                context,
                                value: partner.revenue,
                                label: 'Brokerage',
                                color: AppTheme.teal600,
                                hasRightDivider: false,
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                          decoration: BoxDecoration(
                            color: AppTheme.borderOf(context).withAlpha(18),
                            border: Border(
                              top: BorderSide(
                                color: AppTheme.borderOf(context).withAlpha(80),
                              ),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                LucideIcons.info,
                                size: 11,
                                color: AppTheme.textSecondaryOf(context),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Created by ${partner.createdBy} • ${partner.createdDate}',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: AppTheme.textSecondaryOf(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      Material(
                        color: AppTheme.bgOfExpandOf(context),
                        child: InkWell(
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
                                  isExpanded ? 'Less Details' : 'More Details',
                                  style: const TextStyle(
                                    fontSize: 10,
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
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _metricTile(
    BuildContext context, {
    required String value,
    required String label,
    required Color color,
    bool hasRightDivider = true,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          border: hasRightDivider
              ? Border(
                  right: BorderSide(
                    color: AppTheme.borderOf(context).withAlpha(100),
                  ),
                )
              : null,
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: AppTheme.textSecondaryOf(context),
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
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  String _partnerInitials(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();

    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();

    final first = parts.first.characters.first.toUpperCase();
    final last = parts.last.characters.first.toUpperCase();
    return '$first$last';
  }
}
