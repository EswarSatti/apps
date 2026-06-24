import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../models/sourcing/sourcing_entities.dart';
import '../../../theme/app_theme.dart';

// ── Stage Badge Theme Helper ──
class StageTheme {
  final Color bg;
  final Color border;
  final Color text;

  const StageTheme({
    required this.bg,
    required this.border,
    required this.text,
  });
}

StageTheme _getStageTheme(String stage, bool isDark) {
  final cleanStage = stage.toLowerCase().trim();
  if (isDark) {
    switch (cleanStage) {
      case 'hot':
        return StageTheme(
          bg: const Color(0xFFE11D48).withAlpha(20),
          border: const Color(0xFFE11D48).withAlpha(80),
          text: const Color(0xFFFDA4AF),
        );
      case 'warm':
      case 'prospect':
        return StageTheme(
          bg: const Color(0xFFD97706).withAlpha(20),
          border: const Color(0xFFD97706).withAlpha(80),
          text: const Color(0xFFFDE68A),
        );
      case 'cold':
        return StageTheme(
          bg: const Color(0xFF2563EB).withAlpha(20),
          border: const Color(0xFF2563EB).withAlpha(80),
          text: const Color(0xFF93C5FD),
        );
      case 'fresh':
        return StageTheme(
          bg: const Color(0xFF059669).withAlpha(20),
          border: const Color(0xFF059669).withAlpha(80),
          text: const Color(0xFF6EE7B7),
        );
      default:
        return StageTheme(
          bg: const Color(0xFF4B5563).withAlpha(20),
          border: const Color(0xFF4B5563).withAlpha(80),
          text: const Color(0xFFD1D5DB),
        );
    }
  } else {
    switch (cleanStage) {
      case 'hot':
        return const StageTheme(
          bg: Color(0xFFFFF1F2),
          border: Color(0xFFFECDD3),
          text: Color(0xFFE11D48),
        );
      case 'warm':
      case 'prospect':
        return const StageTheme(
          bg: Color(0xFFFEF3C7),
          border: Color(0xFFFDE68A),
          text: Color(0xFFD97706),
        );
      case 'cold':
        return const StageTheme(
          bg: Color(0xFFEFF6FF),
          border: Color(0xFFDBEAFE),
          text: Color(0xFF2563EB),
        );
      case 'fresh':
        return const StageTheme(
          bg: Color(0xFFECFDF5),
          border: Color(0xFFA7F3D0),
          text: Color(0xFF059669),
        );
      default:
        return const StageTheme(
          bg: Color(0xFFF3F4F6),
          border: Color(0xFFE5E7EB),
          text: Color(0xFF4B5563),
        );
    }
  }
}

// ── Leads Card Item Widget ──
class LeadListCard extends StatelessWidget {
  final SourcingLeadModel lead;
  final bool isExpanded;
  final bool isStarred;
  final VoidCallback onToggleExpand;
  final VoidCallback onToggleStar;
  final VoidCallback onOpenProfile;
  final bool isSelected;
  final bool isSelectionMode;
  final VoidCallback? onLongPress;
  final VoidCallback? onTap;

  const LeadListCard({
    super.key,
    required this.lead,
    required this.isExpanded,
    required this.isStarred,
    required this.onToggleExpand,
    required this.onToggleStar,
    required this.onOpenProfile,
    this.isSelected = false,
    this.isSelectionMode = false,
    this.onLongPress,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme.isDark(context);

    final cardBorderColor = isDark
        ? const Color(0xFF334155)
        : const Color(0xFFE2E8F0);
    final stageTheme = _getStageTheme(lead.stage, isDark);

    final phoneBg = isDark
        ? const Color(0xFF10B981).withAlpha(30)
        : const Color(0xFFEAFAF1);
    final phoneColor = isDark
        ? const Color(0xFF34D399)
        : const Color(0xFF2E7D32);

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
                    child: Container(width: 4, color: stageTheme.text),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Row 1: ID, Dups, Stage, Star, Chevron
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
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
                                // Lead ID Badge
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color(0xFF334155)
                                        : const Color(0xFFF1F5F9),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    lead.id,
                                    style: TextStyle(
                                      color: isDark
                                          ? const Color(0xFFCBD5E1)
                                          : const Color(0xFF64748B),
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                if (lead.duplicates.isNotEmpty) ...[
                                  const SizedBox(width: 8),
                                  // Duplicate Badge
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? const Color(
                                              0xFF881337,
                                            ).withAlpha(100)
                                          : const Color(0xFFFFF1F2),
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: isDark
                                            ? const Color(
                                                0xFFF43F5E,
                                              ).withAlpha(150)
                                            : const Color(0xFFFECDD3),
                                        width: 1,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          LucideIcons.copy,
                                          size: 11,
                                          color: isDark
                                              ? const Color(0xFFFB7185)
                                              : const Color(0xFFE11D48),
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${lead.duplicates.length}',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color: isDark
                                                ? const Color(0xFFFB7185)
                                                : const Color(0xFFE11D48),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                                const SizedBox(width: 8),
                                // Stage Badge
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: stageTheme.bg,
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: stageTheme.border,
                                      width: 1,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        lead.stage.toLowerCase() == 'hot'
                                            ? LucideIcons.flame
                                            : LucideIcons.trendingUp,
                                        size: 11,
                                        color: stageTheme.text,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        lead.stage,
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          color: stageTheme.text,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: onToggleStar,
                                  child: Icon(
                                    LucideIcons.star,
                                    size: 16,
                                    color: isStarred
                                        ? Colors.amber
                                        : (isDark
                                              ? Colors.white38
                                              : const Color(0xFFCBD5E1)),
                                  ),
                                ),
                                const SizedBox(width: 12),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Row 2: Name & Phone
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: onOpenProfile,
                              child: Text(
                                '${lead.firstName} ${lead.lastName}',
                                style: const TextStyle(
                                  color: Color(0xFF2563EB),
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  decorationColor: Color(0xFF2563EB),
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: phoneBg,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    LucideIcons.phone,
                                    size: 12,
                                    color: phoneColor,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    lead.phone,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: phoneColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Row 3: Project & Owner Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  LucideIcons.building,
                                  size: 14,
                                  color: Color(0xFF60A5FA),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  lead.project,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: isDark
                                        ? const Color(0xFFCBD5E1)
                                        : const Color(0xFF475569),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                const Icon(
                                  LucideIcons.user,
                                  size: 14,
                                  color: Color(0xFFC084FC),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  lead.leadOwner,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isDark
                                        ? const Color(0xFF94A3B8)
                                        : const Color(0xFF64748B),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Row 4: Last Activity Date Pill
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF2563EB).withAlpha(30)
                                : const Color(0xFFE8F2FF),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                LucideIcons.calendar,
                                size: 12,
                                color: Color(0xFF2563EB),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                lead.lastActivity,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF2563EB),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Collapsible Area
                        AnimatedCrossFade(
                          duration: const Duration(milliseconds: 250),
                          crossFadeState: isExpanded
                              ? CrossFadeState.showSecond
                              : CrossFadeState.showFirst,
                          firstChild: const SizedBox.shrink(),
                          secondChild: Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Divider(
                                  color: isDark
                                      ? const Color(0xFF334155)
                                      : const Color(0xFFE2E8F0),
                                  height: 1,
                                ),
                                const SizedBox(height: 16),

                                // Lead information section
                                Text(
                                  'Lead information',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: isDark
                                        ? const Color(0xFF94A3B8)
                                        : const Color(0xFF64748B),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: _detailTile(
                                        icon: LucideIcons.mapPin,
                                        iconColor: const Color(0xFF06B6D4),
                                        label: 'Source',
                                        value: lead.source,
                                        context: context,
                                      ),
                                    ),
                                    Expanded(
                                      child: _detailTile(
                                        icon: LucideIcons.sparkles,
                                        iconColor: const Color(0xFFD946EF),
                                        label: 'Sub-source',
                                        value: lead.subSource,
                                        context: context,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                // Audit trail section
                                Text(
                                  'Audit trail',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: isDark
                                        ? const Color(0xFF94A3B8)
                                        : const Color(0xFF64748B),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: _detailTile(
                                        icon: LucideIcons.userPlus,
                                        iconColor: const Color(0xFF10B981),
                                        label: 'Created by',
                                        value: lead.createdBy,
                                        context: context,
                                      ),
                                    ),
                                    Expanded(
                                      child: _detailTile(
                                        icon: LucideIcons.calendar,
                                        iconColor: const Color(0xFF3B82F6),
                                        label: 'Created on',
                                        value: lead.createdOn,
                                        context: context,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: _detailTile(
                                        icon: LucideIcons.userCheck,
                                        iconColor: const Color(0xFF8B5CF6),
                                        label: 'Modified by',
                                        value: lead.modifiedBy,
                                        context: context,
                                      ),
                                    ),
                                    Expanded(
                                      child: _detailTile(
                                        icon: LucideIcons.calendarClock,
                                        iconColor: const Color(0xFFF43F5E),
                                        label: 'Modified on',
                                        value: lead.modifiedOn,
                                        context: context,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                // Last comment section
                                Text(
                                  'Last comment',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: isDark
                                        ? const Color(0xFF94A3B8)
                                        : const Color(0xFF64748B),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color(0xFF1E293B)
                                        : const Color(0xFFF8FAFC),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: isDark
                                          ? const Color(0xFF334155)
                                          : const Color(0xFFE2E8F0),
                                    ),
                                  ),
                                  child: Text(
                                    lead.notes.isNotEmpty
                                        ? '"${lead.notes.first.text}"'
                                        : '"No comments recorded yet."',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontStyle: FontStyle.italic,
                                      color: isDark
                                          ? const Color(0xFFCBD5E1)
                                          : const Color(0xFF475569),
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
                ],
              ),
              // More / Less Details Toggle
              Column(
                children: [
                  Stack(
                    children: [
                      Positioned(
                        left: 0,
                        top: 0,
                        bottom: 0,
                        child: Container(width: 4, color: stageTheme.text),
                      ),
                      GestureDetector(
                        onTap: onToggleExpand,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF1E293B)
                                : const Color(0xFFF1F5F9),
                            border: Border(
                              top: BorderSide(
                                color: isDark
                                    ? const Color(0xFF334155)
                                    : const Color(0xFFE2E8F0),
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                isExpanded ? 'Less Details' : 'More Details',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2563EB),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                isExpanded
                                    ? LucideIcons.chevronUp
                                    : LucideIcons.chevronDown,
                                size: 14,
                                color: const Color(0xFF2563EB),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailTile({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    required BuildContext context,
  }) {
    final isDark = AppTheme.isDark(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 14, color: iconColor),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  color: isDark
                      ? const Color(0xFF94A3B8)
                      : const Color(0xFF64748B),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value.isEmpty ? '-' : value,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimaryOf(context),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
