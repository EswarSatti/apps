import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../constants/sourcing_data.dart';
import '../constants/sourcing_constants.dart';
import '../models/sourcing/sourcing_entities.dart';
import '../theme/app_theme.dart';
import '../widgets/sourcing/sourcing_widgets.dart';
import '../widgets/themed_section_card.dart';

class SourcingCpFirmsScreen extends StatefulWidget {
  const SourcingCpFirmsScreen({super.key});

  @override
  State<SourcingCpFirmsScreen> createState() => _SourcingCpFirmsScreenState();
}

class _SourcingCpFirmsScreenState extends State<SourcingCpFirmsScreen> {
  CPFirmModel? _selectedFirm;

  @override
  Widget build(BuildContext context) {
    if (_selectedFirm != null) {
      return _SourcingScaffold(
        title: 'Firm Profile',
        subtitle: 'Detailed CP firm information',
        child: _CPFirmProfileView(
          firm: _selectedFirm!,
          onBack: () => setState(() => _selectedFirm = null),
        ),
      );
    }

    return _SourcingScaffold(
      title: 'CP Firms',
      subtitle: 'Channel partner firms and performance',
      child: Column(
        children: [
          Row(
            children: const [
              SourcingFilterChip(
                label: 'All Status',
                icon: LucideIcons.filter,
                color: AppTheme.sourcingCpFirms,
              ),
              SizedBox(width: 8),
              SourcingFilterChip(
                label: 'Last 30 Days',
                icon: LucideIcons.calendar,
                color: AppTheme.sourcingCpFirms,
              ),
            ],
          ),
          const SizedBox(height: 12),
          ThemedSectionCard(
            title: 'Firm Directory',
            subtitle: 'Search, status and booking efficiency',
            accentGradient: AppTheme.sourcingCpFirmsGradient,
            child: Column(
              children: SourcingData.cpFirms.map((firm) {
                final active = firm.status == CPFirmStatus.active;
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.cardOf(context),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.borderOf(context).withAlpha(170),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: AppTheme.sourcingCpFirms.withAlpha(22),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              LucideIcons.building2,
                              size: 16,
                              color: AppTheme.sourcingCpFirms,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  firm.name,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.textPrimaryOf(context),
                                  ),
                                ),
                                Text(
                                  '${firm.id} • ${firm.city}',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: AppTheme.textSecondaryOf(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SourcingStatusBadge(
                            label: active ? 'Active' : 'Inactive',
                            color: active
                                ? AppTheme.emerald500
                                : AppTheme.amber500,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SourcingStatPill(
                            label: 'Visits',
                            value: '${firm.siteVisits}',
                            color: AppTheme.sourcingCpFirms,
                          ),
                          SourcingStatPill(
                            label: 'Bookings',
                            value: '${firm.bookings}',
                            color: AppTheme.sourcingPartners,
                          ),
                          InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () => setState(() => _selectedFirm = firm),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppTheme.borderOf(context).withAlpha(60),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                LucideIcons.chevronRight,
                                size: 14,
                                color: AppTheme.textSecondaryOf(context),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class SourcingPartnersScreen extends StatefulWidget {
  const SourcingPartnersScreen({super.key});

  @override
  State<SourcingPartnersScreen> createState() => _SourcingPartnersScreenState();
}

class _SourcingPartnersScreenState extends State<SourcingPartnersScreen> {
  ChannelPartnerModel? _selectedPartner;

  @override
  Widget build(BuildContext context) {
    if (_selectedPartner != null) {
      return _SourcingScaffold(
        title: 'Partner Profile',
        subtitle: 'Detailed channel partner information',
        child: _ChannelPartnerProfileView(
          partner: _selectedPartner!,
          onBack: () => setState(() => _selectedPartner = null),
        ),
      );
    }

    return _SourcingScaffold(
      title: 'Partners',
      subtitle: 'Top partner list and conversion output',
      child: Column(
        children: [
          Row(
            children: [
              SourcingFilterChip(
                label: 'Filter',
                icon: LucideIcons.filter,
                color: AppTheme.sourcingPartners,
              ),
              const SizedBox(width: 8),
              SourcingFilterChip(
                label: 'Last 30 Days',
                icon: LucideIcons.calendar,
                color: AppTheme.sourcingPartners,
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () => _showAddChannelPartnerDrawer(context),
                icon: const Icon(LucideIcons.plus, size: 14),
                label: const Text('Add'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.sourcingPartners,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  textStyle: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ThemedSectionCard(
            title: 'Channel Partners',
            subtitle: 'Performance ranking and deal momentum',
            accentGradient: AppTheme.sourcingPartnersGradient,
            child: Column(
              children: SourcingData.channelPartners.map((partner) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.sourcingPartners.withAlpha(12),
                        AppTheme.sourcingPartners.withAlpha(5),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.sourcingPartners.withAlpha(45),
                    ),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: AppTheme.sourcingPartners.withAlpha(
                          22,
                        ),
                        child: Text(
                          partner.name
                              .split(' ')
                              .map((s) => s[0])
                              .take(2)
                              .join(),
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.sourcingPartners,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              partner.name,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textPrimaryOf(context),
                              ),
                            ),
                            Text(
                              '${partner.firm} • ${partner.bookings} bookings',
                              style: TextStyle(
                                fontSize: 10,
                                color: AppTheme.textSecondaryOf(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            partner.revenue,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.sourcingPartners,
                            ),
                          ),
                          const SizedBox(height: 6),
                          InkWell(
                            onTap: () =>
                                setState(() => _selectedPartner = partner),
                            child: const Icon(
                              LucideIcons.chevronRight,
                              size: 14,
                              color: AppTheme.sourcingPartners,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showAddChannelPartnerDrawer(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _AddChannelPartnerSheet(),
    );
  }
}

class _AddChannelPartnerSheet extends StatefulWidget {
  const _AddChannelPartnerSheet();

  @override
  State<_AddChannelPartnerSheet> createState() =>
      _AddChannelPartnerSheetState();
}

class _AddChannelPartnerSheetState extends State<_AddChannelPartnerSheet> {
  final _nameController = TextEditingController();
  final _firmController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _firmController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 34,
            height: 4,
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: AppTheme.borderOf(context),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          Row(
            children: [
              const Icon(
                LucideIcons.userPlus,
                size: 16,
                color: AppTheme.sourcingPartners,
              ),
              const SizedBox(width: 8),
              Text(
                'Add Channel Partner',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimaryOf(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Partner Name'),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _firmController,
            decoration: const InputDecoration(labelText: 'Firm Name'),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _phoneController,
            decoration: const InputDecoration(labelText: 'Mobile'),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.sourcingPartners,
                foregroundColor: Colors.white,
              ),
              child: const Text('Save Partner'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChannelPartnerProfileView extends StatelessWidget {
  final ChannelPartnerModel partner;
  final VoidCallback onBack;

  const _ChannelPartnerProfileView({
    required this.partner,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: onBack,
            icon: const Icon(LucideIcons.arrowLeft, size: 14),
            label: const Text('Back to Partners'),
          ),
        ),
        const SizedBox(height: 8),
        ThemedSectionCard(
          title: partner.name,
          subtitle: '${partner.id} • ${partner.firm}',
          accentGradient: AppTheme.sourcingPartnersGradient,
          child: Column(
            children: [
              SourcingInfoRow(
                icon: LucideIcons.building2,
                label: 'Firm',
                value: partner.firm,
              ),
              SourcingInfoRow(
                icon: LucideIcons.mapPin,
                label: 'City',
                value: partner.city,
              ),
              SourcingInfoRow(
                icon: LucideIcons.phone,
                label: 'Phone',
                value: partner.phone,
              ),
              SourcingInfoRow(
                icon: LucideIcons.mail,
                label: 'Email',
                value: partner.email,
              ),
              SourcingInfoRow(
                icon: LucideIcons.calendar,
                label: 'Bookings',
                value: '${partner.bookings}',
              ),
              SourcingInfoRow(
                icon: LucideIcons.indianRupee,
                label: 'Revenue',
                value: partner.revenue,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class SourcingOnboardingScreen extends StatefulWidget {
  const SourcingOnboardingScreen({super.key});

  @override
  State<SourcingOnboardingScreen> createState() =>
      _SourcingOnboardingScreenState();
}

class _SourcingOnboardingScreenState extends State<SourcingOnboardingScreen> {
  OnboardingRequestModel? _selectedRequest;

  @override
  Widget build(BuildContext context) {
    if (_selectedRequest != null) {
      return _SourcingScaffold(
        title: 'Onboarding Profile',
        subtitle: 'Request details and firm information',
        child: _OnboardingProfileView(
          request: _selectedRequest!,
          onBack: () => setState(() => _selectedRequest = null),
        ),
      );
    }

    return _SourcingScaffold(
      title: 'Onboard',
      subtitle: 'Onboarding pipeline and approvals',
      child: Column(
        children: [
          Row(
            children: [
              SourcingFilterChip(
                label: 'Pending',
                icon: LucideIcons.clock3,
                color: AppTheme.sourcingOnboard,
              ),
              const SizedBox(width: 8),
              SourcingFilterChip(
                label: 'Approved',
                icon: LucideIcons.checkCircle,
                color: AppTheme.sourcingPartners,
              ),
              const Spacer(),
              InkWell(
                onTap: () => _showOnboardingFilterPopup(context),
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.sourcingOnboard.withAlpha(14),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    LucideIcons.slidersHorizontal,
                    size: 14,
                    color: AppTheme.sourcingOnboard,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ThemedSectionCard(
            title: 'Onboarding Queue',
            subtitle: 'Latest CP onboarding requests',
            accentGradient: AppTheme.sourcingOnboardGradient,
            child: Column(
              children: SourcingData.onboardingRequests.map((item) {
                final stage = _onboardingLabel(item.stage);
                return Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.sourcingOnboard.withAlpha(10),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.sourcingOnboard.withAlpha(45),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        LucideIcons.clipboardList,
                        size: 16,
                        color: AppTheme.sourcingOnboard,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.firmName,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textPrimaryOf(context),
                              ),
                            ),
                            Text(
                              '${item.owner} • ${item.requestedOn}',
                              style: TextStyle(
                                fontSize: 10,
                                color: AppTheme.textSecondaryOf(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        stage,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: _onboardingColor(item.stage),
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: () => setState(() => _selectedRequest = item),
                        child: const Icon(
                          LucideIcons.chevronRight,
                          size: 14,
                          color: AppTheme.sourcingOnboard,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  String _onboardingLabel(OnboardingStage stage) {
    switch (stage) {
      case OnboardingStage.pendingKyc:
        return 'Pending KYC';
      case OnboardingStage.agreementReview:
        return 'Agreement Review';
      case OnboardingStage.approved:
        return 'Approved';
    }
  }

  Color _onboardingColor(OnboardingStage stage) {
    switch (stage) {
      case OnboardingStage.pendingKyc:
        return AppTheme.sourcingOnboard;
      case OnboardingStage.agreementReview:
        return AppTheme.amber500;
      case OnboardingStage.approved:
        return AppTheme.sourcingPartners;
    }
  }

  Future<void> _showOnboardingFilterPopup(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Onboarding Filter'),
        content: const Text('Equivalent to React OnboardingFilterPopup.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Apply'),
          ),
        ],
      ),
    );
  }
}

class _OnboardingProfileView extends StatelessWidget {
  final OnboardingRequestModel request;
  final VoidCallback onBack;

  const _OnboardingProfileView({required this.request, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final stageLabel = switch (request.stage) {
      OnboardingStage.pendingKyc => 'Pending KYC',
      OnboardingStage.agreementReview => 'Agreement Review',
      OnboardingStage.approved => 'Approved',
    };

    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: onBack,
            icon: const Icon(LucideIcons.arrowLeft, size: 14),
            label: const Text('Back to Onboarding'),
          ),
        ),
        const SizedBox(height: 8),
        ThemedSectionCard(
          title: request.firmName,
          subtitle: '${request.id} • ${request.city}',
          accentGradient: AppTheme.sourcingOnboardGradient,
          child: Column(
            children: [
              SourcingInfoRow(
                icon: LucideIcons.user,
                label: 'Owner',
                value: request.owner,
              ),
              SourcingInfoRow(
                icon: LucideIcons.badgeCheck,
                label: 'Stage',
                value: stageLabel,
              ),
              SourcingInfoRow(
                icon: LucideIcons.calendar,
                label: 'Requested On',
                value: request.requestedOn,
              ),
              SourcingInfoRow(
                icon: LucideIcons.phone,
                label: 'Contact Phone',
                value: request.contactPhone,
              ),
              SourcingInfoRow(
                icon: LucideIcons.mail,
                label: 'Contact Email',
                value: request.contactEmail,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class SourcingMeetingsScreen extends StatefulWidget {
  const SourcingMeetingsScreen({super.key});

  @override
  State<SourcingMeetingsScreen> createState() => _SourcingMeetingsScreenState();
}

class _SourcingMeetingsScreenState extends State<SourcingMeetingsScreen> {
  SourcingMeetingModel? _selectedMeeting;

  @override
  Widget build(BuildContext context) {
    if (_selectedMeeting != null) {
      return _SourcingScaffold(
        title: 'Meeting Details',
        subtitle: 'Schedule, purpose and contact details',
        child: _MeetingDetailsView(
          meeting: _selectedMeeting!,
          onBack: () => setState(() => _selectedMeeting = null),
          onComplete: () => _showMeetingActionDialog(
            context,
            title: 'Complete Meeting',
            message: 'Meeting marked as completed.',
            color: AppTheme.emerald500,
          ),
          onCancel: () => _showMeetingActionDialog(
            context,
            title: 'Cancel Meeting',
            message: 'Meeting has been cancelled.',
            color: AppTheme.rose500,
          ),
          onReschedule: () => _showMeetingActionDialog(
            context,
            title: 'Reschedule Meeting',
            message: 'Meeting has been moved to a new slot.',
            color: AppTheme.amber500,
          ),
        ),
      );
    }

    return _SourcingScaffold(
      title: 'Meetings',
      subtitle: 'Today calendar and meeting tracker',
      child: ThemedSectionCard(
        title: 'Today Meetings',
        subtitle: 'Schedule aligned with sourcing team',
        accentGradient: AppTheme.sourcingMeetingsGradient,
        child: Column(
          children: SourcingData.meetings.map((meeting) {
            final statusColor = _meetingStatusColor(meeting.status);
            final statusLabel = _meetingStatusLabel(meeting.status);

            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.cardOf(context),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.borderOf(context).withAlpha(170),
                ),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 46,
                    child: Text(
                      meeting.time,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.sourcingMeetings,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          meeting.cpName,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textPrimaryOf(context),
                          ),
                        ),
                        Text(
                          '${meeting.location} • ${meeting.reasons.join(', ')}',
                          style: TextStyle(
                            fontSize: 10,
                            color: AppTheme.textSecondaryOf(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SourcingStatusBadge(
                        label: statusLabel,
                        color: statusColor,
                      ),
                      const SizedBox(height: 8),
                      InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () => setState(() => _selectedMeeting = meeting),
                        child: Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color: AppTheme.borderOf(context).withAlpha(60),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            LucideIcons.chevronRight,
                            size: 14,
                            color: AppTheme.textSecondaryOf(context),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Color _meetingStatusColor(MeetingStatus status) {
    switch (status) {
      case MeetingStatus.completed:
        return AppTheme.emerald500;
      case MeetingStatus.inProgress:
        return AppTheme.amber500;
      case MeetingStatus.cancelled:
        return AppTheme.rose500;
      case MeetingStatus.scheduled:
        return AppTheme.blue500;
    }
  }

  String _meetingStatusLabel(MeetingStatus status) {
    switch (status) {
      case MeetingStatus.completed:
        return 'Completed';
      case MeetingStatus.inProgress:
        return 'In Progress';
      case MeetingStatus.cancelled:
        return 'Cancelled';
      case MeetingStatus.scheduled:
        return 'Scheduled';
    }
  }

  Future<void> _showMeetingActionDialog(
    BuildContext context, {
    required String title,
    required String message,
    required Color color,
  }) async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            CircleAvatar(
              radius: 12,
              backgroundColor: color.withAlpha(22),
              child: Icon(LucideIcons.check, size: 13, color: color),
            ),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(fontSize: 14)),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class SourcingTrackerScreen extends StatelessWidget {
  const SourcingTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _SourcingScaffold(
      title: 'Tracker',
      subtitle: 'Live sourcing map and location activity',
      child: Column(
        children: [
          ThemedSectionCard(
            title: 'Region Activity',
            subtitle: 'Map preview with live sourcing signals',
            accentGradient: AppTheme.sourcingTrackerGradient,
            child: Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppTheme.sourcingTracker.withAlpha(12),
                border: Border.all(
                  color: AppTheme.sourcingTracker.withAlpha(48),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    LucideIcons.mapPin,
                    color: AppTheme.sourcingTracker,
                    size: 24,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Live Tracker Map',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimaryOf(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ThemedSectionCard(
            title: 'Hot Zones',
            subtitle: 'Most active sourcing clusters',
            accentGradient: AppTheme.sourcingTrackerGradient,
            child: Column(
              children: SourcingUIConstants.trackerZones.map((zone) {
                final hot = zone['hot']!;
                final hotColor = hot == 'High'
                    ? AppTheme.rose500
                    : AppTheme.sourcingOnboard;
                return ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(
                    LucideIcons.navigation,
                    size: 15,
                    color: AppTheme.sourcingTracker,
                  ),
                  title: Text(
                    zone['zone']!,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimaryOf(context),
                    ),
                  ),
                  subtitle: Text(
                    zone['active']!,
                    style: TextStyle(
                      fontSize: 10,
                      color: AppTheme.textSecondaryOf(context),
                    ),
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: hotColor.withAlpha(20),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      hot,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: hotColor,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _CPFirmProfileView extends StatelessWidget {
  final CPFirmModel firm;
  final VoidCallback onBack;

  const _CPFirmProfileView({required this.firm, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: onBack,
            icon: const Icon(LucideIcons.arrowLeft, size: 14),
            label: const Text('Back to List'),
          ),
        ),
        const SizedBox(height: 8),
        ThemedSectionCard(
          title: firm.name,
          subtitle: '${firm.id} • ${firm.city}',
          accentGradient: AppTheme.sourcingCpFirmsGradient,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: SourcingMetricTile(
                      label: 'Site Visits',
                      value: '${firm.siteVisits}',
                      color: AppTheme.blue500,
                      icon: LucideIcons.eye,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SourcingMetricTile(
                      label: 'Bookings',
                      value: '${firm.bookings}',
                      color: AppTheme.emerald500,
                      icon: LucideIcons.calendar,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SourcingMetricTile(
                      label: 'Brokerage',
                      value: firm.brokerage,
                      color: AppTheme.violet500,
                      icon: LucideIcons.briefcase,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              SourcingInfoRow(
                icon: LucideIcons.user,
                label: 'Contact',
                value: firm.contact,
              ),
              SourcingInfoRow(
                icon: LucideIcons.phone,
                label: 'Phone',
                value: firm.phone,
              ),
              SourcingInfoRow(
                icon: LucideIcons.mail,
                label: 'Email',
                value: firm.email,
              ),
              SourcingInfoRow(
                icon: LucideIcons.mapPin,
                label: 'Address',
                value: '${firm.address}, ${firm.state} ${firm.pinCode}',
              ),
              SourcingInfoRow(
                icon: LucideIcons.users,
                label: 'Brokers',
                value:
                    'Active ${firm.activeBrokers} • Inactive ${firm.inactiveBrokers}',
              ),
              SourcingInfoRow(
                icon: LucideIcons.percent,
                label: 'Conversion',
                value:
                    'Visit ${firm.visitRate.toStringAsFixed(1)}% • Booking ${firm.bookingRate.toStringAsFixed(1)}%',
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ThemedSectionCard(
          title: 'Projects',
          subtitle: 'Associated projects for this firm',
          accentGradient: AppTheme.sourcingCpFirmsGradient,
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: firm.projects
                .map(
                  (project) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.sourcingCpFirms.withAlpha(14),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppTheme.sourcingCpFirms.withAlpha(40),
                      ),
                    ),
                    child: Text(
                      project,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimaryOf(context),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _MeetingDetailsView extends StatelessWidget {
  final SourcingMeetingModel meeting;
  final VoidCallback onBack;
  final VoidCallback onComplete;
  final VoidCallback onCancel;
  final VoidCallback onReschedule;

  const _MeetingDetailsView({
    required this.meeting,
    required this.onBack,
    required this.onComplete,
    required this.onCancel,
    required this.onReschedule,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (meeting.status) {
      MeetingStatus.scheduled => AppTheme.blue500,
      MeetingStatus.completed => AppTheme.emerald500,
      MeetingStatus.inProgress => AppTheme.amber500,
      MeetingStatus.cancelled => AppTheme.rose500,
    };
    final statusLabel = switch (meeting.status) {
      MeetingStatus.scheduled => 'Scheduled',
      MeetingStatus.completed => 'Completed',
      MeetingStatus.inProgress => 'In Progress',
      MeetingStatus.cancelled => 'Cancelled',
    };

    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: onBack,
            icon: const Icon(LucideIcons.arrowLeft, size: 14),
            label: const Text('Back to Meetings'),
          ),
        ),
        const SizedBox(height: 8),
        ThemedSectionCard(
          title: meeting.cpName,
          subtitle: '${meeting.meetingId} • ${meeting.date}',
          accentGradient: AppTheme.sourcingMeetingsGradient,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onReschedule,
                      icon: const Icon(LucideIcons.refreshCw, size: 13),
                      label: const Text('Reschedule'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onCancel,
                      icon: const Icon(LucideIcons.xCircle, size: 13),
                      label: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: onComplete,
                      icon: const Icon(LucideIcons.checkCircle, size: 13),
                      label: const Text('Complete'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.emerald500,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: SourcingInfoRow(
                      icon: LucideIcons.clock3,
                      label: 'Time',
                      value: '${meeting.time} (${meeting.duration})',
                    ),
                  ),
                  SourcingStatusBadge(label: statusLabel, color: statusColor),
                ],
              ),
              SourcingInfoRow(
                icon: LucideIcons.phone,
                label: 'Mobile',
                value: meeting.mobile,
              ),
              SourcingInfoRow(
                icon: LucideIcons.mail,
                label: 'Email',
                value: meeting.email,
              ),
              SourcingInfoRow(
                icon: LucideIcons.mapPin,
                label: 'Location',
                value: meeting.location,
              ),
              SourcingInfoRow(
                icon: LucideIcons.mapPin,
                label: 'Address',
                value: '${meeting.fullAddress} (${meeting.pinCode})',
              ),
              SourcingInfoRow(
                icon: LucideIcons.user,
                label: 'Scheduled By',
                value: meeting.scheduledBy,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ThemedSectionCard(
          title: 'Meeting Purpose',
          subtitle: 'Agenda and notes',
          accentGradient: AppTheme.sourcingMeetingsGradient,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: meeting.reasons
                    .map(
                      (reason) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.emerald500.withAlpha(14),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          reason,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.emerald500,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 12),
              Text(
                meeting.description,
                style: TextStyle(
                  fontSize: 11,
                  color: AppTheme.textPrimaryOf(context),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                meeting.notes,
                style: TextStyle(
                  fontSize: 10,
                  color: AppTheme.textSecondaryOf(context),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SourcingScaffold extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;

  const _SourcingScaffold({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.backgroundOf(context),
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SourcingHeader(title: title, subtitle: subtitle),
              const SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: child,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
