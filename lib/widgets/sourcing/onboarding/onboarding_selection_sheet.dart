import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../theme/app_theme.dart';

enum OnboardingBulkAction { approve, reject, block }

class OnboardingSelectionSheet extends StatefulWidget {
  final OnboardingBulkAction action;
  final int count;
  final Function(String remarks) onConfirm;

  const OnboardingSelectionSheet({
    super.key,
    required this.action,
    required this.count,
    required this.onConfirm,
  });

  static void show(
    BuildContext context, {
    required OnboardingBulkAction action,
    required int count,
    required Function(String remarks) onConfirm,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => OnboardingSelectionSheet(
        action: action,
        count: count,
        onConfirm: onConfirm,
      ),
    );
  }

  @override
  State<OnboardingSelectionSheet> createState() =>
      _OnboardingSelectionSheetState();
}

class _OnboardingSelectionSheetState extends State<OnboardingSelectionSheet> {
  final TextEditingController _remarksController = TextEditingController();

  @override
  void dispose() {
    _remarksController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final isDark = AppTheme.isDark(context);

    // Config variables based on action
    final String title;
    final String subtitle;
    final IconData headerIcon;
    final List<Color> headerGradient;
    final Color accentBg;
    final Color accentText;
    final Color accentBorder;
    final Color confirmBg;
    final IconData confirmIcon;
    final String confirmLabel;
    final String placeholder;
    final String summaryLabel;
    final IconData noticeIcon;
    final String noticeText;

    switch (widget.action) {
      case OnboardingBulkAction.approve:
        title = "Approve Applications";
        subtitle =
            "Grant access for ${widget.count} application${widget.count == 1 ? "" : "s"}";
        headerIcon = LucideIcons.userCheck;
        headerGradient = const [
          Color(0xFF10B981),
          Color(0xFF059669),
        ]; // emerald to green
        accentBg = isDark
            ? const Color(0xFF064E3B).withAlpha(100)
            : const Color(0xFFECFDF5);
        accentText = isDark ? const Color(0xFF34D399) : const Color(0xFF047857);
        accentBorder = isDark
            ? const Color(0xFF064E3B)
            : const Color(0xFFA7F3D0);
        confirmBg = const Color(0xFF10B981);
        confirmIcon = LucideIcons.checkCircle2;
        confirmLabel = "Confirm Approval";
        placeholder = "Add any approval notes…";
        summaryLabel = "Bulk approval action";
        noticeIcon = LucideIcons.checkCircle2;
        noticeText =
            "Approved partners will gain immediate access to the platform.";
        break;

      case OnboardingBulkAction.reject:
        title = "Reject Applications";
        subtitle =
            "Decline ${widget.count} application${widget.count == 1 ? "" : "s"}";
        headerIcon = LucideIcons.userX;
        headerGradient = const [
          Color(0xFFEF4444),
          Color(0xFFDB2777),
        ]; // rose to pink
        accentBg = isDark
            ? const Color(0xFF991B1B).withAlpha(100)
            : const Color(0xFFFEF2F2);
        accentText = isDark ? const Color(0xFFF87171) : const Color(0xFFB91C1C);
        accentBorder = isDark
            ? const Color(0xFF7F1D1D)
            : const Color(0xFFFECACA);
        confirmBg = const Color(0xFFEF4444);
        confirmIcon = LucideIcons.xCircle;
        confirmLabel = "Confirm Rejection";
        placeholder = "Provide reason for rejection…";
        summaryLabel = "Bulk rejection action";
        noticeIcon = LucideIcons.alertTriangle;
        noticeText =
            "Rejected applicants will be notified and cannot reapply for 30 days.";
        break;

      case OnboardingBulkAction.block:
        title = "Block Partners";
        subtitle =
            "Block ${widget.count} partner${widget.count == 1 ? "" : "s"} from the system";
        headerIcon = LucideIcons.ban;
        headerGradient = const [
          Color(0xFF334155),
          Color(0xFF1E293B),
        ]; // slate to zinc
        accentBg = isDark
            ? const Color(0xFF78350F).withAlpha(100)
            : const Color(0xFFFEF3C7);
        accentText = isDark ? const Color(0xFFFBBF24) : const Color(0xFFB45309);
        accentBorder = isDark
            ? const Color(0xFF78350F)
            : const Color(0xFFFDE68A);
        confirmBg = const Color(0xFF1E293B);
        confirmIcon = LucideIcons.ban;
        confirmLabel = "Confirm Block";
        placeholder = "Provide reason for blocking…";
        summaryLabel = "Bulk block action";
        noticeIcon = LucideIcons.shieldAlert;
        noticeText =
            "Blocked partners lose all access immediately. This action can be reversed by an admin.";
        break;
    }

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header with Gradient
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: headerGradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    height: 5,
                    width: 40,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(100),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(50),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(headerIcon, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            subtitle,
                            style: TextStyle(
                              color: Colors.white.withAlpha(220),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(LucideIcons.x, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Body
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Selection Summary Card
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.black.withAlpha(50)
                          : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isDark
                            ? const Color(0xFF334155)
                            : const Color(0xFFE2E8F0),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF6366F1), Color(0xFF7C3AED)],
                            ),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            LucideIcons.users,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${widget.count} Application${widget.count == 1 ? "" : "s"}",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.textPrimaryOf(context),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                summaryLabel,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppTheme.textSecondaryOf(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Notice Box
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: accentBg,
                      border: Border.all(color: accentBorder),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(noticeIcon, color: accentText, size: 16),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            noticeText,
                            style: TextStyle(
                              fontSize: 11,
                              color: accentText,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Remarks Header
                  Row(
                    children: [
                      const Icon(
                        LucideIcons.edit,
                        color: Colors.amber,
                        size: 14,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "Remarks ${widget.action == OnboardingBulkAction.block ? "" : "(Optional)"}",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimaryOf(context),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Remarks textfield
                  TextField(
                    controller: _remarksController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: placeholder,
                      hintStyle: TextStyle(
                        color: AppTheme.textSecondaryOf(context).withAlpha(100),
                        fontSize: 13,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: isDark
                              ? const Color(0xFF334155)
                              : const Color(0xFFE2E8F0),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Colors.blue,
                          width: 2,
                        ),
                      ),
                    ),
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.textPrimaryOf(context),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Footer Buttons
          Container(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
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
                  flex: 1,
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: BorderSide(
                        color: isDark
                            ? const Color(0xFF334155)
                            : const Color(0xFFE2E8F0),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                        color: AppTheme.textPrimaryOf(context),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 1,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      final remarks = _remarksController.text.trim();
                      Navigator.of(context).pop();
                      widget.onConfirm(remarks);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: confirmBg,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: Icon(confirmIcon, color: Colors.white, size: 16),
                    label: Text(
                      confirmLabel,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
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
  }
}
