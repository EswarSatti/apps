import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../services/sourcing_action_service.dart';

class HeaderCard extends StatelessWidget {
  final String screenTitle;
  final String entityName;
  final String entityId;
  final String statusText;
  final Color statusTextColor;
  final Color statusBgColor;
  final Color statusBorderColor;
  final IconData? statusIcon;
  final String badgeText;
  final IconData badgeIcon;
  final String phone;
  final String email;
  final String address;
  final String? footerText;
  final VoidCallback? onEditPressed;
  final bool statusBadgeAtTop;
  final bool showEditButton;
  final String? whatsAppMessage;
  final String? subBadgeText;
  final IconData? subBadgeIcon;
  final Color? subBadgeIconColor;
  final Color? subBadgeBgColor;
  final Color? subBadgeTextColor;
  final Color? subBadgeBorderColor;
  final Color? footerDotColor;
  final Widget? topRightWidget;
  final List<Widget>? customActions;
  final Color? phoneColor;
  final TextDecoration? phoneDecoration;

  const HeaderCard({
    super.key,
    required this.screenTitle,
    required this.entityName,
    required this.entityId,
    required this.statusText,
    required this.statusTextColor,
    required this.statusBgColor,
    required this.statusBorderColor,
    this.statusIcon,
    required this.badgeText,
    required this.badgeIcon,
    required this.phone,
    required this.email,
    required this.address,
    this.footerText,
    this.onEditPressed,
    this.statusBadgeAtTop = false,
    this.showEditButton = true,
    this.whatsAppMessage,
    this.subBadgeText,
    this.subBadgeIcon,
    this.subBadgeIconColor,
    this.subBadgeBgColor,
    this.subBadgeTextColor,
    this.subBadgeBorderColor,
    this.footerDotColor,
    this.topRightWidget,
    this.customActions,
    this.phoneColor,
    this.phoneDecoration,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
        ),
        border: Border.all(color: Colors.white.withAlpha(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(100),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row 1: Back, Title, and either Edit, Status Badge, or Custom topRightWidget
          Padding(
            padding: const EdgeInsets.fromLTRB(5, 8, 8, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(
                        LucideIcons.arrowLeft,
                        color: Colors.white,
                        size: 16,
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      screenTitle,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                if (topRightWidget != null)
                  topRightWidget!
                else if (statusBadgeAtTop)
                  _buildStatusBadge()
                else if (showEditButton)
                  IconButton(
                    icon: const Icon(
                      LucideIcons.edit,
                      color: Color(0xFFFBBF24),
                      size: 16,
                    ),
                    onPressed:
                        onEditPressed ??
                        () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Edit action triggered'),
                            ),
                          );
                        },
                  ),
              ],
            ),
          ),

          //const SizedBox(height: 8),

          // Details content inside padding
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 0, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title, ID, and either Status Badge (if not at top) or Edit Button (if status badge is at top)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          Text(
                            entityName,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '#$entityId',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withAlpha(120),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (topRightWidget == null && statusBadgeAtTop)
                      if (showEditButton)
                        IconButton(
                          icon: const Icon(
                            LucideIcons.edit,
                            color: Color(0xFFFBBF24),
                            size: 16,
                          ),
                          onPressed:
                              onEditPressed ??
                              () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Edit action triggered'),
                                  ),
                                );
                              },
                        )
                      else
                        const SizedBox()
                    else
                      _buildStatusBadge(), // Show status badge on right of name if topRightWidget is active at top
                  ],
                ),
                const SizedBox(height: 12),

                // Sub Badge or Entity Type Badge
                if (subBadgeText != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: subBadgeBgColor ?? Colors.white.withAlpha(45),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color:
                            subBadgeBorderColor ?? Colors.white.withAlpha(30),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (subBadgeIcon != null) ...[
                          Icon(
                            subBadgeIcon,
                            size: 12,
                            color: subBadgeIconColor ?? Colors.white70,
                          ),
                          const SizedBox(width: 6),
                        ] else ...[
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color:
                                  subBadgeIconColor ??
                                  Colors.white.withAlpha(180),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                        ],
                        Text(
                          subBadgeText!,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color:
                                subBadgeTextColor ??
                                Colors.white.withAlpha(180),
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(40),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.white.withAlpha(30)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          badgeIcon,
                          size: 13,
                          color: Colors.white.withAlpha(180),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          badgeText,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.white.withAlpha(180),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 16),

                // Contact details
                // Phone
                InkWell(
                  onTap: () => SourcingActionService.makeCall(context, phone),
                  child: Row(
                    children: [
                      const Icon(
                        LucideIcons.phoneCall,
                        size: 13,
                        color: Color(0xFF10B981),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        phone,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: phoneColor ?? const Color(0xFF60A5FA),
                          decoration:
                              phoneDecoration ?? TextDecoration.underline,
                          decorationColor: const Color(0xFF60A5FA),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Email
                InkWell(
                  onTap: () =>
                      SourcingActionService.sendMail(context, email: email),
                  child: Row(
                    children: [
                      const Icon(
                        LucideIcons.mail,
                        size: 13,
                        color: Color(0xFF3B82F6),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        email,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withAlpha(220),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Location
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      LucideIcons.mapPin,
                      size: 13,
                      color: Color(0xFFEF4444),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        address,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withAlpha(200),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Action Button Icons Grid
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: Colors.white.withAlpha(15),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children:
                        customActions ??
                        [
                          actionIconButton(
                            icon: LucideIcons.phone,
                            label: 'Call',
                            color: const Color(0xFF34D399),
                            onTap: () =>
                                SourcingActionService.makeCall(context, phone),
                          ),
                          actionIconButton(
                            icon: LucideIcons.mail,
                            label: 'Email',
                            color: const Color(0xFF60A5FA),
                            onTap: () => SourcingActionService.sendMail(
                              context,
                              email: email,
                            ),
                          ),
                          actionIconButton(
                            icon: LucideIcons.messageCircle,
                            label: 'WhatsApp',
                            color: const Color(0xFF34D399),
                            onTap: () => SourcingActionService.openWhatsApp(
                              context,
                              phone: phone,
                              message: whatsAppMessage ?? 'Hi',
                            ),
                          ),
                          actionIconButton(
                            icon: LucideIcons.camera,
                            label: 'Photo',
                            color: const Color(0xFFFBBF24),
                            onTap: () =>
                                SourcingActionService.triggerPhotoSelection(
                                  context,
                                ),
                          ),
                        ],
                  ),
                ),

                // Submission Footer metadata if provided
                if (footerText != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color:
                              footerDotColor ??
                              const Color(
                                0xFFFBBF24,
                              ), // Amber yellow dot by default
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          footerText!,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: Colors.white.withAlpha(160),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      decoration: BoxDecoration(
        color: statusBgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: statusBorderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (statusIcon != null) ...[
            Icon(statusIcon, size: 11, color: statusTextColor),
            const SizedBox(width: 2),
          ],
          Text(
            statusText,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: statusTextColor,
            ),
          ),
        ],
      ),
    );
  }

  static Widget actionIconButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
