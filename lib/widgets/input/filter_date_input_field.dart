import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../theme/app_theme.dart';
import 'filter_commons.dart';

class FilterDateInputField extends StatelessWidget {
  final IconData icon;
  final String label;
  final FilterAccent accent;
  final String value;
  final ValueChanged<String> onChange;

  const FilterDateInputField({
    super.key,
    required this.icon,
    required this.label,
    required this.accent,
    required this.value,
    required this.onChange,
  });

  Future<void> _selectDate(BuildContext context) async {
    final initialDate = DateTime.tryParse(value) ?? DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      final formatted =
          "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      onChange(formatted);
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayText = value.isEmpty ? "dd/mm/yyyy" : value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FilterLabel(icon: icon, label: label, accent: accent),
        InkWell(
          onTap: () => _selectDate(context),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppTheme.cardOf(context),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.borderOf(context)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  displayText,
                  style: TextStyle(
                    fontSize: 13,
                    color: value.isEmpty
                        ? AppTheme.textSecondaryOf(context)
                        : AppTheme.textPrimaryOf(context),
                    fontWeight: value.isEmpty
                        ? FontWeight.w400
                        : FontWeight.w600,
                  ),
                ),
                Icon(
                  LucideIcons.calendar,
                  size: 16,
                  color: AppTheme.textSecondaryOf(context),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
