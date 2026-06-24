import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../theme/app_theme.dart';

class ConfirmActionSheet extends StatefulWidget {
  final String kind; // reactivate, deactivate, block, delete
  final List<String> partnerIds;
  final List<String> partnerNames;

  const ConfirmActionSheet({
    super.key,
    required this.kind,
    required this.partnerIds,
    required this.partnerNames,
  });

  static void show(
    BuildContext context, {
    required String kind,
    required List<String> partnerIds,
    required List<String> partnerNames,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ConfirmActionSheet(
        kind: kind,
        partnerIds: partnerIds,
        partnerNames: partnerNames,
      ),
    );
  }

  @override
  State<ConfirmActionSheet> createState() => _ConfirmActionSheetState();
}

class ConfirmConfig {
  final String title;
  final IconData icon;
  final List<Color> gradientColors;
  final Color actionColor;
  final String verb;
  final String description;
  final bool needReason;

  ConfirmConfig(
    this.title,
    this.icon,
    this.gradientColors,
    this.actionColor,
    this.verb,
    this.description,
    this.needReason,
  );
}

class _ConfirmActionSheetState extends State<ConfirmActionSheet> {
  final TextEditingController _reasonController = TextEditingController();
  final TextEditingController _typeBlockController = TextEditingController();
  bool _ackDelete = false;

  final Map<String, ConfirmConfig> _cfg = {
    "reactivate": ConfirmConfig(
      "Reactivate Partners",
      LucideIcons.power,
      [const Color(0xFF10B981), const Color(0xFF059669)],
      const Color(0xFF059669),
      "Reactivate",
      "Reactivated partners regain login access and can start receiving new leads again.",
      true,
    ),
    "deactivate": ConfirmConfig(
      "Deactivate Partners",
      LucideIcons.powerOff,
      [const Color(0xFFF97316), const Color(0xFFD97706)],
      const Color(0xFFD97706),
      "Deactivate",
      "Deactivated partners cannot receive new leads but their data is preserved.",
      true,
    ),
    "block": ConfirmConfig(
      "Block Partners",
      LucideIcons.ban,
      [const Color(0xFFFBBF24), const Color(0xFFD97706)],
      const Color(0xFFD97706),
      "Block",
      "Blocked partners are restricted from all activities until unblocked.",
      true,
    ),
    "delete": ConfirmConfig(
      "Delete Partners",
      LucideIcons.trash2,
      [const Color(0xFFEF4444), const Color(0xFFE11D48)],
      const Color(0xFFDC2626),
      "Delete",
      "This action is permanent. All partner data, history, and assignments will be removed.",
      false,
    ),
  };

  @override
  void dispose() {
    _reasonController.dispose();
    _typeBlockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final isDark = AppTheme.isDark(context);
    final count = widget.partnerIds.length;

    final config = _cfg[widget.kind] ?? _cfg["delete"]!;

    // Validation rules
    bool isValid = true;
    if (widget.kind == "block") {
      isValid =
          _reasonController.text.trim().isNotEmpty &&
          _typeBlockController.text.trim().toUpperCase() == "BLOCK";
    } else if (widget.kind == "delete") {
      isValid = _ackDelete;
    } else if (config.needReason) {
      isValid = _reasonController.text.trim().length >= 3;
    }

    final blockBullets = [
      "All access will be revoked immediately",
      "All associated data will be permanently locked",
      "Same email, mobile, or RERA number cannot be used to create new accounts",
      "This action cannot be undone",
    ];

    final reactBullets = [
      "Login access will be restored",
      "All assigned projects will become accessible",
      "Can start working immediately",
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.94,
      ),
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: config.gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(50),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(config.icon, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.kind == "block"
                            ? (count > 1
                                  ? "Block $count Channel Partners"
                                  : "Block Channel Partner")
                            : widget.kind == "reactivate"
                            ? (count > 1
                                  ? "Activate $count Channel Partners"
                                  : "Activate Channel Partner")
                            : config.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.kind == "block"
                            ? "This action will permanently block the selected channel partner."
                            : widget.kind == "reactivate"
                            ? "This action will activate the selected channel partner."
                            : "$count partner(s) selected",
                        style: TextStyle(
                          color: Colors.white.withAlpha(200),
                          fontSize: 11,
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
          ),

          // Body
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Specific Notice Card for reactivation / block / delete
                  if (widget.kind == "reactivate") ...[
                    // Reactivate view
                    const Text(
                      "Selected Channel Partners",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFECFDF5).withAlpha(120),
                        border: Border.all(color: const Color(0xFFA7F3D0)),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: widget.partnerNames
                            .map(
                              (n) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 2,
                                ),
                                child: Text(
                                  n,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFECFDF5).withAlpha(120),
                        border: Border.all(color: const Color(0xFFA7F3D0)),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                LucideIcons.alertTriangle,
                                color: Color(0xFF059669),
                                size: 16,
                              ),
                              SizedBox(width: 6),
                              Text(
                                "Activation Notice",
                                style: TextStyle(
                                  color: Color(0xFF047857),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ...reactBullets.map(
                            (b) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "• ",
                                    style: TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      b,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else if (widget.kind == "block") ...[
                    // Block view
                    const Text(
                      "Selected Channel Partners",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF2F2).withAlpha(120),
                        border: Border.all(color: const Color(0xFFFCA5A5)),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: widget.partnerNames
                            .map(
                              (n) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 2,
                                ),
                                child: Text(
                                  n,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF2F2).withAlpha(120),
                        border: Border.all(color: const Color(0xFFFCA5A5)),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                LucideIcons.alertTriangle,
                                color: Color(0xFFDC2626),
                                size: 16,
                              ),
                              SizedBox(width: 6),
                              Text(
                                "Permanent Action Warning",
                                style: TextStyle(
                                  color: Color(0xFFB91C1C),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ...blockBullets.map(
                            (b) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "• ",
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      b,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else ...[
                    // General warning description card
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: widget.kind == "delete"
                            ? const Color(0xFFFEF2F2)
                            : const Color(0xFFFFFBEB),
                        border: Border.all(
                          color: widget.kind == "delete"
                              ? const Color(0xFFFCA5A5)
                              : const Color(0xFFFDE68A),
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            LucideIcons.alertTriangle,
                            color: widget.kind == "delete"
                                ? const Color(0xFFDC2626)
                                : const Color(0xFFD97706),
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              config.description,
                              style: TextStyle(
                                fontSize: 11.5,
                                color: widget.kind == "delete"
                                    ? const Color(0xFF991B1B)
                                    : const Color(0xFF92400E),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Affected Partner Names
                    const Text(
                      "Affected Partners",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: isDark
                              ? Colors.grey[800]!
                              : const Color(0xFFE2E8F0),
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      width: double.infinity,
                      child: Wrap(
                        spacing: 4,
                        runSpacing: 4,
                        children: widget.partnerNames.map((name) {
                          return Chip(
                            label: Text(
                              name,
                              style: const TextStyle(fontSize: 10),
                            ),
                            backgroundColor: isDark
                                ? Colors.grey[900]
                                : const Color(0xFFF1F5F9),
                            padding: EdgeInsets.zero,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          );
                        }).toList(),
                      ),
                    ),
                  ],

                  const SizedBox(height: 16),

                  // Reason input if required
                  if (config.needReason) ...[
                    Row(
                      children: [
                        Text(
                          widget.kind == "block"
                              ? "Reason for blocking"
                              : "Reason for ${config.verb.toLowerCase()}",
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          " *",
                          style: TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _reasonController,
                      onChanged: (_) => setState(() {}),
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: "Why is this action being taken?",
                        hintStyle: const TextStyle(fontSize: 11),
                        border: const OutlineInputBorder(),
                        errorText:
                            _reasonController.text.trim().isNotEmpty &&
                                _reasonController.text.trim().length < 3
                            ? "Must be at least 3 characters"
                            : null,
                      ),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],

                  // Confirmation text input for "block"
                  if (widget.kind == "block") ...[
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Text(
                          "Type ",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          "BLOCK",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                            color: Colors.red,
                          ),
                        ),
                        const Text(
                          " to confirm",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _typeBlockController,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                        hintText: "Type BLOCK here...",
                        hintStyle: TextStyle(fontSize: 11),
                        border: OutlineInputBorder(),
                      ),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],

                  // Acknowledgment checkbox for "delete"
                  if (widget.kind == "delete") ...[
                    const SizedBox(height: 16),
                    InkWell(
                      onTap: () => setState(() => _ackDelete = !_ackDelete),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF2F2),
                          border: Border.all(color: const Color(0xFFFCA5A5)),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 24,
                              height: 24,
                              child: Checkbox(
                                value: _ackDelete,
                                activeColor: Colors.red[600],
                                onChanged: (v) =>
                                    setState(() => _ackDelete = v ?? false),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Text(
                                "I understand this action is permanent and cannot be undone.",
                                style: TextStyle(
                                  color: Color(0xFF991B1B),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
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
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                        color: AppTheme.textPrimaryOf(context),
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: !isValid
                        ? null
                        : () {
                            Navigator.of(context).pop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "Success: ${config.verb} applied for $count partner(s)",
                                ),
                              ),
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: config.actionColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      widget.kind == "block"
                          ? "Block"
                          : widget.kind == "reactivate"
                          ? "Activate"
                          : "${config.verb} $count Partner(s)",
                      style: const TextStyle(
                        fontSize: 12,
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
