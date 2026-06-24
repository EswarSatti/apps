import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../theme/app_theme.dart';

class OnboardingSelectionBar extends StatelessWidget {
  final int selectedCount;
  final VoidCallback onClear;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  final VoidCallback onBlock;
  final VoidCallback onActive;
  final VoidCallback onDeactive;

  const OnboardingSelectionBar({
    super.key,
    required this.selectedCount,
    required this.onClear,
    required this.onApprove,
    required this.onReject,
    required this.onBlock,
    required this.onActive,
    required this.onDeactive,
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
              TextButton.icon(
                onPressed: onApprove,
                icon: const Icon(
                  LucideIcons.userCheck,
                  size: 16,
                  color: AppTheme.emerald500,
                ),
                label: const Text(
                  'Approve',
                  style: TextStyle(
                    color: AppTheme.emerald500,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: onReject,
                icon: const Icon(
                  LucideIcons.userX,
                  size: 16,
                  color: AppTheme.rose500,
                ),
                label: const Text(
                  'Reject',
                  style: TextStyle(
                    color: AppTheme.rose500,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: onBlock,
                icon: const Icon(
                  LucideIcons.ban,
                  size: 16,
                  color: AppTheme.orange500,
                ),
                label: const Text(
                  'Block',
                  style: TextStyle(
                    color: AppTheme.orange500,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              /*   const SizedBox(width: 8),
              TextButton.icon(
                onPressed: onActive,
                icon: const Icon(
                  LucideIcons.power,
                  size: 16,
                  color: AppTheme.emerald500,
                ),
                label: const Text(
                  'Active',
                  style: TextStyle(
                    color: AppTheme.emerald500,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: onDeactive,
                icon: const Icon(
                  LucideIcons.powerOff,
                  size: 16,
                  color: Color(0xFF64748B),
                ),
                label: const Text(
                  'Deactive',
                  style: TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            */
            ],
          ),
        ),
      ),
    );
  }
}
