// ignore_for_file: unused_element
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../theme/app_theme.dart';
import '../../../utils/common_ui.dart';

// ── Partner Activities Model ──
class PartnerActivity {
  final String id;
  final String type; // task, call_out, call_in, sms, email, meeting, lead_added
  final String title;
  final String? taskKind;
  String? taskStatus; // upcoming, overdue, completed
  final String? description;
  final String by;
  final DateTime date;
  final int? durationSec;

  PartnerActivity({
    required this.id,
    required this.type,
    required this.title,
    this.taskKind,
    this.taskStatus,
    this.description,
    required this.by,
    required this.date,
    this.durationSec,
  });
}

// ── Partner Activities Tab Widget ──
class PartnerActivitiesTabWidget extends StatefulWidget {
  final String partnerName;

  const PartnerActivitiesTabWidget({super.key, required this.partnerName});

  @override
  State<PartnerActivitiesTabWidget> createState() =>
      _PartnerActivitiesTabWidgetState();
}

class _PartnerActivitiesTabWidgetState
    extends State<PartnerActivitiesTabWidget> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _activityFilter =
      'all'; // all, sms, email, call_out, meeting, lead_added
  String _timeFilter = 'all'; // all, today, week, month, quarter
  bool _showFilters = true;

  late List<PartnerActivity> _activities;

  @override
  void initState() {
    super.initState();
    _activities = [
      PartnerActivity(
        id: "t1",
        type: "task",
        title: "Negotiate revised commission slab",
        taskKind: "Meeting",
        taskStatus: "upcoming",
        description:
            "Discuss the new tiered payout proposal for Q3 onboardings.",
        by: "Vikram Singh",
        date: DateTime.parse("2026-06-14T14:30:00"),
      ),
      PartnerActivity(
        id: "t2",
        type: "task",
        title: "Send pending RERA certificate",
        taskKind: "Document Collection",
        taskStatus: "overdue",
        description: "Partner has not received the RERA certificate copy yet.",
        by: "Neha Kapoor",
        date: DateTime.parse("2026-06-06T12:00:00"),
      ),
      PartnerActivity(
        id: "t3",
        type: "task",
        title: "Share new project brochure",
        taskKind: "Email",
        taskStatus: "upcoming",
        description:
            "Send the latest Skyline Residency brochure with revised price list.",
        by: "Priya Sharma",
        date: DateTime.parse("2026-06-11T11:00:00"),
      ),
      PartnerActivity(
        id: "t4",
        type: "task",
        title: "Follow-up call for site visit confirmation",
        taskKind: "Call",
        taskStatus: "overdue",
        description:
            "Confirm the proposed Saturday slot for the client site visit.",
        by: "Rahul Mehta",
        date: DateTime.parse("2026-06-08T15:30:00"),
      ),
      PartnerActivity(
        id: "t5",
        type: "task",
        title: "Collect KYC documents",
        taskKind: "Document Collection",
        taskStatus: "completed",
        description: "PAN, Aadhaar and address proof received via WhatsApp.",
        by: "Anjali Iyer",
        date: DateTime.parse("2026-06-04T10:00:00"),
      ),
      PartnerActivity(
        id: "c1",
        type: "call_out",
        title: "Outbound Call : Performance Discussion",
        description: "Discussed Q3 closures and pending leads pipeline",
        by: "Neelam Owhal",
        date: DateTime.parse("2025-07-28T16:33:00"),
        durationSec: 240,
      ),
      PartnerActivity(
        id: "c2",
        type: "call_in",
        title: "Inbound Call : Commission Query",
        description:
            "Partner called to clarify Q3 commission slabs and payout date",
        by: "Neelam Owhal",
        date: DateTime.parse("2025-07-28T16:34:00"),
        durationSec: 360,
      ),
      PartnerActivity(
        id: "s1",
        type: "sms",
        title: "SMS Sent : Brochure Link",
        description: "Sent project brochure link via SMS",
        by: "Priya Sharma",
        date: DateTime.parse("2025-07-20T10:15:00"),
      ),
      PartnerActivity(
        id: "e1",
        type: "email",
        title: "Email Sent : Price Revision",
        description: "Shared revised price list for Skyline Residency",
        by: "Amit Kumar",
        date: DateTime.parse("2025-07-18T09:45:00"),
      ),
      PartnerActivity(
        id: "l1",
        type: "lead_added",
        title: "Lead Added : Anita Desai",
        description: "New 2BHK enquiry — Skyline Residency",
        by: "Ramesh Verma",
        date: DateTime.parse("2025-07-12T11:20:00"),
      ),
    ];
  }

  void _markAsComplete(String id) {
    setState(() {
      for (var a in _activities) {
        if (a.id == id) {
          a.taskStatus = 'completed';
        }
      }
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Task marked as complete')));
  }

  void _addNewTask({
    required String title,
    required String kind,
    required String description,
    required DateTime date,
  }) {
    setState(() {
      _activities.insert(
        0,
        PartnerActivity(
          id: 'new_${DateTime.now().millisecondsSinceEpoch}',
          type: 'task',
          title: title,
          taskKind: kind,
          taskStatus: 'upcoming',
          description: description.isNotEmpty ? description : null,
          by: 'Sourcing Executive',
          date: date,
        ),
      );
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Task added successfully')));
  }

  void _showAddTaskSheet() {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    String category = '';
    String selectedKind = 'Meeting';
    String selectedOwner = 'Faizan Jaizb';
    String selectedOrganiser = 'Sanjeev Thadani';
    DateTime selectedDate = DateTime.now().add(const Duration(days: 1));
    DateTime endDate = DateTime.now().add(const Duration(days: 1, hours: 1));
    String reminder = '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.cardOf(context),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final textSecondary = AppTheme.textSecondaryOf(context);
            final cardColor = AppTheme.cardOf(context);

            final List<Map<String, dynamic>> categoriesList = [
              {
                'id': 'perf',
                'label': 'Performance Review',
                'desc': 'Review last month conversions, leads & bookings',
                'icon': LucideIcons.trendingUp,
                'colors': [const Color(0xFF10B981), const Color(0xFF14B8A6)],
              },
              {
                'id': 'leads',
                'label': 'Request More Leads',
                'desc': 'Push partner to share fresh leads / inquiries',
                'icon': LucideIcons.users,
                'colors': [const Color(0xFF3B82F6), const Color(0xFF6366F1)],
              },
              {
                'id': 'project',
                'label': 'Project Explanation Followup',
                'desc': 'Explain new launches, USPs, pricing & inventory',
                'icon': LucideIcons.bookOpen,
                'colors': [const Color(0xFF8B5CF6), const Color(0xFF9333EA)],
              },
              {
                'id': 'comm',
                'label': 'Commission / Payout Followup',
                'desc': 'Discuss pending commission, slabs or invoices',
                'icon': LucideIcons.dollarSign,
                'colors': [const Color(0xFFF59E0B), const Color(0xFFF97316)],
              },
              {
                'id': 'train',
                'label': 'Training / Onboarding',
                'desc': 'Schedule product/sales training session',
                'icon': LucideIcons.graduationCap,
                'colors': [const Color(0xFF0EA5E9), const Color(0xFF3B82F6)],
              },
              {
                'id': 'issue',
                'label': 'Issue / Grievance',
                'desc': 'Resolve open complaints or escalations',
                'icon': LucideIcons.alertCircle,
                'colors': [const Color(0xFFEF4444), const Color(0xFFEC4899)],
              },
            ];

            return Container(
              height: MediaQuery.of(context).size.height * 0.9,
              decoration: BoxDecoration(
                color: AppTheme.backgroundOf(context),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(32),
                ),
              ),
              child: Column(
                children: [
                  // Gradient Header
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF2563EB),
                          Color(0xFF4F46E5),
                          Color(0xFF7C3AED),
                        ],
                      ),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(32),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white.withAlpha(40),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            LucideIcons.clipboardList,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Create Partner Task',
                                style: TextStyle(
                                  fontSize: _getResponsiveSize(context, 16),
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 2),
                              Row(
                                children: [
                                  Icon(
                                    LucideIcons.sparkles,
                                    size: 11,
                                    color: Color(0xFFFDE047),
                                  ),
                                  SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      'Schedule a follow-up with the channel partner',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: _getResponsiveSize(
                                          context,
                                          11,
                                        ),
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white.withAlpha(200),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(30),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              LucideIcons.x,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Content Scrollable
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(16, 16, 16, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Partner Card
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEFF6FF).withAlpha(160),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFFDBEAFE),
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF3B82F6),
                                        Color(0xFF6366F1),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    widget.partnerName
                                        .split(" ")
                                        .map((n) => n.isNotEmpty ? n[0] : "")
                                        .take(2)
                                        .join("")
                                        .toUpperCase(),
                                    style: TextStyle(
                                      fontSize: _getResponsiveSize(context, 14),
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            widget.partnerName,
                                            style: TextStyle(
                                              fontSize: _getResponsiveSize(
                                                context,
                                                13,
                                              ),
                                              fontWeight: FontWeight.w800,
                                              color: AppTheme.textPrimaryOf(
                                                context,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 6),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 5,
                                              vertical: 1.5,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFDBEAFE),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            child: Text(
                                              'CHANNEL PARTNER',
                                              style: TextStyle(
                                                fontSize: _getResponsiveSize(
                                                  context,
                                                  8,
                                                ),
                                                fontWeight: FontWeight.w900,
                                                color: Color(0xFF1D4ED8),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        '+91 98765 43210 · Verma Realty Associates',
                                        style: TextStyle(
                                          fontSize: _getResponsiveSize(
                                            context,
                                            10,
                                          ),
                                          color: textSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 12),

                          // Info Pill
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF5F3FF).withAlpha(160),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFDDD6FE),
                              ),
                            ),
                            child: Text(
                              'Pick a follow-up category to auto-suggest a subject. Tasks with reminders have 40% higher completion rates.',
                              style: TextStyle(
                                fontSize: _getResponsiveSize(context, 10),
                                fontWeight: FontWeight.w600,
                                color: textSecondary,
                              ),
                            ),
                          ),
                          SizedBox(height: 16),

                          // Follow-up Category Title
                          Row(
                            children: [
                              Icon(
                                LucideIcons.users,
                                size: 14,
                                color: Color(0xFF8B5CF6),
                              ),
                              SizedBox(width: 6),
                              Text(
                                'FOLLOW-UP CATEGORY *',
                                style: TextStyle(
                                  fontSize: _getResponsiveSize(context, 10),
                                  fontWeight: FontWeight.w800,
                                  color: textSecondary,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),

                          // Categories Grid
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: categoriesList.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 8,
                                  crossAxisSpacing: 8,
                                  childAspectRatio: 2.1,
                                ),
                            itemBuilder: (context, idx) {
                              final cat = categoriesList[idx];
                              final isSel = category == cat['id'];
                              final colors = cat['colors'] as List<Color>;

                              return InkWell(
                                onTap: () {
                                  setModalState(() {
                                    category = cat['id'] as String;
                                    titleCtrl.text = cat['label'] as String;
                                  });
                                },
                                borderRadius: BorderRadius.circular(16),
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: cardColor,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: isSel
                                          ? const Color(0xFF8B5CF6)
                                          : Colors.grey.withAlpha(50),
                                      width: isSel ? 1.8 : 1.0,
                                    ),
                                    boxShadow: isSel
                                        ? [
                                            BoxShadow(
                                              color: const Color(
                                                0xFF8B5CF6,
                                              ).withAlpha(30),
                                              blurRadius: 4,
                                              offset: const Offset(0, 2),
                                            ),
                                          ]
                                        : null,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 24,
                                        height: 24,
                                        decoration: BoxDecoration(
                                          color: colors[0].withAlpha(25),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Icon(
                                          cat['icon'] as IconData,
                                          size: 12,
                                          color: colors[0],
                                        ),
                                      ),
                                      SizedBox(height: 6),
                                      Text(
                                        cat['label'] as String,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: _getResponsiveSize(
                                            context,
                                            10,
                                          ),
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.textPrimaryOf(
                                            context,
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Expanded(
                                        child: Text(
                                          cat['desc'] as String,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: _getResponsiveSize(
                                              context,
                                              8,
                                            ),
                                            color: textSecondary,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          SizedBox(height: 16),

                          // Subject
                          Text(
                            'SUBJECT *',
                            style: TextStyle(
                              fontSize: _getResponsiveSize(context, 9),
                              fontWeight: FontWeight.bold,
                              color: textSecondary,
                              letterSpacing: 0.5,
                            ),
                          ),
                          SizedBox(height: 6),
                          TextField(
                            controller: titleCtrl,
                            style: TextStyle(
                              fontSize: _getResponsiveSize(context, 12),
                            ),
                            decoration: InputDecoration(
                              hintText: 'Task subject',
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          SizedBox(height: 16),

                          // Task Type and Owner Row
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'TASK TYPE *',
                                      style: TextStyle(
                                        fontSize: _getResponsiveSize(
                                          context,
                                          9,
                                        ),
                                        fontWeight: FontWeight.bold,
                                        color: textSecondary,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                    SizedBox(height: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey.withAlpha(100),
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: selectedKind,
                                          isExpanded: true,
                                          style: TextStyle(
                                            fontSize: _getResponsiveSize(
                                              context,
                                              12,
                                            ),
                                            color: AppTheme.textPrimaryOf(
                                              context,
                                            ),
                                          ),
                                          items:
                                              [
                                                'Meeting',
                                                'Call',
                                                'Email',
                                                'SMS',
                                                'Document Collection',
                                              ].map((k) {
                                                return DropdownMenuItem<String>(
                                                  value: k,
                                                  child: Text(k),
                                                );
                                              }).toList(),
                                          onChanged: (val) {
                                            if (val != null) {
                                              setModalState(
                                                () => selectedKind = val,
                                              );
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'OWNER *',
                                      style: TextStyle(
                                        fontSize: _getResponsiveSize(
                                          context,
                                          9,
                                        ),
                                        fontWeight: FontWeight.bold,
                                        color: textSecondary,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                    SizedBox(height: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey.withAlpha(100),
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: selectedOwner,
                                          isExpanded: true,
                                          style: TextStyle(
                                            fontSize: _getResponsiveSize(
                                              context,
                                              12,
                                            ),
                                            color: AppTheme.textPrimaryOf(
                                              context,
                                            ),
                                          ),
                                          items:
                                              [
                                                "Faizan Jaizb",
                                                "Vikram Singh",
                                                "Neha Kapoor",
                                                "Priya Sharma",
                                                "Rahul Mehta",
                                              ].map((k) {
                                                return DropdownMenuItem<String>(
                                                  value: k,
                                                  child: Text(k),
                                                );
                                              }).toList(),
                                          onChanged: (val) {
                                            if (val != null) {
                                              setModalState(
                                                () => selectedOwner = val,
                                              );
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),

                          // Schedule
                          Text(
                            'SCHEDULE *',
                            style: TextStyle(
                              fontSize: _getResponsiveSize(context, 9),
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF2563EB),
                              letterSpacing: 0.5,
                            ),
                          ),
                          SizedBox(height: 6),
                          Row(
                            children: [
                              Expanded(
                                child: InkWell(
                                  onTap: () async {
                                    final date = await showDatePicker(
                                      context: context,
                                      initialDate: selectedDate,
                                      firstDate: DateTime.now(),
                                      lastDate: DateTime.now().add(
                                        const Duration(days: 365),
                                      ),
                                    );
                                    if (date != null && context.mounted) {
                                      final time = await showTimePicker(
                                        context: context,
                                        initialTime: TimeOfDay.fromDateTime(
                                          selectedDate,
                                        ),
                                      );
                                      if (time != null) {
                                        setModalState(() {
                                          selectedDate = DateTime(
                                            date.year,
                                            date.month,
                                            date.day,
                                            time.hour,
                                            time.minute,
                                          );
                                        });
                                      }
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey.withAlpha(100),
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          _formatDateTime(selectedDate),
                                          style: TextStyle(
                                            fontSize: _getResponsiveSize(
                                              context,
                                              9,
                                            ),
                                            color: AppTheme.textPrimaryOf(
                                              context,
                                            ),
                                          ),
                                        ),
                                        Icon(LucideIcons.calendar, size: 14),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: InkWell(
                                  onTap: () async {
                                    final date = await showDatePicker(
                                      context: context,
                                      initialDate: endDate,
                                      firstDate: DateTime.now(),
                                      lastDate: DateTime.now().add(
                                        const Duration(days: 365),
                                      ),
                                    );
                                    if (date != null && context.mounted) {
                                      final time = await showTimePicker(
                                        context: context,
                                        initialTime: TimeOfDay.fromDateTime(
                                          endDate,
                                        ),
                                      );
                                      if (time != null) {
                                        setModalState(() {
                                          endDate = DateTime(
                                            date.year,
                                            date.month,
                                            date.day,
                                            time.hour,
                                            time.minute,
                                          );
                                        });
                                      }
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey.withAlpha(100),
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          _formatDateTime(endDate),
                                          style: TextStyle(
                                            fontSize: _getResponsiveSize(
                                              context,
                                              9,
                                            ),
                                            color: AppTheme.textPrimaryOf(
                                              context,
                                            ),
                                          ),
                                        ),
                                        Icon(LucideIcons.calendar, size: 14),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),

                          // Description
                          Text(
                            'DESCRIPTION',
                            style: TextStyle(
                              fontSize: _getResponsiveSize(context, 9),
                              fontWeight: FontWeight.bold,
                              color: textSecondary,
                              letterSpacing: 0.5,
                            ),
                          ),
                          SizedBox(height: 6),
                          TextField(
                            controller: descCtrl,
                            maxLines: 3,
                            style: TextStyle(
                              fontSize: _getResponsiveSize(context, 12),
                            ),
                            decoration: InputDecoration(
                              hintText:
                                  'Add follow-up notes, talking points or instructions...',
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          SizedBox(height: 16),

                          // Reminder and Organiser Row
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'REMINDER',
                                      style: TextStyle(
                                        fontSize: _getResponsiveSize(
                                          context,
                                          9,
                                        ),
                                        fontWeight: FontWeight.bold,
                                        color: textSecondary,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                    SizedBox(height: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey.withAlpha(100),
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: reminder.isEmpty
                                              ? null
                                              : reminder,
                                          hint: Text(
                                            'Reminder before',
                                            style: TextStyle(
                                              fontSize: _getResponsiveSize(
                                                context,
                                                11,
                                              ),
                                            ),
                                          ),
                                          isExpanded: true,
                                          style: TextStyle(
                                            fontSize: _getResponsiveSize(
                                              context,
                                              12,
                                            ),
                                            color: AppTheme.textPrimaryOf(
                                              context,
                                            ),
                                          ),
                                          items:
                                              [
                                                "15 mins",
                                                "30 mins",
                                                "1 hour",
                                                "1 day",
                                              ].map((k) {
                                                return DropdownMenuItem<String>(
                                                  value: k,
                                                  child: Text(k),
                                                );
                                              }).toList(),
                                          onChanged: (val) {
                                            if (val != null) {
                                              setModalState(
                                                () => reminder = val,
                                              );
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'ORGANISER *',
                                      style: TextStyle(
                                        fontSize: _getResponsiveSize(
                                          context,
                                          9,
                                        ),
                                        fontWeight: FontWeight.bold,
                                        color: textSecondary,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                    SizedBox(height: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey.withAlpha(100),
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: selectedOrganiser,
                                          isExpanded: true,
                                          style: TextStyle(
                                            fontSize: _getResponsiveSize(
                                              context,
                                              12,
                                            ),
                                            color: AppTheme.textPrimaryOf(
                                              context,
                                            ),
                                          ),
                                          items:
                                              [
                                                "Sanjeev Thadani",
                                                "Faizan Jaizb",
                                                "Vikram Singh",
                                              ].map((k) {
                                                return DropdownMenuItem<String>(
                                                  value: k,
                                                  child: Text(k),
                                                );
                                              }).toList(),
                                          onChanged: (val) {
                                            if (val != null) {
                                              setModalState(
                                                () => selectedOrganiser = val,
                                              );
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),

                  // Save and Cancel Buttons Footer
                  Container(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).padding.bottom > 0
                          ? MediaQuery.of(context).padding.bottom + 8
                          : 16,
                      top: 12,
                      left: 16,
                      right: 16,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.isDark(context)
                          ? AppTheme.darkSurface.withAlpha(230)
                          : AppTheme.cardOf(context).withAlpha(248),
                      border: Border(
                        top: BorderSide(
                          color: AppTheme.borderOf(
                            context,
                          ).withAlpha(AppTheme.isDark(context) ? 200 : 230),
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 44,
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () => Navigator.pop(context),
                              child: const Text(
                                'Cancel',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: SizedBox(
                            height: 44,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2563EB),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () {
                                if (titleCtrl.text.isEmpty) return;
                                _addNewTask(
                                  title: titleCtrl.text,
                                  kind: selectedKind,
                                  description: descCtrl.text,
                                  date: selectedDate,
                                );
                                Navigator.pop(context);
                              },
                              child: const Text(
                                'Save Task',
                                style: TextStyle(fontWeight: FontWeight.bold),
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
          },
        );
      },
    );
  }

  void _addQuickCategoryTask(String title, String desc) {
    _addNewTask(
      title: title,
      kind: 'Call',
      description: desc,
      date: DateTime.now().add(const Duration(days: 1)),
    );
  }

  List<PartnerActivity> _getFilteredActivities() {
    return _activities.where((a) {
      if (_searchQuery.isNotEmpty) {
        final query = _searchQuery.toLowerCase();
        final matchTitle = a.title.toLowerCase().contains(query);
        final matchDesc = a.description?.toLowerCase().contains(query) ?? false;
        final matchBy = a.by.toLowerCase().contains(query);
        if (!matchTitle && !matchDesc && !matchBy) return false;
      }

      if (_activityFilter != 'all') {
        if (_activityFilter == 'meeting') {
          if (a.type != 'meeting' &&
              !(a.type == 'task' && a.taskKind == 'Meeting')) {
            return false;
          }
        } else if (a.type != _activityFilter) {
          return false;
        }
      }

      if (_timeFilter != 'all') {
        final now = DateTime.now();
        final diffDays = now.difference(a.date).inDays.abs();
        if (_timeFilter == 'today' && diffDays > 1) return false;
        if (_timeFilter == 'week' && diffDays > 7) return false;
        if (_timeFilter == 'month' && diffDays > 31) return false;
        if (_timeFilter == 'quarter' && diffDays > 93) return false;
      }

      return true;
    }).toList();
  }

  Map<String, List<PartnerActivity>> _getGroupedActivities(
    List<PartnerActivity> list,
  ) {
    final sorted = List<PartnerActivity>.from(list)
      ..sort((a, b) => b.date.compareTo(a.date));
    final groups = <String, List<PartnerActivity>>{};
    for (var a in sorted) {
      final key = _monthYearKey(a.date);
      (groups[key] ??= []).add(a);
    }
    return groups;
  }

  @override
  Widget build(BuildContext context) {
    final cardColor = AppTheme.cardOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);

    final filtered = _getFilteredActivities();
    final grouped = _getGroupedActivities(filtered);
    final hasActiveFilters =
        _searchQuery.isNotEmpty ||
        _activityFilter != 'all' ||
        _timeFilter != 'all';

    final List<Map<String, dynamic>> activityFilters = [
      {
        'id': 'all',
        'label': 'All Activities',
        'icon': LucideIcons.sparkles,
        'color': const Color(0xFF7C3AED),
      },
      {
        'id': 'sms',
        'label': 'SMS Sent',
        'icon': LucideIcons.messageSquare,
        'color': const Color(0xFF475569),
      },
      {
        'id': 'email',
        'label': 'Email Sent',
        'icon': LucideIcons.mail,
        'color': const Color(0xFFF97316),
      },
      {
        'id': 'call_out',
        'label': 'Outbound Calls',
        'icon': LucideIcons.phoneOutgoing,
        'color': const Color(0xFF10B981),
      },
      {
        'id': 'meeting',
        'label': 'Meetings',
        'icon': LucideIcons.calendar,
        'color': const Color(0xFF7C3AED),
      },
      {
        'id': 'lead_added',
        'label': 'Leads Added',
        'icon': LucideIcons.users,
        'color': const Color(0xFF3B82F6),
      },
    ];

    final List<Map<String, dynamic>> timeFilters = [
      {'id': 'all', 'label': 'All Time'},
      {'id': 'today', 'label': 'Today'},
      {'id': 'week', 'label': 'This Week'},
      {'id': 'month', 'label': 'This Month'},
      {'id': 'quarter', 'label': 'This Quarter'},
    ];

    final List<Map<String, dynamic>> followupCategories = [
      {
        'id': 'perf',
        'label': 'Performance Review',
        'desc': 'Review last month conversions',
        'icon': LucideIcons.trendingUp,
        'colors': [const Color(0xFF10B981), const Color(0xFF14B8A6)],
      },
      {
        'id': 'leads',
        'label': 'Request More Leads',
        'desc': 'Push partner to share fresh leads',
        'icon': LucideIcons.users,
        'colors': [const Color(0xFF3B82F6), const Color(0xFF6366F1)],
      },
      {
        'id': 'project',
        'label': 'Project Explanations',
        'desc': 'Explain new launches, USPs, prices',
        'icon': LucideIcons.bookOpen,
        'colors': [const Color(0xFF8B5CF6), const Color(0xFF9333EA)],
      },
      {
        'id': 'comm',
        'label': 'Commission Followup',
        'desc': 'Discuss pending payout slabs',
        'icon': LucideIcons.dollarSign,
        'colors': [const Color(0xFFF59E0B), const Color(0xFFF97316)],
      },
      {
        'id': 'train',
        'label': 'Onboarding / Training',
        'desc': 'Schedule sales training session',
        'icon': LucideIcons.graduationCap,
        'colors': [const Color(0xFF0EA5E9), const Color(0xFF3B82F6)],
      },
      {
        'id': 'issue',
        'label': 'Issue / Grievance',
        'desc': 'Resolve open complaints or escalations',
        'icon': LucideIcons.alertCircle,
        'colors': [const Color(0xFFEF4444), const Color(0xFFEC4899)],
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.borderOf(context).withAlpha(40)),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppTheme.backgroundOf(context),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (val) {
                          setState(() {
                            _searchQuery = val;
                          });
                        },
                        style: TextStyle(
                          fontSize: _getResponsiveSize(context, 12),
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search activities, people...',
                          prefixIcon: Icon(LucideIcons.search, size: 14),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 11,
                          ),
                          border: InputBorder.none,
                          suffixIcon: _searchQuery.isNotEmpty
                              ? GestureDetector(
                                  onTap: () {
                                    _searchController.clear();
                                    setState(() {
                                      _searchQuery = '';
                                    });
                                  },
                                  child: Icon(LucideIcons.x, size: 14),
                                )
                              : null,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  InkWell(
                    onTap: () {
                      setState(() {
                        _showFilters = !_showFilters;
                      });
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      height: 38,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: _showFilters
                            ? const Color(0xFFF5F3FF)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: _showFilters
                              ? const Color(0xFFDDD6FE)
                              : Colors.grey.withAlpha(80),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            LucideIcons.slidersHorizontal,
                            size: 14,
                            color: Color(0xFF7C3AED),
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Filters',
                            style: TextStyle(
                              fontSize: _getResponsiveSize(context, 11),
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF7C3AED),
                            ),
                          ),
                          SizedBox(width: 2),
                          Icon(
                            _showFilters
                                ? LucideIcons.chevronUp
                                : LucideIcons.chevronDown,
                            size: 12,
                            color: const Color(0xFF7C3AED),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  GestureDetector(
                    onTap: _showAddTaskSheet,
                    child: Container(
                      height: 38,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF3B82F6), Color(0xFF6366F1)],
                        ),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF3B82F6).withAlpha(50),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(LucideIcons.plus, size: 14, color: Colors.white),
                          SizedBox(width: 4),
                          Text(
                            'Add Task',
                            style: TextStyle(
                              fontSize: _getResponsiveSize(context, 11),
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              if (_showFilters) ...[
                SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Icon(
                        LucideIcons.slidersHorizontal,
                        size: 10,
                        color: Color(0xFF7C3AED),
                      ),
                      SizedBox(width: 4),
                      Text(
                        'ACTIVITY TYPE',
                        style: TextStyle(
                          fontSize: _getResponsiveSize(context, 9),
                          fontWeight: FontWeight.bold,
                          color: textSecondary,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 6),
                SizedBox(
                  height: 28,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: activityFilters.length,
                    itemBuilder: (context, idx) {
                      final filter = activityFilters[idx];
                      final isSelected = _activityFilter == filter['id'];
                      return Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              _activityFilter = filter['id'] as String;
                            });
                          },
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              gradient: isSelected
                                  ? const LinearGradient(
                                      colors: [
                                        Color(0xFF7C3AED),
                                        Color(0xFF6366F1),
                                      ],
                                    )
                                  : null,
                              color: isSelected
                                  ? null
                                  : AppTheme.backgroundOf(context),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: isSelected
                                    ? Colors.transparent
                                    : Colors.grey.withAlpha(50),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  filter['icon'] as IconData,
                                  size: 11,
                                  color: isSelected
                                      ? Colors.white
                                      : filter['color'] as Color,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  filter['label'] as String,
                                  style: TextStyle(
                                    fontSize: _getResponsiveSize(context, 10),
                                    fontWeight: FontWeight.bold,
                                    color: isSelected
                                        ? Colors.white
                                        : AppTheme.textPrimaryOf(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Icon(
                        LucideIcons.calendar,
                        size: 10,
                        color: Color(0xFF3B82F6),
                      ),
                      SizedBox(width: 4),
                      Text(
                        'TIME RANGE',
                        style: TextStyle(
                          fontSize: _getResponsiveSize(context, 9),
                          fontWeight: FontWeight.bold,
                          color: textSecondary,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 6),
                SizedBox(
                  height: 28,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: timeFilters.length,
                    itemBuilder: (context, idx) {
                      final filter = timeFilters[idx];
                      final isSelected = _timeFilter == filter['id'];
                      return Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              _timeFilter = filter['id'] as String;
                            });
                          },
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              gradient: isSelected
                                  ? const LinearGradient(
                                      colors: [
                                        Color(0xFF3B82F6),
                                        Color(0xFF6366F1),
                                      ],
                                    )
                                  : null,
                              color: isSelected
                                  ? null
                                  : AppTheme.backgroundOf(context),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: isSelected
                                    ? Colors.transparent
                                    : Colors.grey.withAlpha(50),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                filter['label'] as String,
                                style: TextStyle(
                                  fontSize: _getResponsiveSize(context, 10),
                                  fontWeight: FontWeight.bold,
                                  color: isSelected
                                      ? Colors.white
                                      : AppTheme.textPrimaryOf(context),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${activityFilters.firstWhere((f) => f['id'] == _activityFilter)['label']} · ${timeFilters.firstWhere((t) => t['id'] == _timeFilter)['label']}',
                    style: TextStyle(
                      fontSize: _getResponsiveSize(context, 10),
                      color: textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (hasActiveFilters)
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _searchController.clear();
                          _searchQuery = '';
                          _activityFilter = 'all';
                          _timeFilter = 'all';
                        });
                      },
                      child: Row(
                        children: [
                          Icon(
                            LucideIcons.x,
                            size: 10,
                            color: Color(0xFFEF4444),
                          ),
                          SizedBox(width: 2),
                          Text(
                            'Reset filters',
                            style: TextStyle(
                              fontSize: _getResponsiveSize(context, 10),
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFEF4444),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 14),
        /* Text(
          'Quick Followup Categories',
          style: TextStyle(
            fontSize: _getResponsiveSize(context, 12),
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimaryOf(context),
          ),
        ),
        SizedBox(height: 8),
        SizedBox(
          height: 126,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: followupCategories.length,
            itemBuilder: (context, idx) {
              final cat = followupCategories[idx];
              final colors = cat['colors'] as List<Color>;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: InkWell(
                  onTap: () {
                    _addQuickCategoryTask(
                      cat['label'] as String,
                      'Quick logged followup: ${cat['desc']}',
                    );
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    width: 156,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          colors[0].withAlpha(20),
                          colors[1].withAlpha(8),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: colors[0].withAlpha(45),
                        width: 1.1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: colors[0].withAlpha(25),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            cat['icon'] as IconData,
                            size: 13,
                            color: colors[0],
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          cat['label'] as String,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: _getResponsiveSize(context, 10),
                            fontWeight: FontWeight.bold,
                            color: colors[0],
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          cat['desc'] as String,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: _getResponsiveSize(context, 8),
                            color: textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ), */
        SizedBox(height: 16),
        if (grouped.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppTheme.borderOf(context).withAlpha(40),
              ),
            ),
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppTheme.backgroundOf(context),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    LucideIcons.clipboardList,
                    size: 20,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'No activities yet',
                  style: TextStyle(
                    fontSize: _getResponsiveSize(context, 12),
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimaryOf(context),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Add a task or log category to get started',
                  style: TextStyle(
                    fontSize: _getResponsiveSize(context, 10),
                    color: textSecondary,
                  ),
                ),
              ],
            ),
          )
        else
          ...grouped.entries.map((group) {
            final month = group.key;
            final items = group.value;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFDBEAFE)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        LucideIcons.calendar,
                        size: 10,
                        color: Color(0xFF2563EB),
                      ),
                      SizedBox(width: 4),
                      Text(
                        month,
                        style: TextStyle(
                          fontSize: _getResponsiveSize(context, 10),
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1D4ED8),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Stack(
                  children: [
                    Positioned(
                      left: 17,
                      top: 4,
                      bottom: 4,
                      child: Container(
                        width: 1.5,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFFBFDBFE),
                              Color(0xFFDDD6FE),
                              Color(0xFFA7F3D0),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ),
                    Column(
                      children: items.map((a) {
                        final dotColor = a.taskStatus == 'completed'
                            ? const Color(0xFF10B981)
                            : (a.taskStatus == 'overdue'
                                  ? const Color(0xFFEF4444)
                                  : const Color(0xFF3B82F6));

                        return Padding(
                          padding: const EdgeInsets.only(left: 12, bottom: 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 14),
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: dotColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: dotColor.withAlpha(50),
                                      blurRadius: 3,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 12),
                              Expanded(child: _buildActivityCard(context, a)),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ],
            );
          }),
      ],
    );
  }

  Widget _buildActivityCard(BuildContext context, PartnerActivity a) {
    final cardColor = AppTheme.cardOf(context);
    final textSecondary = AppTheme.textSecondaryOf(context);

    if (a.type == 'task') {
      final isCompleted = a.taskStatus == 'completed';
      final IconData taskIcon = a.taskKind == 'Meeting'
          ? LucideIcons.calendar
          : (a.taskKind == 'Email'
                ? LucideIcons.mail
                : (a.taskKind == 'Call'
                      ? LucideIcons.phone
                      : LucideIcons.fileText));

      Color badgeBg = const Color(0xFFEFF6FF);
      Color badgeText = const Color(0xFF1D4ED8);
      IconData statusIcon = LucideIcons.clock;
      String statusLabel = 'UPCOMING';

      if (a.taskStatus == 'overdue') {
        badgeBg = const Color(0xFFFEF2F2);
        badgeText = const Color(0xFFDC2626);
        statusIcon = LucideIcons.alertTriangle;
        statusLabel = 'OVERDUE';
      } else if (isCompleted) {
        badgeBg = const Color(0xFFECFDF5);
        badgeText = const Color(0xFF059669);
        statusIcon = LucideIcons.checkCircle2;
        statusLabel = 'COMPLETED';
      }

      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.withAlpha(40)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: isCompleted
                        ? const Color(0xFFECFDF5)
                        : const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    LucideIcons.clipboardList,
                    size: 14,
                    color: isCompleted
                        ? const Color(0xFF10B981)
                        : const Color(0xFF3B82F6),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              '${isCompleted ? "Task Completed" : "Task Scheduled"} : ${a.title}',
                              style: TextStyle(
                                fontSize: _getResponsiveSize(context, 11),
                                fontWeight: FontWeight.bold,
                                decoration: isCompleted
                                    ? TextDecoration.lineThrough
                                    : null,
                                color: isCompleted
                                    ? Colors.grey
                                    : const Color(0xFF1D4ED8),
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: badgeBg,
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                color: badgeText.withAlpha(40),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(statusIcon, size: 8, color: badgeText),
                                SizedBox(width: 2),
                                Text(
                                  statusLabel,
                                  style: TextStyle(
                                    fontSize: _getResponsiveSize(context, 8),
                                    fontWeight: FontWeight.bold,
                                    color: badgeText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                taskIcon,
                                size: 9,
                                color: const Color(0xFF8B5CF6),
                              ),
                              SizedBox(width: 3),
                              Text(
                                a.taskKind ?? '',
                                style: TextStyle(
                                  fontSize: _getResponsiveSize(context, 9),
                                  color: textSecondary,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                LucideIcons.user,
                                size: 9,
                                color: Color(0xFF8B5CF6),
                              ),
                              SizedBox(width: 3),
                              Text(
                                a.by,
                                style: TextStyle(
                                  fontSize: _getResponsiveSize(context, 9),
                                  color: textSecondary,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                LucideIcons.calendar,
                                size: 9,
                                color: Colors.pink,
                              ),
                              SizedBox(width: 3),
                              Text(
                                _formatDateTime(a.date),
                                style: TextStyle(
                                  fontSize: _getResponsiveSize(context, 9),
                                  color: textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      if (a.description != null) ...[
                        SizedBox(height: 6),
                        Text(
                          a.description!,
                          style: TextStyle(
                            fontSize: _getResponsiveSize(context, 10),
                            color: textSecondary,
                            height: 1.3,
                          ),
                        ),
                      ],
                      SizedBox(height: 8),
                      const Divider(height: 1, thickness: 0.5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Expanded(
                            child: Text(
                              'By ${a.by} · ${_formatDateTime(a.date)}',
                              maxLines: 2,
                              style: TextStyle(
                                fontSize: _getResponsiveSize(context, 8),
                                color: textSecondary.withAlpha(180),
                              ),
                            ),
                          ),
                          if (!isCompleted) ...[
                            SizedBox(width: 8, height: 50),
                            InkWell(
                              onTap: () => _markAsComplete(a.id),
                              borderRadius: BorderRadius.circular(6),

                              child: Container(
                                width: 85,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF059669),
                                  borderRadius: BorderRadius.circular(6),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xFF059669,
                                      ).withAlpha(50),
                                      blurRadius: 3,
                                      offset: const Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      LucideIcons.checkCircle2,
                                      size: 11,
                                      color: Colors.white,
                                    ),
                                    SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        'Mark as Complete',
                                        maxLines: 2,
                                        style: TextStyle(
                                          fontSize: _getResponsiveSize(
                                            context,
                                            9,
                                          ),
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                          height: 1.1,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }

    IconData comIcon = LucideIcons.messageSquare;
    Color iconColor = const Color(0xFF475569);
    Color iconBg = const Color(0xFFF1F5F9);

    if (a.type == 'call_out') {
      comIcon = LucideIcons.phoneOutgoing;
      iconColor = const Color(0xFF10B981);
      iconBg = const Color(0xFFECFDF5);
    } else if (a.type == 'call_in') {
      comIcon = LucideIcons.phoneIncoming;
      iconColor = const Color(0xFF10B981);
      iconBg = const Color(0xFFECFDF5);
    } else if (a.type == 'email') {
      comIcon = LucideIcons.mail;
      iconColor = const Color(0xFFF97316);
      iconBg = const Color(0xFFFFF7ED);
    } else if (a.type == 'lead_added') {
      comIcon = LucideIcons.users;
      iconColor = const Color(0xFF3B82F6);
      iconBg = const Color(0xFFEFF6FF);
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withAlpha(40)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(comIcon, size: 14, color: iconColor),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  a.title,
                  style: TextStyle(
                    fontSize: _getResponsiveSize(context, 11),
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1D4ED8),
                  ),
                ),
                if (a.description != null) ...[
                  SizedBox(height: 4),
                  RichText(
                    text: TextSpan(
                      text: 'Reason: ',
                      style: TextStyle(
                        fontSize: _getResponsiveSize(context, 10),
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimaryOf(context),
                      ),
                      children: [
                        TextSpan(
                          text: a.description!,
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            color: textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                SizedBox(height: 6),
                Text(
                  'By ${a.by} · ${_formatDateTime(a.date)}',
                  style: TextStyle(
                    fontSize: _getResponsiveSize(context, 9),
                    color: textSecondary,
                  ),
                ),
                if (a.durationSec != null) ...[
                  SizedBox(height: 6),
                  CallPlayer(durationSec: a.durationSec!),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CallPlayer extends StatefulWidget {
  final int durationSec;

  const CallPlayer({super.key, required this.durationSec});

  @override
  State<CallPlayer> createState() => _CallPlayerState();
}

class _CallPlayerState extends State<CallPlayer> {
  bool _isPlaying = false;
  double _speed = 1.0;
  double _progress = 0.0;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      _isPlaying = !_isPlaying;
    });

    if (_isPlaying) {
      _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
        setState(() {
          _progress += 0.5 * _speed;
          if (_progress >= 100) {
            _progress = 0.0;
            _isPlaying = false;
            timer.cancel();
          }
        });
      });
    } else {
      _timer?.cancel();
    }
  }

  String _formatDuration(int sec) {
    final m = sec ~/ 60;
    final s = sec % 60;
    return '$m:${s.toString().padLeft(2, '0')} min';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFECFDF5).withAlpha(160),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFA7F3D0).withAlpha(120)),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: _togglePlay,
            child: Container(
              width: 28,
              height: 28,
              decoration: const BoxDecoration(
                color: Color(0xFF10B981),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _isPlaying ? LucideIcons.pause : LucideIcons.play,
                size: 12,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _formatDuration(widget.durationSec),
                  style: TextStyle(
                    fontSize: _getResponsiveSize(context, 8),
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF047857),
                  ),
                ),
                SizedBox(height: 2),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: _progress / 100.0,
                    minHeight: 3,
                    backgroundColor: const Color(0xFFA7F3D0),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFF10B981),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 6),
          ...[1.0, 1.5, 2.0].map((s) {
            final isSel = _speed == s;
            return Padding(
              padding: const EdgeInsets.only(left: 2),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _speed = s;
                    if (_isPlaying) {
                      _timer?.cancel();
                      _isPlaying = false;
                      _togglePlay();
                    }
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: isSel ? const Color(0xFF10B981) : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '${s.toString().replaceAll('.0', '')}x',
                    style: TextStyle(
                      fontSize: _getResponsiveSize(context, 8),
                      fontWeight: FontWeight.bold,
                      color: isSel ? Colors.white : const Color(0xFF047857),
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

String _formatDateTime(DateTime dt) {
  final months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  final month = months[dt.month - 1];
  final hour = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
  final ampm = dt.hour >= 12 ? 'PM' : 'AM';
  final minute = dt.minute.toString().padLeft(2, '0');
  return '${dt.day.toString().padLeft(2, '0')} $month ${dt.year}, ${hour.toString().padLeft(2, '0')}:$minute $ampm';
}

String _monthYearKey(DateTime dt) {
  final months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${months[dt.month - 1]} ${dt.year}';
}

double _getResponsiveSize(BuildContext context, double originalSize) {
  return CommonUI.getResponsiveSize(
    MediaQuery.of(context).size.width,
    factor: originalSize / 375.0,
    min: (originalSize - 2).clamp(4.0, double.infinity),
    max: originalSize + 3.0,
  );
}
