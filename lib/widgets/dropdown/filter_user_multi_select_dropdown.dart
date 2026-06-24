import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../theme/app_theme.dart';
import '../input/filter_commons.dart';

class FilterUserMultiSelectDropdown extends StatefulWidget {
  final IconData icon;
  final String label;
  final FilterAccent accent;
  final List<FilterUser> users;
  final List<String> selected;
  final ValueChanged<List<String>> onChange;
  final String placeholder;

  const FilterUserMultiSelectDropdown({
    super.key,
    required this.icon,
    required this.label,
    required this.accent,
    required this.users,
    required this.selected,
    required this.onChange,
    this.placeholder = "Select users...",
  });

  @override
  State<FilterUserMultiSelectDropdown> createState() =>
      _FilterUserMultiSelectDropdownState();
}

class _FilterUserMultiSelectDropdownState
    extends State<FilterUserMultiSelectDropdown> {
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
  void didUpdateWidget(covariant FilterUserMultiSelectDropdown oldWidget) {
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

    double estimatedHeight = widget.users.length * 44.0 + 8.0 + 48.0;
    if (widget.selected.isNotEmpty) estimatedHeight += 32.0;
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
                elevation: 4,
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
                          Flexible(
                            child: Container(
                              constraints: BoxConstraints(
                                maxHeight:
                                    estimatedHeight -
                                    48.0 -
                                    (widget.selected.isNotEmpty ? 32.0 : 0.0) -
                                    8.0,
                              ),
                              child: ListView(
                                shrinkWrap: true,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4,
                                ),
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
                                        final isSel = widget.selected.contains(
                                          user.name,
                                        );
                                        return InkWell(
                                          onTap: () {
                                            final next = List<String>.from(
                                              widget.selected,
                                            );
                                            if (isSel) {
                                              next.remove(user.name);
                                            } else {
                                              next.add(user.name);
                                            }
                                            widget.onChange(next);
                                            setOverlayState(() {});
                                            setState(() {});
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
                                                  radius: 14,
                                                  child: Text(
                                                    user.initials,
                                                    style: const TextStyle(
                                                      fontSize: 9,
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 8),
                                                Expanded(
                                                  child: Text(
                                                    user.name,
                                                    style: TextStyle(
                                                      fontSize: 13,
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
                                                ),
                                                Container(
                                                  width: 18,
                                                  height: 18,
                                                  decoration: BoxDecoration(
                                                    color: isSel
                                                        ? colors.accent
                                                        : Colors.transparent,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          4,
                                                        ),
                                                    border: Border.all(
                                                      color: isSel
                                                          ? Colors.transparent
                                                          : AppTheme.borderOf(
                                                              context,
                                                            ),
                                                    ),
                                                  ),
                                                  child: isSel
                                                      ? const Icon(
                                                          LucideIcons.check,
                                                          size: 12,
                                                          color: Colors.white,
                                                        )
                                                      : null,
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }).toList(),
                              ),
                            ),
                          ),
                          if (widget.selected.isNotEmpty)
                            Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  top: BorderSide(
                                    color: AppTheme.borderOf(context),
                                  ),
                                ),
                                color: AppTheme.borderOf(context).withAlpha(15),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${widget.selected.length} selected',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.textSecondaryOf(context),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      widget.onChange([]);
                                      setOverlayState(() {});
                                      setState(() {});
                                    },
                                    style: TextButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    child: Text(
                                      'Clear',
                                      style: TextStyle(
                                        color: colors.iconColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ],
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
    final summary = widget.selected.isEmpty
        ? widget.placeholder
        : widget.selected.length == 1
        ? widget.selected.first
        : '${widget.selected.length} users';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FilterLabel(
          icon: widget.icon,
          label: widget.label,
          accent: widget.accent,
          count: widget.selected.length,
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
                  color: _isOpen
                      ? FilterAccentColors.get(widget.accent, context).accent
                      : AppTheme.borderOf(context),
                  width: _isOpen ? 2 : 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        if (widget.selected.isNotEmpty) ...[
                          Row(
                            children: widget.selected.take(3).map((n) {
                              final u = widget.users.firstWhere(
                                (usr) => usr.name == n,
                                orElse: () => FilterUser(
                                  name: n,
                                  initials: "",
                                  color: Colors.grey,
                                ),
                              );
                              return Padding(
                                padding: const EdgeInsets.only(right: 4.0),
                                child: CircleAvatar(
                                  radius: 9,
                                  backgroundColor: u.color,
                                  child: Text(
                                    u.initials,
                                    style: const TextStyle(
                                      fontSize: 6,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                          const SizedBox(width: 6),
                        ],
                        Expanded(
                          child: Text(
                            summary,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              color: widget.selected.isEmpty
                                  ? AppTheme.textSecondaryOf(context)
                                  : AppTheme.textPrimaryOf(context),
                              fontWeight: widget.selected.isEmpty
                                  ? FontWeight.w400
                                  : FontWeight.w600,
                            ),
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
