import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class ActionButton extends StatelessWidget {
  final VoidCallback? onTap;
  final IconData icon;
  final Color iconColor;
  final String label;
  final Color? textColor;

  const ActionButton({
    super.key,
    required this.onTap,
    required this.icon,
    required this.iconColor,
    required this.label,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveTextColor =
        textColor ?? AppTheme.textPrimaryOfReverse(context);
    return Opacity(
      opacity: onTap != null ? 1.0 : 0.4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: iconColor),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  color: effectiveTextColor,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
