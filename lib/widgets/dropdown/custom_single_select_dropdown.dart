import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../theme/app_theme.dart';

class CustomSingleSelectDropdown extends StatefulWidget {
  final List<String> items;
  final String? selectedValue;
  final ValueChanged<String?> onChanged;
  final String placeholder;
  final bool isGreen;
  final String? label;
  final IconData? labelIcon;
  final bool isRequired;

  const CustomSingleSelectDropdown({
    super.key,
    required this.items,
    required this.selectedValue,
    required this.onChanged,
    this.placeholder = "Select...",
    this.isGreen = false,
    this.label,
    this.labelIcon,
    this.isRequired = false,
  });

  @override
  State<CustomSingleSelectDropdown> createState() =>
      _CustomSingleSelectDropdownState();
}

class _CustomSingleSelectDropdownState
    extends State<CustomSingleSelectDropdown> {
  bool _isOpen = false;
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;

  @override
  void didUpdateWidget(covariant CustomSingleSelectDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_isOpen && _overlayEntry != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _isOpen && _overlayEntry != null) {
          _overlayEntry!.markNeedsBuild();
        }
      });
    }
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    super.dispose();
  }

  void _toggleDropdown() {
    if (_isOpen) {
      _closeDropdown();
    } else {
      _openDropdown();
    }
  }

  void _closeDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    if (mounted) {
      setState(() {
        _isOpen = false;
      });
    }
  }

  void _openDropdown() {
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final position = renderBox.localToGlobal(Offset.zero);

    double estimatedHeight = widget.items.length * 44.0 + 8.0;
    estimatedHeight = estimatedHeight.clamp(0.0, 240.0);

    final double spaceBelow =
        MediaQuery.of(context).size.height - position.dy - size.height;
    final bool showUpwards = spaceBelow < estimatedHeight + 16;

    final Offset offset = showUpwards
        ? Offset(0, -estimatedHeight - 4)
        : Offset(0, size.height + 4);

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Stack(
          children: [
            GestureDetector(
              onTap: _closeDropdown,
              behavior: HitTestBehavior.translucent,
              child: Container(),
            ),
            CompositedTransformFollower(
              link: _layerLink,
              showWhenUnlinked: false,
              offset: offset,
              child: Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(12),
                color: AppTheme.backgroundOf(context),
                child: Container(
                  width: size.width,
                  height: showUpwards ? estimatedHeight : null,
                  constraints: BoxConstraints(maxHeight: estimatedHeight),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.borderOf(context)),
                  ),
                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    children: widget.items.map((item) {
                      final isSel = widget.selectedValue == item;
                      return InkWell(
                        onTap: () {
                          widget.onChanged(item);
                          _closeDropdown();
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          color: isSel
                              ? (widget.isGreen
                                    ? const Color(0xFFE0F2F1)
                                    : AppTheme.borderOf(context).withAlpha(40))
                              : null,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  item,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: isSel
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: isSel && widget.isGreen
                                        ? const Color(0xFF00796B)
                                        : AppTheme.textPrimaryOf(context),
                                  ),
                                ),
                              ),
                              if (isSel)
                                Icon(
                                  LucideIcons.check,
                                  size: 14,
                                  color: widget.isGreen
                                      ? const Color(0xFF00796B)
                                      : AppTheme.primary,
                                ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
    setState(() {
      _isOpen = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color headerBgColor = AppTheme.backgroundOf(context).withAlpha(140);
    final Color headerTextColor = AppTheme.textPrimaryOf(context);
    final Color headerBorderColor = /* widget.isGreen
        ? const Color(0xFF35B09E)
        : */ AppTheme.borderOfBorder(
      context,
    ).withAlpha(60);

    return CompositedTransformTarget(
      link: _layerLink,
      child: InkWell(
        onTap: _toggleDropdown,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: headerBgColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: headerBorderColor, width: 1),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  widget.selectedValue ?? widget.placeholder,
                  style: TextStyle(
                    fontSize: 13,
                    color: headerTextColor,
                    fontWeight: widget.selectedValue == null
                        ? FontWeight.w400
                        : FontWeight.bold,
                  ),
                ),
              ),
              Icon(
                _isOpen ? LucideIcons.chevronUp : LucideIcons.chevronDown,
                size: 16,
                color: headerTextColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
