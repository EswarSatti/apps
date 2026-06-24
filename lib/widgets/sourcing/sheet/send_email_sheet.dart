import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../theme/app_theme.dart';

class SendEmailSheet extends StatefulWidget {
  final List<String> partnerIds;
  final List<String> partnerNames;

  const SendEmailSheet({
    super.key,
    required this.partnerIds,
    required this.partnerNames,
  });

  static void show(
    BuildContext context, {
    required List<String> partnerIds,
    required List<String> partnerNames,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          SendEmailSheet(partnerIds: partnerIds, partnerNames: partnerNames),
    );
  }

  @override
  State<SendEmailSheet> createState() => _SendEmailSheetState();
}

class PlaceholderCategory {
  final String id;
  final String label;
  final Color color;
  final Color bg;

  PlaceholderCategory(this.id, this.label, this.color, this.bg);
}

class PlaceholderItem {
  final String cat;
  final String label;
  final String token;

  PlaceholderItem(this.cat, this.label, this.token);
}

class AttachmentItem {
  final String name;
  final String size;

  AttachmentItem(this.name, this.size);
}

class _SendEmailSheetState extends State<SendEmailSheet> {
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  String _recipientSearchQuery = "";
  final List<AttachmentItem> _attachments = [];
  FocusNode? _subjectFocus;
  FocusNode? _messageFocus;
  String _activeField = "message"; // "subject" or "message"

  final List<PlaceholderCategory> _phCats = [
    PlaceholderCategory(
      "partner",
      "Partner",
      Colors.blue,
      const Color(0xFFEFF6FF),
    ),
    PlaceholderCategory(
      "project",
      "Project",
      Colors.purple,
      const Color(0xFFF5F3FF),
    ),
    PlaceholderCategory(
      "commission",
      "Commission",
      Colors.green,
      const Color(0xFFECFDF5),
    ),
    PlaceholderCategory(
      "performance",
      "Performance",
      Colors.amber,
      const Color(0xFFFFFBEB),
    ),
    PlaceholderCategory(
      "sender",
      "Sender",
      Colors.pink,
      const Color(0xFFFFF1F2),
    ),
    PlaceholderCategory(
      "datetime",
      "Date / Time",
      Colors.cyan,
      const Color(0xFFECFEFF),
    ),
  ];

  final List<PlaceholderItem> _placeholders = [
    PlaceholderItem("partner", "Full Name", "{{name}}"),
    PlaceholderItem("partner", "Phone", "{{phone}}"),
    PlaceholderItem("partner", "Email", "{{email}}"),
    PlaceholderItem("partner", "RERA ID", "{{rera_id}}"),
    PlaceholderItem("project", "Project Name", "{{project}}"),
    PlaceholderItem("project", "Price", "{{price}}"),
    PlaceholderItem("commission", "Commission Rate", "{{commission_rate}}"),
    PlaceholderItem("performance", "Site Visits", "{{site_visits}}"),
    PlaceholderItem("sender", "My Name", "{{sender_name}}"),
    PlaceholderItem("datetime", "Today's Date", "{{today}}"),
  ];

  @override
  void initState() {
    super.initState();
    _subjectFocus = FocusNode();
    _messageFocus = FocusNode();

    _subjectFocus!.addListener(() {
      if (_subjectFocus!.hasFocus) _activeField = "subject";
    });
    _messageFocus!.addListener(() {
      if (_messageFocus!.hasFocus) _activeField = "message";
    });
  }

  @override
  void dispose() {
    _subjectController.dispose();
    _messageController.dispose();
    _subjectFocus!.dispose();
    _messageFocus!.dispose();
    super.dispose();
  }

  void _insertToken(String token) {
    if (_activeField == "subject") {
      final text = _subjectController.text;
      final sel = _subjectController.selection;
      if (sel.isValid) {
        final next = text.replaceRange(sel.start, sel.end, token);
        _subjectController.text = next;
        _subjectController.selection = TextSelection.collapsed(
          offset: sel.start + token.length,
        );
      } else {
        _subjectController.text = text + token;
      }
    } else {
      final text = _messageController.text;
      final sel = _messageController.selection;
      if (sel.isValid) {
        final next = text.replaceRange(sel.start, sel.end, token);
        _messageController.text = next;
        _messageController.selection = TextSelection.collapsed(
          offset: sel.start + token.length,
        );
      } else {
        _messageController.text = text + token;
      }
    }
    setState(() {});
  }

  void _simulateAddAttachment() {
    setState(() {
      _attachments.add(
        AttachmentItem(
          "Project_Brochure_${_attachments.length + 1}.pdf",
          "2.4 MB",
        ),
      );
    });
  }

  void _showPlaceholderPicker() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) {
          final isDarkModal = AppTheme.isDark(context);
          return Container(
            height: MediaQuery.of(context).size.height * 0.7,
            decoration: BoxDecoration(
              color: AppTheme.cardOf(context),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Modal Header
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.orange, Colors.amber],
                    ),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(LucideIcons.sparkles, color: Colors.white),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          "Insert Placeholder into ${_activeField == 'subject' ? 'Subject' : 'Message'}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          LucideIcons.x,
                          color: Colors.white,
                          size: 18,
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
                // Placeholders Grid
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _phCats.length,
                    itemBuilder: (context, catIdx) {
                      final cat = _phCats[catIdx];
                      final catItems = _placeholders
                          .where((p) => p.cat == cat.id)
                          .toList();
                      if (catItems.isEmpty) return const SizedBox.shrink();

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 6,
                                height: 16,
                                decoration: BoxDecoration(
                                  color: cat.color,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                cat.label,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 8,
                                  mainAxisSpacing: 8,
                                  childAspectRatio: 2.8,
                                ),
                            itemCount: catItems.length,
                            itemBuilder: (context, itemIdx) {
                              final p = catItems[itemIdx];
                              return InkWell(
                                onTap: () {
                                  _insertToken(p.token);
                                  Navigator.of(context).pop();
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: cat.bg.withAlpha(
                                      isDarkModal ? 20 : 180,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: cat.color.withAlpha(50),
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        p.label,
                                        style: TextStyle(
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.bold,
                                          color: cat.color,
                                        ),
                                      ),
                                      Text(
                                        p.token,
                                        style: const TextStyle(
                                          fontSize: 9,
                                          color: Colors.grey,
                                          fontFamily: "monospace",
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 16),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final isDark = AppTheme.isDark(context);

    final filteredNames = widget.partnerNames
        .where(
          (n) => n.toLowerCase().contains(_recipientSearchQuery.toLowerCase()),
        )
        .toList();

    final isValid =
        _subjectController.text.trim().isNotEmpty &&
        _messageController.text.trim().isNotEmpty;

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.94,
      ),
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF3B82F6),
                  Color(0xFF4F46E5),
                ], // blue to indigo
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(50),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    LucideIcons.mail,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Send Email",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "${widget.partnerIds.length} recipients selected",
                        style: TextStyle(
                          color: Colors.white.withAlpha(200),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(LucideIcons.x, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),

          // Body
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Recipients Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            LucideIcons.users,
                            size: 14,
                            color: Color(0xFF3B82F6),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Recipients",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimaryOf(context),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF6FF),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFBFDBFE)),
                        ),
                        child: Text(
                          "${widget.partnerIds.length} selected",
                          style: const TextStyle(
                            fontSize: 10,
                            color: Color(0xFF1D4ED8),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFCBD5E1)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        TextField(
                          onChanged: (val) =>
                              setState(() => _recipientSearchQuery = val),
                          decoration: const InputDecoration(
                            prefixIcon: Icon(LucideIcons.search, size: 14),
                            hintText: "Search recipients...",
                            hintStyle: TextStyle(fontSize: 11),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(vertical: 8),
                          ),
                          style: const TextStyle(fontSize: 11),
                        ),
                        const Divider(height: 1, color: Color(0xFFCBD5E1)),
                        Container(
                          constraints: const BoxConstraints(maxHeight: 90),
                          padding: const EdgeInsets.all(8),
                          width: double.infinity,
                          child: SingleChildScrollView(
                            child: Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: filteredNames.map((name) {
                                final initials = name
                                    .split(" ")
                                    .map((s) => s.isNotEmpty ? s[0] : "")
                                    .take(2)
                                    .join("")
                                    .toUpperCase();
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEFF6FF),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: const Color(0xFFBFDBFE),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        width: 16,
                                        height: 16,
                                        decoration: const BoxDecoration(
                                          color: Colors.blue,
                                          shape: BoxShape.circle,
                                        ),
                                        alignment: Alignment.center,
                                        child: Text(
                                          initials,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 8,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 10,
                                          color: Color(0xFF1E40AF),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Row(
                    children: [
                      Icon(
                        LucideIcons.shieldCheck,
                        size: 12,
                        color: Colors.green,
                      ),
                      SizedBox(width: 4),
                      Text(
                        "Each recipient receives an individual email",
                        style: TextStyle(fontSize: 9.5, color: Colors.grey),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Subject
                  Row(
                    children: [
                      const Icon(
                        LucideIcons.fileText,
                        size: 14,
                        color: Color(0xFF8B5CF6),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "Subject",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimaryOf(context),
                        ),
                      ),
                      const Text(
                        " *",
                        style: TextStyle(color: Colors.red, fontSize: 11),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _subjectController,
                    focusNode: _subjectFocus,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText: "Enter email subject...",
                      hintStyle: TextStyle(fontSize: 12),
                      border: OutlineInputBorder(),
                    ),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Browse Placeholders trigger
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            LucideIcons.sparkles,
                            size: 14,
                            color: Color(0xFFF59E0B),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Placeholders",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimaryOf(context),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "Insert into ${_activeField == 'subject' ? 'Subject' : 'Message'}",
                        style: const TextStyle(
                          fontSize: 9.5,
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  InkWell(
                    onTap: _showPlaceholderPicker,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7).withAlpha(100),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFFDE68A)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: const Color(0xFFFDE68A),
                                  ),
                                ),
                                child: const Icon(
                                  LucideIcons.sparkles,
                                  size: 14,
                                  color: Colors.orange,
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Browse placeholders",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "55+ dynamic fields available",
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Icon(
                            LucideIcons.chevronRight,
                            size: 16,
                            color: Colors.orange,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Attachments
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            LucideIcons.paperclip,
                            size: 14,
                            color: Color(0xFFEF4444),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Attachments",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimaryOf(context),
                            ),
                          ),
                        ],
                      ),
                      if (_attachments.isNotEmpty)
                        Text(
                          "(${_attachments.length})",
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  OutlinedButton.icon(
                    onPressed: _simulateAddAttachment,
                    icon: const Icon(
                      LucideIcons.paperclip,
                      size: 13,
                      color: Colors.red,
                    ),
                    label: const Text("Tap to attach files"),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.textPrimaryOf(context),
                      side: const BorderSide(
                        color: Color(0xFFCBD5E1),
                        style: BorderStyle.solid,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  if (_attachments.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Column(
                      children: _attachments.map((item) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 4),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF1F2),
                            border: Border.all(color: const Color(0xFFFECDD3)),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 26,
                                height: 26,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Icon(
                                  LucideIcons.paperclip,
                                  size: 12,
                                  color: Colors.red,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      item.size,
                                      style: const TextStyle(
                                        fontSize: 9,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  LucideIcons.x,
                                  size: 14,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  setState(() => _attachments.remove(item));
                                },
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],

                  const SizedBox(height: 16),

                  // Message body
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            LucideIcons.edit,
                            size: 14,
                            color: Color(0xFF0EA5E9),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Message",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimaryOf(context),
                            ),
                          ),
                          const Text(
                            " *",
                            style: TextStyle(color: Colors.red, fontSize: 11),
                          ),
                        ],
                      ),
                      Text(
                        "${_messageController.text.length} chars",
                        style: const TextStyle(
                          fontSize: 9.5,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _messageController,
                    focusNode: _messageFocus,
                    maxLines: 6,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText: "Compose your email message here...",
                      hintStyle: TextStyle(fontSize: 12),
                      border: OutlineInputBorder(),
                    ),
                    style: const TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),
          ),

          // Footer
          Container(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 12,
              bottom: bottomPadding > 0 ? bottomPadding + 8 : 16,
            ),
            decoration: BoxDecoration(
              color: isDark
                  ? AppTheme.darkSurface.withAlpha(230)
                  : AppTheme.cardOf(context).withAlpha(248),
              border: Border(
                top: BorderSide(
                  color: AppTheme.borderOf(
                    context,
                  ).withAlpha(isDark ? 200 : 230),
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                        color: AppTheme.textPrimaryOf(context),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: !isValid
                        ? null
                        : () {
                            Navigator.of(context).pop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "Email sent to ${widget.partnerIds.length} partners successfully!",
                                ),
                              ),
                            );
                          },
                    icon: const Icon(LucideIcons.send, size: 10),
                    label: const Text(
                      "Send Email",
                      style: TextStyle(fontSize: 10),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[600],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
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
