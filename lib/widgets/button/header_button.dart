import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class HeaderFilterButton extends StatelessWidget {
  final VoidCallback onTap;
  final int activeCount;
  final IconData icon;
  final double width;
  final double height;
  final Color? bgColor;
  final Color? iconColor;
  final double iconSize;
  final Color? borderColor;

  const HeaderFilterButton({
    super.key,
    required this.onTap,
    required this.icon,
    this.activeCount = 0,
    this.width = 40.0,
    this.height = 40.0,
    this.bgColor,
    this.iconColor,
    this.iconSize = 16.0,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveBgColor = bgColor ?? AppTheme.cardOf(context);
    final effectiveIconColor = iconColor ?? AppTheme.textPrimaryOf(context);
    final effectiveBorderColor = borderColor ?? AppTheme.borderOf(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: effectiveBgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: effectiveBorderColor, width: 1.5),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(icon, size: iconSize, color: effectiveIconColor),
            if (activeCount > 0)
              const Positioned(
                top: -2,
                right: -2,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppTheme.blue500,
                    shape: BoxShape.circle,
                  ),
                  child: SizedBox(width: 8, height: 8),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// Allow calling it as either HeaderButton or HeaderFilterButton
typedef HeaderButton = HeaderFilterButton;
