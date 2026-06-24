import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../theme/app_theme.dart';

class SendWhatsAppSheet extends StatefulWidget {
  final List<String> partnerIds;
  final List<String> partnerNames;

  const SendWhatsAppSheet({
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
          SendWhatsAppSheet(partnerIds: partnerIds, partnerNames: partnerNames),
    );
  }

  @override
  State<SendWhatsAppSheet> createState() => _SendWhatsAppSheetState();
}

class WATemplateModel {
  final String id;
  final String category;
  final Color catBg;
  final Color catText;
  final String name;
  final String body;
  final List<String> vars;

  WATemplateModel(
    this.id,
    this.category,
    this.catBg,
    this.catText,
    this.name,
    this.body,
    this.vars,
  );
}

class _SendWhatsAppSheetState extends State<SendWhatsAppSheet> {
  late WATemplateModel _selectedTemplate;
  final Map<String, String> _variableValues = {};
  String _recipientSearchQuery = "";
  bool _isScheduled = false;
  DateTime? _scheduledDate;
  TimeOfDay? _scheduledTime;

  final List<WATemplateModel> _templates = [
    WATemplateModel(
      "welcome",
      "Onboarding",
      const Color(0xFFD1FAE5),
      const Color(0xFF047857),
      "Welcome Message",
      "Hello {{name}}, Welcome to our Channel Partner Program! We're excited to have you on board. Your partner ID is {{partner_id}}.",
      ["name", "partner_id"],
    ),
    WATemplateModel(
      "commission",
      "Finance",
      const Color(0xFFF3E8FF),
      const Color(0xFF6B21A8),
      "Commission Update",
      "Hi {{name}}, Your commission of ₹{{amount}} for {{month}} has been processed. Check your dashboard for details.",
      ["name", "amount", "month"],
    ),
    WATemplateModel(
      "meeting",
      "Sales",
      const Color(0xFFDBEAFE),
      const Color(0xFF1E40AF),
      "Meeting Reminder",
      "Hi {{name}}, This is a reminder for your meeting at {{location}} on {{date}} at {{time}}. See you there!",
      ["name", "location", "date", "time"],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedTemplate = _templates.first;
    _initializeVars();
  }

  void _initializeVars() {
    _variableValues.clear();
    for (final v in _selectedTemplate.vars) {
      if (v == "name") {
        _variableValues[v] = widget.partnerNames.isNotEmpty
            ? widget.partnerNames.first
            : "";
      } else {
        _variableValues[v] = "";
      }
    }
  }

  String _getRenderedMessage() {
    String msg = _selectedTemplate.body;
    for (final v in _selectedTemplate.vars) {
      final value = _variableValues[v] ?? "";
      msg = msg.replaceAll("{{$v}}", value.isNotEmpty ? value : "[$v]");
    }
    return msg;
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _scheduledDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (picked != null) {
      setState(() => _scheduledDate = picked);
    }
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _scheduledTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() => _scheduledTime = picked);
    }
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
                  Color(0xFF10B981),
                  Color(0xFF059669),
                ], // emerald to green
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
                    LucideIcons.messageSquare,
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
                        "Send WhatsApp",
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
                  // Info Pill Banner
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD1FAE5).withAlpha(120),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFA7F3D0)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: Colors.green[600],
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Icon(
                            LucideIcons.info,
                            color: Colors.white,
                            size: 14,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Sent via approved templates only.",
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF065F46),
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                "⚡ 95%+ open rate within minutes",
                                style: TextStyle(
                                  fontSize: 10.5,
                                  color: Color(0xFF047857),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            LucideIcons.users,
                            size: 14,
                            color: Color(0xFF10B981),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Recipients",
                            style: TextStyle(
                              fontSize: 12,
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
                          color: const Color(0xFFD1FAE5),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFA7F3D0)),
                        ),
                        child: Text(
                          "${widget.partnerIds.length} selected",
                          style: const TextStyle(
                            fontSize: 10,
                            color: Color(0xFF047857),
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
                          constraints: const BoxConstraints(maxHeight: 70),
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
                                    color: const Color(0xFFD1FAE5),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: const Color(0xFFA7F3D0),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        width: 16,
                                        height: 16,
                                        decoration: const BoxDecoration(
                                          color: Colors.green,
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
                                          color: Color(0xFF065F46),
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

                  const SizedBox(height: 16),

                  // Template Select
                  Row(
                    children: [
                      const Icon(
                        LucideIcons.fileText,
                        size: 14,
                        color: Color(0xFF6366F1),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "Template *",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimaryOf(context),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<WATemplateModel>(
                    isExpanded: true,
                    value: _selectedTemplate,
                    style: TextStyle(
                      color: AppTheme.textPrimaryOf(context),
                      fontSize: 12,
                    ),
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      border: OutlineInputBorder(),
                    ),
                    items: _templates.map((t) {
                      return DropdownMenuItem<WATemplateModel>(
                        value: t,
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: t.catBg,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                t.category,
                                style: TextStyle(
                                  color: t.catText,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                t.name,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() {
                          _selectedTemplate = val;
                          _initializeVars();
                        });
                      }
                    },
                  ),

                  const SizedBox(height: 16),

                  // Variable Values Inputs
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            LucideIcons.sliders,
                            size: 14,
                            color: Color(0xFF8B5CF6),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Variable Values",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimaryOf(context),
                            ),
                          ),
                        ],
                      ),
                      if (_selectedTemplate.vars.isNotEmpty)
                        Text(
                          "${_selectedTemplate.vars.length} fields",
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(
                        0xFFF5F3FF,
                      ).withAlpha(isDark ? 20 : 180),
                      border: Border.all(color: const Color(0xFFDDD6FE)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: _selectedTemplate.vars.map((vkey) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              Container(
                                width: 84,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                    color: const Color(0xFFDDD6FE),
                                  ),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  "{{$vkey}}",
                                  style: const TextStyle(
                                    fontFamily: "monospace",
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF6D28D9),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: SizedBox(
                                  height: 36,
                                  child: TextField(
                                    onChanged: (val) {
                                      setState(() {
                                        _variableValues[vkey] = val;
                                      });
                                    },
                                    controller:
                                        TextEditingController(
                                            text: _variableValues[vkey],
                                          )
                                          ..selection = TextSelection.collapsed(
                                            offset:
                                                (_variableValues[vkey] ?? "")
                                                    .length,
                                          ),
                                    decoration: const InputDecoration(
                                      hintText: "Enter value...",
                                      hintStyle: TextStyle(fontSize: 11),
                                      contentPadding: EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 8,
                                      ),
                                      border: OutlineInputBorder(),
                                    ),
                                    style: const TextStyle(fontSize: 11),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // WhatsApp UI Chat Preview Card
                  Row(
                    children: [
                      const Icon(
                        LucideIcons.messageSquare,
                        size: 14,
                        color: Color(0xFF0EA5E9),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "Message Preview",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimaryOf(context),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFA7F3D0)),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // WhatsApp Chat Header
                        Container(
                          color: const Color(0xFF075E54),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: const BoxDecoration(
                                  color: Colors.white24,
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  widget.partnerNames.isNotEmpty
                                      ? widget.partnerNames.first[0]
                                            .toUpperCase()
                                      : "R",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.partnerNames.isNotEmpty
                                          ? widget.partnerNames.first
                                          : "Recipient",
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const Text(
                                      "online",
                                      style: TextStyle(
                                        color: Color(0xFF128C7E),
                                        fontSize: 9,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Chat Background and Bubble
                        Container(
                          padding: const EdgeInsets.all(12),
                          color: const Color(0xFFECE5DD),
                          constraints: const BoxConstraints(minHeight: 120),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: FractionallySizedBox(
                              widthFactor: 0.8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFDCF8C6),
                                  borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(8),
                                    bottomLeft: Radius.circular(8),
                                    bottomRight: Radius.circular(8),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withAlpha(20),
                                      blurRadius: 2,
                                      offset: const Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _getRenderedMessage(),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.black87,
                                        height: 1.3,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    const Align(
                                      alignment: Alignment.centerRight,
                                      child: Text(
                                        "now ✓✓",
                                        style: TextStyle(
                                          color: Colors.black45,
                                          fontSize: 8,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Scheduling option
                  InkWell(
                    onTap: () => setState(() => _isScheduled = !_isScheduled),
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _isScheduled
                            ? const Color(0xFFFFFBEB)
                            : (isDark
                                  ? Colors.grey[900]
                                  : const Color(0xFFF8FAFC)),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: _isScheduled
                              ? const Color(0xFFFDE68A)
                              : (isDark
                                    ? Colors.grey[800]!
                                    : const Color(0xFFE2E8F0)),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: _isScheduled ? Colors.amber : Colors.grey,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              LucideIcons.clock,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Scheduling",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  _isScheduled
                                      ? (_scheduledDate != null &&
                                                _scheduledTime != null
                                            ? "${_scheduledDate!.day}/${_scheduledDate!.month} at ${_scheduledTime!.format(context)}"
                                            : "Pick date and time below")
                                      : "Send immediately",
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: _isScheduled,
                            onChanged: (v) => setState(() => _isScheduled = v),
                            activeColor: Colors.amber,
                          ),
                        ],
                      ),
                    ),
                  ),

                  if (_isScheduled) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _selectDate,
                            icon: const Icon(LucideIcons.calendar, size: 12),
                            label: Text(
                              _scheduledDate == null
                                  ? "Date"
                                  : "${_scheduledDate!.day}/${_scheduledDate!.month}",
                            ),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _selectTime,
                            icon: const Icon(LucideIcons.clock, size: 12),
                            label: Text(
                              _scheduledTime == null
                                  ? "Time"
                                  : _scheduledTime!.format(context),
                            ),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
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
                    onPressed: () {
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            _isScheduled
                                ? "WhatsApp scheduled successfully!"
                                : "WhatsApp sent successfully!",
                          ),
                        ),
                      );
                    },
                    icon: const Icon(LucideIcons.send, size: 10),
                    label: const Text(
                      "Send WhatsApp",
                      style: TextStyle(fontSize: 10),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[600],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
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
