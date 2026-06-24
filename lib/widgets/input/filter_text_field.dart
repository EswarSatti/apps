import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'filter_commons.dart';

class FilterTextField extends StatefulWidget {
  final IconData icon;
  final String label;
  final FilterAccent accent;
  final String hintText;
  final TextEditingController controller;

  const FilterTextField({
    super.key,
    required this.icon,
    required this.label,
    required this.accent,
    required this.hintText,
    required this.controller,
  });

  @override
  State<FilterTextField> createState() => _FilterTextFieldState();
}

class _FilterTextFieldState extends State<FilterTextField> {
  bool _hasFocus = false;

  @override
  Widget build(BuildContext context) {
    final colors = FilterAccentColors.get(widget.accent, context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FilterLabel(
          icon: widget.icon,
          label: widget.label,
          accent: widget.accent,
        ),
        Focus(
          onFocusChange: (hasFocus) {
            setState(() {
              _hasFocus = hasFocus;
            });
          },
          child: TextField(
            controller: widget.controller,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: TextStyle(
                color: Colors.grey.withAlpha(150),
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
              prefixIcon: Icon(
                widget.icon,
                size: 16,
                color: _hasFocus
                    ? colors.iconColor
                    : AppTheme.textSecondaryOf(context).withAlpha(180),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 12,
                horizontal: 12,
              ),
              filled: true,
              fillColor: AppTheme.cardOf(context),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppTheme.borderOf(context)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppTheme.borderOf(context)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: colors.accent, width: 2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
