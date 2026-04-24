import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../models/sourcing/sourcing_entities.dart';
import '../../services/sourcing_action_service.dart';
import '../../theme/app_theme.dart';

class OnboardingProfileScreen extends StatefulWidget {
  final OnboardingRequestModel request;

  const OnboardingProfileScreen({super.key, required this.request});

  @override
  State<OnboardingProfileScreen> createState() =>
      _OnboardingProfileScreenState();
}

class _OnboardingProfileScreenState extends State<OnboardingProfileScreen> {
  int _activeTabIndex = 0;

  bool get _isFirm => widget.request.type == 'CP Firm';
  bool get _isPending => widget.request.status == 'Pending Review';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(bottom: _isPending ? 110 : 24),
                child: Column(
                  children: [
                    _buildProfileCard(context),
                    _buildSubmissionInfo(context),
                    _buildTabs(context),
                    _buildTabContent(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _isPending ? _buildStickyFooter(context) : null,
    );
  }

  Widget _buildHeader(BuildContext context) {
    final statusColor = _statusColor(widget.request.status);
    final statusIcon = _statusIcon(widget.request.status);

    return Container(
      padding: const EdgeInsets.fromLTRB(8, 8, 12, 8),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        border: Border(
          bottom: BorderSide(color: AppTheme.borderOf(context).withAlpha(70)),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(LucideIcons.arrowLeft, color: Color(0xFF475569)),
            onPressed: () => Navigator.of(context).pop(),
          ),
           Text(
            'Onboarding Review',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimaryOf(context),
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withAlpha(20),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: statusColor.withAlpha(80)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(statusIcon, size: 12, color: statusColor),
                const SizedBox(width: 4),
                Text(
                  widget.request.status,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: statusColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    final initials = widget.request.firmName
        .split(' ')
        .where((s) => s.isNotEmpty)
        .take(2)
        .map((s) => s[0].toUpperCase())
        .join();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.cardOf(context),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFA7F3D0).withAlpha(140)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(18),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: _isFirm
                            ? const [Color(0xFF10B981), Color(0xFF0D9488)]
                            : const [Color(0xFF334155), Color(0xFF1E293B)],
                      ),
                    ),
                    alignment: Alignment.center,
                    child: _isFirm
                        ? const Icon(
                            LucideIcons.building2,
                            color: Colors.white,
                            size: 24,
                          )
                        : Text(
                            initials.isEmpty ? 'U' : initials,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.request.firmName,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.textPrimaryOf(context),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: _isFirm
                                ? const Color(0xFFF0FDFA)
                                : const Color(0xFFECFDF5),
                            borderRadius: BorderRadius.circular(7),
                            border: Border.all(
                              color: _isFirm
                                  ? const Color(0xFF99F6E4)
                                  : const Color(0xFFA7F3D0),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _isFirm
                                    ? LucideIcons.building2
                                    : LucideIcons.users,
                                size: 12,
                                color: _isFirm
                                    ? const Color(0xFF0F766E)
                                    : const Color(0xFF047857),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                widget.request.type,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: _isFirm
                                      ? const Color(0xFF0F766E)
                                      : const Color(0xFF047857),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(
                              LucideIcons.mapPin,
                              size: 13,
                              color: Color(0xFFFB7185),
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                '${widget.request.address}, ${widget.request.city}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.textSecondaryOf(context),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _contactButton(
                      icon: LucideIcons.phone,
                      label: 'Call',
                      color: const Color(0xFF059669),
                      onTap: () => SourcingActionService.makeCall(
                        context,
                        widget.request.contactPhone,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _contactButton(
                      icon: LucideIcons.mail,
                      label: 'Email',
                      color: const Color(0xFF4F46E5),
                      onTap: () => SourcingActionService.sendMail(
                        context,
                        email: widget.request.contactEmail,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _contactButton(
                      icon: LucideIcons.messageCircle,
                      label: 'WhatsApp',
                      color: const Color(0xFF16A34A),
                      onTap: () => SourcingActionService.openWhatsApp(
                        context,
                        phone: widget.request.contactPhone,
                        message: 'Hi ${widget.request.firmName}',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _contactButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          color: color.withAlpha(20),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: color.withAlpha(90), width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubmissionInfo(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppTheme.cardOf(context),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.borderOf(context).withAlpha(70)),
        ),
        child: Row(
          children: [
            Expanded(
              child: _submissionTile(
                icon: LucideIcons.user,
                label: 'Submitted By',
                value: widget.request.createdBy,
                alignRight: false,
              ),
            ),
            Expanded(
              child: _submissionTile(
                icon: LucideIcons.calendar,
                label: 'Submitted On',
                value: widget.request.createdOn,
                alignRight: true,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _submissionTile({
    required IconData icon,
    required String label,
    required String value,
    required bool alignRight,
  }) {
    return Row(
      mainAxisAlignment: alignRight
          ? MainAxisAlignment.end
          : MainAxisAlignment.start,
      children: [
        Icon(icon, size: 14, color: const Color(0xFF94A3B8)),
        const SizedBox(width: 6),
        Flexible(
          child: Column(
            crossAxisAlignment: alignRight
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style:  TextStyle(
                  fontSize: 9,
                  color: AppTheme.textSecondaryOf(context),
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                textAlign: alignRight ? TextAlign.right : TextAlign.left,
                style:  TextStyle(
                  fontSize: 12,
                  color:AppTheme.textSecondaryOf(context),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTabs(BuildContext context) {
    const tabs = ['Details', 'Identity', 'Documents', 'Banking'];

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 0),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppTheme.cardOf(context).withAlpha(150),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.borderOf(context).withAlpha(60)),
        ),
        child: Row(
          children: List.generate(tabs.length, (index) {
            final isActive = index == _activeTabIndex;
            return Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () => setState(() => _activeTabIndex = index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    
                    color: isActive
                        ?  AppTheme.sourcingCpFirms
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(999),
                   /*  border: isActive
                        ? Border.all(color: const Color(0xFF1E293B), width: 1.2)
                        : Border.all(color: Colors.transparent), */
                  ),
                  child: Text(
                    tabs[index],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: isActive
                          ? !AppTheme.isDark(context)
                              ? const Color(0xFFF8FAFC)
                              : const Color(0xFF1E293B)
                          : const Color(0xFF64748B),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildTabContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      child: switch (_activeTabIndex) {
        0 => _detailsTab(),
        1 => _identityTab(),
        2 => _documentsTab(),
        _ => _bankingTab(),
      },
    );
  }

  Widget _detailsTab() {
    return Column(
      children: [
        _sectionCard(
          title: _isFirm ? 'Firm Details' : 'Personal Details',
          icon: LucideIcons.user,
          iconColor: const Color(0xFF8B5CF6),
          child: _fieldWrap([
            _fieldCard(
              label: 'Full Name',
              value: widget.request.firmName,
              icon: LucideIcons.user,
              iconColor: const Color(0xFFA78BFA),
              iconBgColor: const Color(0xFFEDE9FE),
              fullWidth: true,
            ),
            _fieldCard(
              label: 'Mobile',
              value: widget.request.contactPhone,
              icon: LucideIcons.smartphone,
              iconColor: const Color(0xFF60A5FA),
              iconBgColor: const Color(0xFFDBEAFE),
            ),
            _fieldCard(
              label: 'Email',
              value: widget.request.contactEmail,
              icon: LucideIcons.mail,
              iconColor: const Color(0xFFFB7185),
              iconBgColor: const Color(0xFFFFE4E6),
              isLink: true,
            ),
            if (!_isFirm) ...[
              _fieldCard(
                label: 'Gender',
                value: widget.request.gender,
                icon: LucideIcons.users,
                iconColor: const Color(0xFFF59E0B),
                iconBgColor: const Color(0xFFFEF3C7),
              ),
              _fieldCard(
                label: 'Date of Birth',
                value: widget.request.dob,
                icon: LucideIcons.calendar,
                iconColor: const Color(0xFF2DD4BF),
                iconBgColor: const Color(0xFFCCFBF1),
              ),
            ],
            if (_isFirm && widget.request.contactPerson.isNotEmpty)
              _fieldCard(
                label: 'Contact Person',
                value: widget.request.contactPerson,
                icon: LucideIcons.user,
                iconColor: const Color(0xFFF59E0B),
                iconBgColor: const Color(0xFFFEF3C7),
              ),
            if (_isFirm && widget.request.website.isNotEmpty)
              _fieldCard(
                label: 'Website',
                value: widget.request.website,
                icon: LucideIcons.globe,
                iconColor: const Color(0xFF14B8A6),
                iconBgColor: const Color(0xFFCCFBF1),
                isLink: true,
              ),
          ]),
        ),
        const SizedBox(height: 10),
        _sectionCard(
          title: 'Address',
          icon: LucideIcons.mapPin,
          iconColor: const Color(0xFFF43F5E),
          child: _fieldWrap([
            _fieldCard(
              label: 'Address',
              value: widget.request.address,
              icon: LucideIcons.mapPin,
              iconColor: const Color(0xFFFB7185),
              iconBgColor: const Color(0xFFFFE4E6),
              fullWidth: true,
            ),
            _fieldCard(label: 'City', value: widget.request.city),
            _fieldCard(label: 'State', value: widget.request.state),
            _fieldCard(
              label: 'PIN Code',
              value: widget.request.pinCode,
              fullWidth: true,
            ),
          ]),
        ),
      ],
    );
  }

  Widget _identityTab() {
    return _sectionCard(
      title: 'Identity & Registration',
      icon: LucideIcons.shield,
      iconColor: const Color(0xFF8B5CF6),
      child: _fieldWrap([
        if (!_isFirm)
          _fieldCard(
            label: 'Aadhaar Number',
            value: widget.request.aadhaar,
            icon: LucideIcons.creditCard,
            iconColor: const Color(0xFF60A5FA),
            iconBgColor: const Color(0xFFDBEAFE),
            fullWidth: true,
          ),
        _fieldCard(
          label: 'PAN Number',
          value: widget.request.pan,
          icon: LucideIcons.hash,
          iconColor: const Color(0xFFF59E0B),
          iconBgColor: const Color(0xFFFEF3C7),
        ),
        _fieldCard(
          label: 'RERA Number',
          value: widget.request.rera,
          icon: LucideIcons.shield,
          iconColor: const Color(0xFFA78BFA),
          iconBgColor: const Color(0xFFEDE9FE),
        ),
        _fieldCard(
          label: 'GST Number',
          value: widget.request.gstNo,
          icon: LucideIcons.hash,
          iconColor: const Color(0xFF34D399),
          iconBgColor: const Color(0xFFD1FAE5),
          fullWidth: true,
        ),
      ]),
    );
  }

  Widget _documentsTab() {
    final docs = [
      if (!_isFirm) {'name': 'Aadhaar Card', 'uploaded': true},
      {'name': 'PAN Card', 'uploaded': true},
      {'name': 'RERA Certificate', 'uploaded': true},
      {'name': 'GST Certificate', 'uploaded': _isFirm},
    ];

    return _sectionCard(
      title: 'Uploaded Documents',
      icon: LucideIcons.fileText,
      iconColor: const Color(0xFF10B981),
      child: Column(
        children: docs.map((doc) {
          final isUploaded = doc['uploaded'] == true;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: isUploaded
                          ? const Color(0xFFD1FAE5)
                          : const Color(0xFFFEF3C7),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      LucideIcons.fileText,
                      size: 16,
                      color: isUploaded
                          ? const Color(0xFF059669)
                          : const Color(0xFFD97706),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doc['name']! as String,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF334155),
                          ),
                        ),
                        Text(
                          isUploaded ? 'Uploaded' : 'Pending',
                          style: TextStyle(
                            fontSize: 10,
                            color: isUploaded
                                ? const Color(0xFF059669)
                                : const Color(0xFFD97706),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isUploaded) ...[
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        LucideIcons.eye,
                        size: 16,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        LucideIcons.download,
                        size: 16,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _bankingTab() {
    return _sectionCard(
      title: 'Banking Details',
      icon: LucideIcons.briefcase,
      iconColor: const Color(0xFF3B82F6),
      child: _fieldWrap([
        _fieldCard(
          label: 'Bank Name',
          value: widget.request.bankName,
          icon: LucideIcons.briefcase,
          iconColor: const Color(0xFF60A5FA),
          iconBgColor: const Color(0xFFDBEAFE),
          fullWidth: true,
        ),
        _fieldCard(
          label: 'Account Number',
          value: widget.request.accountNumber,
          icon: LucideIcons.hash,
          iconColor: const Color(0xFFA78BFA),
          iconBgColor: const Color(0xFFEDE9FE),
        ),
        _fieldCard(
          label: 'IFSC Code',
          value: widget.request.ifscCode,
          icon: LucideIcons.shield,
          iconColor: const Color(0xFF34D399),
          iconBgColor: const Color(0xFFD1FAE5),
        ),
        _fieldCard(
          label: 'Branch',
          value: widget.request.branch,
          icon: LucideIcons.mapPin,
          iconColor: const Color(0xFFFB7185),
          iconBgColor: const Color(0xFFFFE4E6),
          fullWidth: true,
        ),
      ]),
    );
  }

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required Color iconColor,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: iconColor.withAlpha(90)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: iconColor),
              const SizedBox(width: 6),
              Text(
                title,
                style:  TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimaryOf(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  Widget _fieldWrap(List<Widget> children) {
    final width = MediaQuery.of(context).size.width;
    final itemWidth = (width - 44) / 2;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: children.map((child) {
        if (child is _FieldCardSlot && child.fullWidth) {
          return SizedBox(width: width - 48, child: child.child);
        }
        if (child is _FieldCardSlot) {
          return SizedBox(width: itemWidth, child: child.child);
        }
        return child;
      }).toList(),
    );
  }

  Widget _fieldCard({
    required String label,
    required String value,
    IconData? icon,
    bool isLink = false,
    bool fullWidth = false,
    Color iconColor = const Color(0xFF64748B),
    Color iconBgColor = const Color(0xFFE2E8F0),
  }) {
    final card = Container(
      padding:  EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppTheme.minicardOf(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color:  Color(0xFFE2E8F0).withAlpha(70)),
        boxShadow: [
      BoxShadow(
        color: Colors.black.withAlpha(30),
        blurRadius: 10,
        offset: Offset(0, 4),
      ),
    ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null)
            Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 14, color: iconColor),
            ),
          if (icon != null) const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style:  TextStyle(
                    fontSize: 9,
                    color: AppTheme.textPrimaryOf(context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value.isEmpty ? '-' : value,
                  style: TextStyle(
                    fontSize: 12,
                    color: isLink
                        ? const Color(0xFF2563EB)
                        : AppTheme.textPrimaryOf(context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return _FieldCardSlot(fullWidth: fullWidth, child: card);
  }

  Widget _buildStickyFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        border: Border(
          top: BorderSide(color: AppTheme.borderOf(context).withAlpha(70)),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(LucideIcons.xCircle, size: 16),
              label: const Text('Reject'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFFDC2626),
                side: const BorderSide(color: Color(0xFFFCA5A5), width: 1.5),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(LucideIcons.checkCircle, size: 16),
              label: const Text('Approve'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF10B981),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Approved':
      case 'Active':
        return const Color(0xFF059669);
      case 'Rejected':
      case 'Blocked':
        return const Color(0xFFDC2626);
      case 'Inactive':
      case 'Agreement Review':
        return const Color(0xFF64748B);
      default:
        return const Color(0xFFD97706);
    }
  }

  IconData _statusIcon(String status) {
    switch (status) {
      case 'Approved':
      case 'Active':
        return LucideIcons.checkCircle;
      case 'Rejected':
      case 'Blocked':
        return LucideIcons.xCircle;
      default:
        return LucideIcons.clock3;
    }
  }
}

class _FieldCardSlot extends StatelessWidget {
  final bool fullWidth;
  final Widget child;

  const _FieldCardSlot({required this.fullWidth, required this.child});

  @override
  Widget build(BuildContext context) => child;
}
