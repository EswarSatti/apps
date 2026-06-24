import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

class SubCardDetailSection extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;
  final Color? iconColor;
  final double iconSize;
  final bool fullWidth;
  final bool isLink;
  final Color? labelColor;
  final double labelSize;
  final Color? valueColor;
  final double valueSize;

  const SubCardDetailSection({
    super.key,
    required this.label,
    required this.value,
    this.icon,
    this.iconColor,
    this.iconSize = 16.0,
    this.fullWidth = false,
    this.isLink = false,
    this.labelColor,
    this.labelSize = 8.0,
    this.valueColor,
    this.valueSize = 13.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: fullWidth ? double.infinity : null,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.textFieldBgOf(context).withAlpha(100),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.borderOfBorder(context).withAlpha(40),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: (iconColor ?? Colors.blue).withAlpha(15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon!,
                size: iconSize,
                color: iconColor ?? Colors.blue,
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: labelSize,
                    fontWeight: FontWeight.w700,
                    color: labelColor ?? AppTheme.textSecondaryOf(context),
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: valueSize,
                    fontWeight: FontWeight.w600,
                    color: isLink
                        ? AppTheme.blue500
                        : (valueColor ?? AppTheme.textPrimaryOf(context)),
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
