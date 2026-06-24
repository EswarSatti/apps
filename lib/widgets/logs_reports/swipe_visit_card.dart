import 'package:acro_builder/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class SwipeVisitCard extends StatefulWidget {
  final Map<String, dynamic> log;
  final int index;
  final VoidCallback onCall;
  final VoidCallback onEdit;

  const SwipeVisitCard({
    super.key,
    required this.log,
    required this.index,
    required this.onCall,
    required this.onEdit,
  });

  @override
  State<SwipeVisitCard> createState() => _SwipeVisitCardState();
}

class _SwipeVisitCardState extends State<SwipeVisitCard>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = false;

  Color _getAccentColor(String status) {
    switch (status) {
      case "checked-in":
        return const Color(0xFF10B981); // emerald-500
      case "checked-out":
        return const Color(0xFF3B82F6); // blue-500
      case "no-show":
        return const Color(0xFFEF4444); // red-500
      default:
        return const Color(0xFF94A3B8); // slate-400
    }
  }

  Widget _getStatusBadge(String status) {
    Color bg, text, border;
    String label;
    switch (status) {
      case "checked-in":
        bg = const Color(0xFFD1FAE5); // emerald-100
        text = const Color(0xFF047857); // emerald-700
        border = const Color(0xFFA7F3D0); // emerald-200
        label = "Checked In";
        break;
      case "checked-out":
        bg = const Color(0xFFDBEAFE); // blue-100
        text = const Color(0xFF1D4ED8); // blue-700
        border = const Color(0xFFBFDBFE); // blue-200
        label = "Checked Out";
        break;
      case "no-show":
      default:
        bg = const Color(0xFFFEE2E2); // red-100
        text = const Color(0xFFB91C1C); // red-700
        border = const Color(0xFFFECACA); // red-200
        label = "No Show";
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: text,
        ),
      ),
    );
  }

  Widget _getOutcomeBadge(String outcome) {
    Color bg, text, border;
    IconData icon;
    String label;
    switch (outcome) {
      case "hot-lead":
        bg = const Color(0xFFFFF7ED); // orange-50
        text = const Color(0xFFEA580C); // orange-600
        border = const Color(0xFFFED7AA); // orange-200
        icon = LucideIcons.flame;
        label = "Hot Lead";
        break;
      case "in-progress":
        bg = const Color(0xFFFFFBEB); // amber-50
        text = const Color(0xFFD97706); // amber-600
        border = const Color(0xFFFDE68A); // amber-200
        icon = LucideIcons.hourglass;
        label = "In Progress";
        break;
      case "no-show":
      default:
        bg = const Color(0xFFFEF2F2); // red-50
        text = const Color(0xFFDC2626); // red-600
        border = const Color(0xFFFECACA); // red-200
        icon = LucideIcons.xCircle;
        label = "No Show";
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: text),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: text,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(widget.log["leadId"]),
      direction: DismissDirection.horizontal,
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.endToStart) {
          widget.onCall();
        } else if (direction == DismissDirection.startToEnd) {
          widget.onEdit();
        }
        return false; // Prevent actual dismissal
      },
      background: _buildActionPane(
        alignment: Alignment.centerLeft,
        colors: const [
          Color(0xFF3B82F6),
          Color(0xFF2563EB),
        ], // blue-500 to blue-600
        icon: LucideIcons.pencil,
        label: "Edit",
      ),
      secondaryBackground: _buildActionPane(
        alignment: Alignment.centerRight,
        colors: const [
          Color(0xFF059669),
          Color(0xFF10B981),
        ], // emerald-600 to emerald-500 (reversed for left flow)
        icon: LucideIcons.phone,
        label: "Call",
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: _isExpanded
              ? (AppTheme.isDark(context)
                    ? const Color(0xFF1E293B)
                    : const Color(0xFFF8FAFC))
              : AppTheme.cardOf(context),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isExpanded
                ? (AppTheme.isDark(context)
                      ? const Color(0xFF334155)
                      : const Color(0xFFCBD5E1))
                : const Color(0x99E2E8F0),
          ),
          boxShadow: [
            BoxShadow(
              color: _isExpanded
                  ? const Color(0x14000000)
                  : const Color(0x0a000000),
              blurRadius: _isExpanded ? 6 : 2,
              offset: _isExpanded ? const Offset(0, 3) : const Offset(0, 1),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Positioned(
                left: 0,
                top: 16,
                bottom: 16,
                width: 4,
                child: Container(
                  decoration: BoxDecoration(
                    color: _getAccentColor(widget.log["status"]),
                    borderRadius: const BorderRadius.horizontal(
                      right: Radius.circular(4),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Theme(
                  data: Theme.of(
                    context,
                  ).copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    onExpansionChanged: (value) {
                      setState(() {
                        _isExpanded = value;
                      });
                    },
                    tilePadding: const EdgeInsets.only(
                      left: 12,
                      right: 12,
                      top: 4,
                      bottom: 4,
                    ),
                    title: _buildCollapsedContent(),
                    trailing: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9), // slate-100
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        _isExpanded
                            ? LucideIcons.chevronUp
                            : LucideIcons.chevronDown,
                        size: 16,
                        color: const Color(0xFF475569), // slate-600
                      ),
                    ),
                    children: [_buildExpandedContent()],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionPane({
    required Alignment alignment,
    required List<Color> colors,
    required IconData icon,
    required String label,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors),
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCollapsedContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                widget.log["name"],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimaryOf(context), // slate-900
                  fontSize: 14,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9), // slate-100
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                widget.log["leadId"],
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 10,
                  color: Color(0xFF94A3B8), // slate-400
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            GestureDetector(
              onTap: widget.onCall,
              child: Row(
                children: [
                  const Icon(
                    LucideIcons.phone,
                    size: 12,
                    color: Color(0xFF10B981),
                  ), // emerald-500
                  const SizedBox(width: 4),
                  Text(
                    widget.log["phone"],
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF2563EB), // blue-600
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Row(
              children: [
                const Icon(
                  LucideIcons.user,
                  size: 12,
                  color: Color(0xFF8B5CF6),
                ), // violet-500
                const SizedBox(width: 4),
                Text(
                  widget.log["leadOwner"] ?? 'Suresh Mehta',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimaryOf(context), // slate-900
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 6),
        Row(children: [_getStatusBadge(widget.log["status"])]),
      ],
    );
  }

  Widget _buildExpandedContent() {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: AppTheme.borderOfBorder(context).withAlpha(60),
          ), // slate-100
        ),
      ),
      padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12, top: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildDetailItem("Visit Date", widget.log["visitDate"]),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildDetailItem(
                  "Check In/Out",
                  "${widget.log["checkIn"]} - ${widget.log["checkOut"]}",
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildDetailItem("Purpose", widget.log["purpose"]),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildDetailItem("Project", widget.log["project"]),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildDetailItem("Assign To", widget.log["executive"]),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Outcome",
                      style: TextStyle(
                        fontSize: 10,
                        color: AppTheme.textSecondaryOf(context), // slate-400
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    _getOutcomeBadge(widget.log["outcome"]),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: AppTheme.textSecondaryOf(context), // slate-400
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimaryOf(context), // slate-700
          ),
        ),
      ],
    );
  }
}
