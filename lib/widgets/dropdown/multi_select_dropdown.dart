import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../theme/app_theme.dart';

class MultiSelectDropdown extends StatefulWidget {
  final List<String> options;
  final List<String> selected;
  final ValueChanged<List<String>> onChange;
  final String placeholder;
  final Color activeColor;
  final String selectedLabel;

  const MultiSelectDropdown({
    super.key,
    required this.options,
    required this.selected,
    required this.onChange,
    this.placeholder = 'Select options...',
    this.activeColor = AppTheme.rose500,
    this.selectedLabel = 'selected',
  });

  @override
  State<MultiSelectDropdown> createState() => _MultiSelectDropdownState();
}

class _MultiSelectDropdownState extends State<MultiSelectDropdown> {
  bool _isOpen = false;

  void _toggleOption(String option) {
    final updated = List<String>.from(widget.selected);
    if (updated.contains(option)) {
      updated.remove(option);
    } else {
      updated.add(option);
    }
    widget.onChange(updated);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => setState(() => _isOpen = !_isOpen),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppTheme.textFieldBgOf(context),

              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.borderOfBorder(context).withAlpha(100),
              ),
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Expanded(
                  child: Text(
                    widget.selected.isEmpty
                        ? widget.placeholder
                        : '${widget.selected.length} ${widget.selectedLabel}',
                    style: TextStyle(
                      color: widget.selected.isEmpty
                          ? AppTheme.textSecondaryOf(context).withAlpha(100)
                          : AppTheme.textPrimaryOf(context),
                      fontSize: 14,
                    ),
                  ),
                ),
                Icon(
                  _isOpen ? LucideIcons.chevronUp : LucideIcons.chevronDown,
                  size: 18,
                  color: AppTheme.textSecondaryOf(context),
                ),
              ],
            ),
          ),
        ),
        if (_isOpen) ...[
          const SizedBox(height: 8),
          Container(
            constraints: const BoxConstraints(maxHeight: 200),
            decoration: BoxDecoration(
              color: AppTheme.cardOf(context),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.borderOfBorder(context).withAlpha(10),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(10),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: widget.options.length,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                color: AppTheme.borderOf(context).withAlpha(10),
              ),
              itemBuilder: (context, index) {
                final option = widget.options[index];
                final isSelected = widget.selected.contains(option);
                return InkWell(
                  onTap: () => _toggleOption(option),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? widget.activeColor
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: isSelected
                                  ? widget.activeColor
                                  : AppTheme.borderOfBorder(
                                      context,
                                    ).withAlpha(100),
                            ),
                          ),
                          child: isSelected
                              ? const Icon(
                                  LucideIcons.check,
                                  size: 12,
                                  color: Colors.white,
                                )
                              : null,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            option,
                            style: TextStyle(
                              fontSize: 14,
                              color: isSelected
                                  ? widget.activeColor
                                  : AppTheme.textPrimaryOf(context),
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}
