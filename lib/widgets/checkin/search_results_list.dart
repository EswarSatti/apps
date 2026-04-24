import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../models/lead_details.dart';
import '../../theme/app_theme.dart';

class SearchResultsList extends StatelessWidget {
  final List<LeadDetails> results;
  final Function(LeadDetails) onSelectLead;
  final LeadDetails? selectedLead;
  final bool isLoading;
  final VoidCallback? onConfirmSelection;
  final VoidCallback? onCancelSelection;

  const SearchResultsList({
    super.key,
    required this.results,
    required this.onSelectLead,
    this.selectedLead,
    this.isLoading = false,
    this.onConfirmSelection,
    this.onCancelSelection,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme.isDark(context);
    if (isLoading) {
      return Container(
        margin: const EdgeInsets.only(top: 16, left: 16, right: 16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppTheme.cardOf(context),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.borderOf(context)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(isDark ? 35 : 12),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Center(
          child: Column(
            children: [
              const CircularProgressIndicator(
                strokeWidth: 3,
                color: Color(0xFF8B5CF6),
              ),
              const SizedBox(height: 12),
              Text(
                'Searching leads...',
                style: TextStyle(
                  color: AppTheme.textSecondaryOf(context),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (results.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF8B5CF6), Color(0xFF9333EA)],
                  ),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  LucideIcons.sparkles,
                  color: Colors.white,
                  size: 12,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${results.length} Result${results.length > 1 ? 's' : ''} Found',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Color(0xFF334155),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...results.map((lead) => _buildLeadCard(context, lead)),
          const SizedBox(height: 80), // Extra padding for scroll
        ],
      ),
    );
  }

  Widget _buildLeadCard(BuildContext context, LeadDetails lead) {
    final isDark = AppTheme.isDark(context);
    bool isSelected = selectedLead?.id == lead.id;

    return GestureDetector(
      onTap: () => onSelectLead(lead),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppTheme.cardOf(context),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFA78BFA)
                : AppTheme.borderOf(context),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            if (isSelected)
              const BoxShadow(
                color: Color(0x338B5CF6),
                blurRadius: 12,
                spreadRadius: 2,
              )
            else
              BoxShadow(
                color: Colors.black.withAlpha(isDark ? 35 : 16),
                blurRadius: 4,
                spreadRadius: 0,
              ),
          ],
        ),
        child: Column(
          children: [
            // Card Header
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isSelected
                      ? [const Color(0xFFF5F3FF), const Color(0xFFEEF2FF)]
                      : [const Color(0xFFF8FAFC), Colors.white],
                ),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(14),
                ),
                border: Border(
                  bottom: BorderSide(
                    color: isSelected
                        ? const Color(0xFFEDE9FE)
                        : AppTheme.borderOf(context),
                  ),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isSelected
                            ? [const Color(0xFF8B5CF6), const Color(0xFF9333EA)]
                            : [
                                const Color(0xFF475569),
                                const Color(0xFF334155),
                              ],
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      LucideIcons.user,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          lead.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0F172A),
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (lead.priority == 'High' || lead.priority == 'Hot')
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFF43F5E), Color(0xFFEC4899)],
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Text(
                              'Hot',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        else if (lead.priority == 'Medium')
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFBBF24), Color(0xFFFB923C)],
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              lead.priority,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFBEB),
                          border: Border.all(color: const Color(0xFFFEF3C7)),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          LucideIcons.edit,
                          color: Color(0xFFD97706),
                          size: 14,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF8B5CF6)
                              : const Color(0xFFF1F5F9),
                          border: Border.all(
                            color: isSelected
                                ? Colors.transparent
                                : Colors.grey.shade200,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isSelected
                              ? LucideIcons.checkCircle
                              : LucideIcons.chevronRight,
                          color: isSelected ? Colors.white : Colors.grey,

                          size: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Card Body
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      _buildInfoPill(
                        icon: LucideIcons.phone,
                        text: lead.phone,
                        bg: const Color(0xFFECFDF5),
                        border: const Color(0xFFD1FAE5),
                        iconColor: const Color(0xFF059669),
                        textColor: const Color(0xFF047857),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildInfoPill(
                          icon: LucideIcons.mail,
                          text: lead.email,
                          bg: const Color(0xFFEFF6FF),
                          border: const Color(0xFFDBEAFE),
                          iconColor: const Color(0xFF2563EB),
                          textColor: const Color(0xFF1D4ED8),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F3FF),
                            border: Border.all(color: const Color(0xFFEDE9FE)),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(
                                    LucideIcons.users,
                                    size: 12,
                                    color: Color(0xFF8B5CF6),
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'ASSIGNED TO',
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF8B5CF6),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                lead.assignedTo,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1E293B),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFBEB),
                            border: Border.all(color: const Color(0xFFFEF3C7)),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(
                                    LucideIcons.building2,
                                    size: 12,
                                    color: Color(0xFFF59E0B),
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'INTEREST',
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFD97706),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                lead.interest,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1E293B),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildInfoPill(
                          icon: LucideIcons.calendar,
                          text: lead.scheduledVisit.split(',')[0],
                          bg: const Color(0xFFEEF2FF),
                          border: const Color(0xFFE0E7FF),
                          iconColor: const Color(0xFF4F46E5),
                          textColor: const Color(0xFF4338CA),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildInfoPill(
                          icon: LucideIcons.clock,
                          text: lead.scheduledVisit.split(',').length > 1
                              ? lead.scheduledVisit.split(',')[1].trim()
                              : '10:00 AM',
                          bg: const Color(0xFFF0FDFA),
                          border: const Color(0xFFCCFBF1),
                          iconColor: const Color(0xFF0D9488),
                          textColor: const Color(0xFF0F766E),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Actions
            if (isSelected &&
                onConfirmSelection != null &&
                onCancelSelection != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: onCancelSelection,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: AppTheme.cardOf(context),
                            border: Border.all(
                              color: AppTheme.borderOf(context),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'Cancel',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: onConfirmSelection,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF10B981), Color(0xFF0D9488)],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x4D10B981),
                                blurRadius: 10,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                LucideIcons.mapPin,
                                color: Colors.white,
                                size: 16,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Check In',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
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
    );
  }

  Widget _buildInfoPill({
    required IconData icon,
    required String text,
    required Color bg,
    required Color border,
    required Color iconColor,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: iconColor),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
