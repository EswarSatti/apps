import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../theme/app_theme.dart';
import '../input/filter_commons.dart';

class DropdownUser {
  final String value;
  final String name;
  final String role;
  final String initials;
  final Color color;

  const DropdownUser({
    required this.value,
    required this.name,
    required this.role,
    required this.initials,
    required this.color,
  });
}

class SingleSelectUserDropdown extends StatefulWidget {
  final IconData? icon;
  final String? label;
  final FilterAccent accent;
  final List<DropdownUser> users;
  final DropdownUser? selected;
  final ValueChanged<DropdownUser?> onChanged;
  final String placeholder;
  final bool isRequired;

  const SingleSelectUserDropdown({
    super.key,
    this.icon,
    this.label,
    required this.accent,
    required this.users,
    required this.selected,
    required this.onChanged,
    this.placeholder = "Select user...",
    this.isRequired = false,
  });

  @override
  State<SingleSelectUserDropdown> createState() =>
      _SingleSelectUserDropdownState();
}

class _SingleSelectUserDropdownState extends State<SingleSelectUserDropdown> {
  bool _isOpen = false;
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  String _searchQuery = "";
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void didUpdateWidget(covariant SingleSelectUserDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_isOpen) {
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
    _searchController.dispose();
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
        _searchQuery = "";
        _searchController.clear();
      });
    }
  }

  void _openDropdown() {
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final position = renderBox.localToGlobal(Offset.zero);

    double estimatedHeight = widget.users.length * 48.0 + 8.0 + 48.0;
    estimatedHeight = estimatedHeight.clamp(0.0, 280.0);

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
                elevation: 6,
                borderRadius: BorderRadius.circular(12),
                color: AppTheme.cardOf(context),
                child: StatefulBuilder(
                  builder: (context, setOverlayState) {
                    final colors = FilterAccentColors.get(
                      widget.accent,
                      context,
                    );

                    final filteredUsers = _searchQuery.isNotEmpty
                        ? widget.users
                              .where(
                                (u) => u.name.toLowerCase().contains(
                                  _searchQuery.toLowerCase(),
                                ),
                              )
                              .toList()
                        : widget.users;

                    return Container(
                      width: size.width,
                      height: showUpwards ? estimatedHeight : null,
                      constraints: BoxConstraints(maxHeight: estimatedHeight),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.borderOf(context)),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Search field
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextField(
                              controller: _searchController,
                              autofocus: true,
                              style: const TextStyle(fontSize: 12),
                              decoration: InputDecoration(
                                hintText: 'Search users...',
                                hintStyle: TextStyle(
                                  color: AppTheme.textSecondaryOf(
                                    context,
                                  ).withAlpha(150),
                                  fontSize: 12,
                                ),
                                prefixIcon: Icon(
                                  LucideIcons.search,
                                  size: 14,
                                  color: AppTheme.textSecondaryOf(context),
                                ),
                                isDense: true,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 8,
                                ),
                                filled: true,
                                fillColor: AppTheme.borderOf(
                                  context,
                                ).withAlpha(35),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              onChanged: (val) {
                                setOverlayState(() {
                                  _searchQuery = val;
                                });
                              },
                            ),
                          ),
                          // List of users
                          Flexible(
                            child: ListView(
                              shrinkWrap: true,
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              children: filteredUsers.isEmpty
                                  ? [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 16,
                                        ),
                                        child: Center(
                                          child: Text(
                                            'No matches',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: AppTheme.textSecondaryOf(
                                                context,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ]
                                  : filteredUsers.map((user) {
                                      final isSel =
                                          widget.selected?.value == user.value;
                                      return InkWell(
                                        onTap: () {
                                          widget.onChanged(user);
                                          _closeDropdown();
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 8,
                                          ),
                                          child: Row(
                                            children: [
                                              CircleAvatar(
                                                backgroundColor: user.color,
                                                radius: 16,
                                                child: Text(
                                                  user.initials,
                                                  style: const TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Text(
                                                      user.name,
                                                      style: TextStyle(
                                                        fontSize: 12.5,
                                                        fontWeight: isSel
                                                            ? FontWeight.bold
                                                            : FontWeight.normal,
                                                        color: isSel
                                                            ? colors.textActive
                                                            : AppTheme.textPrimaryOf(
                                                                context,
                                                              ),
                                                      ),
                                                    ),
                                                    Text(
                                                      user.role,
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        color:
                                                            AppTheme.textSecondaryOf(
                                                              context,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              if (isSel)
                                                Icon(
                                                  LucideIcons.check,
                                                  size: 14,
                                                  color: colors.accent,
                                                ),
                                            ],
                                          ),
                                        ),
                                      );
                                    }).toList(),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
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
    final colors = FilterAccentColors.get(widget.accent, context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label with icon and required asterisk
        if (widget.label != null && widget.icon != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 6.0),
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: colors.iconBg,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Icon(widget.icon, size: 12, color: colors.iconColor),
                ),
                const SizedBox(width: 6),
                Text(
                  widget.label!.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: colors.iconColor,
                    letterSpacing: 0.5,
                  ),
                ),
                if (widget.isRequired)
                  const Padding(
                    padding: EdgeInsets.only(left: 3.0),
                    child: Text(
                      "*",
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ),

        CompositedTransformTarget(
          link: _layerLink,
          child: InkWell(
            onTap: _toggleDropdown,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: AppTheme.cardOf(context),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _isOpen ? colors.accent : AppTheme.borderOf(context),
                  width: _isOpen ? 2 : 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: widget.selected == null
                        ? Text(
                            widget.placeholder,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: AppTheme.textSecondaryOf(context),
                              fontWeight: FontWeight.w400,
                            ),
                          )
                        : Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: widget.selected!.color,
                                radius: 16,
                                child: Text(
                                  widget.selected!.initials,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      widget.selected!.name,
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.textPrimaryOf(context),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      widget.selected!.role,
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        color: AppTheme.textSecondaryOf(
                                          context,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                  ),
                  Icon(
                    _isOpen ? LucideIcons.chevronUp : LucideIcons.chevronDown,
                    size: 16,
                    color: AppTheme.textSecondaryOf(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
