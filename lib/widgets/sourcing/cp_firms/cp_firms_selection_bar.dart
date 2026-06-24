import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../theme/app_theme.dart';
import '../../button/action_button.dart';

class CpFirmsSelectionBar extends StatelessWidget {
  final int selectedCount;
  final VoidCallback onClear;
  final VoidCallback? onUpdate;
  final VoidCallback? onProjects;
  final VoidCallback? onOwner;
  final VoidCallback? onUpload;
  final VoidCallback? onMeeting;
  final VoidCallback? onEmail;
  final VoidCallback? onWhatsApp;
  final VoidCallback? onActivate;
  final VoidCallback? onDeactivate;
  final VoidCallback? onBlock;
  final VoidCallback? onDelete;

  const CpFirmsSelectionBar({
    super.key,
    required this.selectedCount,
    required this.onClear,
    this.onUpdate,
    this.onProjects,
    this.onOwner,
    this.onUpload,
    this.onMeeting,
    this.onEmail,
    this.onWhatsApp,
    this.onActivate,
    this.onDeactivate,
    this.onBlock,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 130,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppTheme.popupCardColorOf(context),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(50),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton.icon(
                onPressed: onClear,
                icon: const Icon(LucideIcons.x, size: 14, color: Colors.white),
                label: Text(
                  '$selectedCount selected',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.emerald500,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              Container(
                width: 1,
                height: 24,
                color: const Color(0xFF334155),
                margin: const EdgeInsets.symmetric(horizontal: 12),
              ),
              ActionButton(
                onTap: onUpdate,
                icon: LucideIcons.pencil,
                iconColor: AppTheme.amber400,
                label: 'Update',
              ),
              const SizedBox(width: 8),
              ActionButton(
                onTap: onProjects,
                icon: LucideIcons.building2,
                iconColor: AppTheme.emerald500,
                label: 'Projects',
              ),
              const SizedBox(width: 8),
              ActionButton(
                onTap: onOwner,
                icon: LucideIcons.users,
                iconColor: AppTheme.emerald500,
                label: 'Owner',
              ),
              const SizedBox(width: 8),
              ActionButton(
                onTap: onUpload,
                icon: LucideIcons.upload,
                iconColor: AppTheme.blue500,
                label: 'Upload',
              ),
              const SizedBox(width: 8),
              ActionButton(
                onTap: onMeeting,
                icon: LucideIcons.calendar,
                iconColor: AppTheme.violet500,
                label: 'Meeting',
              ),
              const SizedBox(width: 8),
              ActionButton(
                onTap: onEmail,
                icon: LucideIcons.mail,
                iconColor: AppTheme.blue500,
                label: 'Email',
              ),
              const SizedBox(width: 8),
              ActionButton(
                onTap: onWhatsApp,
                icon: LucideIcons.messageCircle,
                iconColor: AppTheme.emerald500,
                label: 'WhatsApp',
              ),
              const SizedBox(width: 8),
              ActionButton(
                onTap: onActivate,
                icon: LucideIcons.power,
                iconColor: AppTheme.emerald500,
                label: 'Activate',
              ),
              const SizedBox(width: 8),
              ActionButton(
                onTap: onDeactivate,
                icon: LucideIcons.powerOff,
                iconColor: AppTheme.orange500,
                label: 'Deactivate',
              ),
              const SizedBox(width: 8),
              ActionButton(
                onTap: onBlock,
                icon: LucideIcons.ban,
                iconColor: AppTheme.amber400,
                label: 'Block',
              ),

              const SizedBox(width: 8),
              ActionButton(
                onTap: onDelete,
                icon: LucideIcons.trash2,
                iconColor: AppTheme.rose500,
                label: 'Delete',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
