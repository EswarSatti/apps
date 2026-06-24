import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../theme/app_theme.dart';
import '../../button/action_button.dart';

class LeadsSelectionBar extends StatelessWidget {
  final int selectedCount;
  final VoidCallback onClear;
  final VoidCallback? onChangeProject;
  final VoidCallback? onChangeOwner;
  final VoidCallback? onAssignTo;
  final VoidCallback? onChangeSource;
  final VoidCallback? onEmail;
  final VoidCallback? onSms;
  final VoidCallback? onWhatsApp;
  final VoidCallback? onAddActivity;
  final VoidCallback? onAddTask;
  final VoidCallback? onClone;
  final VoidCallback? onDelete;

  const LeadsSelectionBar({
    super.key,
    required this.selectedCount,
    required this.onClear,
    this.onChangeProject,
    this.onChangeOwner,
    this.onAssignTo,
    this.onChangeSource,
    this.onEmail,
    this.onSms,
    this.onWhatsApp,
    this.onAddActivity,
    this.onAddTask,
    this.onClone,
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
                onTap: onChangeProject,
                icon: LucideIcons.refreshCw,
                iconColor: AppTheme.blue500,
                label: 'Change Project',
              ),
              const SizedBox(width: 8),
              ActionButton(
                onTap: onChangeOwner,
                icon: LucideIcons.userCog,
                iconColor: AppTheme.violet500,
                label: 'Change Owner',
              ),
              const SizedBox(width: 8),
              ActionButton(
                onTap: onAssignTo,
                icon: LucideIcons.userPlus,
                iconColor: AppTheme.blue500,
                label: 'Assign To',
              ),
              const SizedBox(width: 8),
              ActionButton(
                onTap: onChangeSource,
                icon: LucideIcons.link,
                iconColor: AppTheme.orange500,
                label: 'Change Source',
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
                onTap: onSms,
                icon: LucideIcons.messageSquare,
                iconColor: AppTheme.emerald500,
                label: 'SMS',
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
                onTap: onAddActivity,
                icon: LucideIcons.clipboardList,
                iconColor: AppTheme.orange500,
                label: 'Add Activity',
              ),
              const SizedBox(width: 8),
              ActionButton(
                onTap: onAddTask,
                icon: LucideIcons.listPlus,
                iconColor: AppTheme.blue500,
                label: 'Add Task',
              ),
              const SizedBox(width: 8),
              ActionButton(
                onTap: onClone,
                icon: LucideIcons.copy,
                iconColor: const Color(0xFF64748B),
                label: 'Clone',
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
