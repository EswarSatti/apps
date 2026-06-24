import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../models/sourcing/sourcing_entities.dart';
import '../../../theme/app_theme.dart';
import '../../../utils/common_ui.dart';
import '../sourcing_widgets.dart';

class CpFirmListCard extends StatelessWidget {
  final CPFirmModel firm;
  final bool isExpanded;
  final VoidCallback onToggleExpand;
  final VoidCallback onOpenProfile;
  final bool isSelected;
  final bool isSelectionMode;
  final VoidCallback? onLongPress;
  final VoidCallback? onTap;

  const CpFirmListCard({
    super.key,
    required this.firm,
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
    final active = firm.status == CPFirmStatus.active;

    return LayoutBuilder(
      builder: (context, constraints) {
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
                    : AppTheme.borderOf(context).withAlpha(130),
                width: isSelected ? 2.0 : 1.0,
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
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
                                    color: AppTheme.textPrimaryOf(context),
                                    borderRadius: BorderRadius.circular(4),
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
                                  color: AppTheme.textSecondaryOf(context),
                                ),
                        ),
                        const SizedBox(width: 8),
                      ],
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: active
                                ? const [AppTheme.emerald500, AppTheme.teal600]
                                : const [Color(0xFF94A3B8), Color(0xFF64748B)],
                          ),
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          firm.name.characters.first,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: onOpenProfile,
                              child: Text(
                                firm.name,
                                style: TextStyle(
                                  fontSize: constraints.getResponsiveSize(
                                    factor: 0.14,
                                    min: 11.0,
                                    max: 15.0,
                                  ),
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.blue600,
                                  decorationColor: AppTheme.blue600,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Text(
                                  firm.id,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppTheme.textSecondaryOf(context),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                SourcingStatusBadge(
                                  label: active ? 'Active' : 'Inactive',
                                  color: active
                                      ? AppTheme.emerald500
                                      : AppTheme.amber500,
                                ),
                              ],
                            ),
                            const SizedBox(height: 3),
                            Row(
                              children: [
                                Icon(
                                  LucideIcons.mapPin,
                                  size: 12,
                                  color: AppTheme.textSecondaryOf(context),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  firm.city,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppTheme.textSecondaryOf(context),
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
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                  decoration: BoxDecoration(
                    color: AppTheme.borderOf(context).withAlpha(18),
                    border: Border(
                      top: BorderSide(
                        color: AppTheme.borderOf(context).withAlpha(100),
                      ),
                      bottom: isExpanded
                          ? BorderSide(
                              color: AppTheme.borderOf(context).withAlpha(100),
                            )
                          : BorderSide.none,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        firm.contact,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimaryOf(context),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 12,
                        runSpacing: 3,
                        children: [
                          _contactLink(
                            icon: LucideIcons.phone,
                            text: firm.phone,
                          ),
                          _contactLink(
                            icon: LucideIcons.mail,
                            text: firm.email,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (isExpanded) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: AppTheme.borderOf(context).withAlpha(95),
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
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textSecondaryOf(context),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            ...firm.projects
                                .take(2)
                                .map(
                                  (project) => Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppTheme.blue500.withAlpha(14),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: AppTheme.blue500.withAlpha(55),
                                      ),
                                    ),
                                    child: Text(
                                      project,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: AppTheme.blue500,
                                      ),
                                    ),
                                  ),
                                ),
                            if (firm.projects.length > 2)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.borderOf(
                                    context,
                                  ).withAlpha(70),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '+${firm.projects.length - 2} more',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.textSecondaryOf(context),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: AppTheme.borderOf(context).withAlpha(95),
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          LucideIcons.users,
                          size: 14,
                          color: AppTheme.amber500,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${firm.activeBrokers} Active',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.amber500,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '${firm.inactiveBrokers} Inactive',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.textSecondaryOf(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IntrinsicHeight(
                    child: Row(
                      children: [
                        _metricTile(
                          context,
                          value: '${firm.siteVisits}',
                          label: 'Visits',
                          color: AppTheme.blue500,
                        ),
                        _metricTile(
                          context,
                          value: '${firm.bookings}',
                          label: 'Bookings',
                          color: AppTheme.emerald500,
                        ),
                        _metricTile(
                          context,
                          value: '${firm.visitRate}%',
                          label: 'Visit Rate',
                          color: AppTheme.violet500,
                        ),
                        _metricTile(
                          context,
                          value: firm.brokerage,
                          label: 'Brokerage',
                          color: AppTheme.teal600,
                          hasRightDivider: false,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                    decoration: BoxDecoration(
                      color: AppTheme.borderOf(context).withAlpha(18),
                      border: Border(
                        top: BorderSide(
                          color: AppTheme.borderOf(context).withAlpha(90),
                        ),
                      ),
                    ),
                    child: Text(
                      'Created by ${firm.createdBy} • ${firm.createdDate}',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ),
                  ),
                ],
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
                              color: AppTheme.bgOfExpandOf(context),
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
                ),
              ],
            ),
          ),
        );
      },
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
                fontWeight: FontWeight.w800,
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

  // ignore: unused_element
  Widget _circleAction({
    required IconData icon,
    required VoidCallback onTap,
    bool highlighted = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: highlighted ? AppTheme.blue500 : const Color(0xFFD1D5DB),
          ),
        ),
        child: Icon(
          icon,
          size: 16,
          color: highlighted ? AppTheme.blue500 : const Color(0xFF64748B),
        ),
      ),
    );
  }

  Widget _contactLink({required IconData icon, required String text}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: AppTheme.blue500),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(
            fontSize: 12,
            color: AppTheme.blue500,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
