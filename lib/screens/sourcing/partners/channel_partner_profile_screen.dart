// ignore_for_file: unused_element
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../models/sourcing/sourcing_entities.dart';
import '../../../services/sourcing_action_service.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/sourcing/sourcing_widgets.dart';
import '../../../widgets/navHeader/header_card.dart' as nav;
import '../../../widgets/sourcing/card/main_card_detail_section.dart';
import '../../../widgets/sourcing/card/sub_card_detail_section.dart';
import '../../../widgets/sourcing/partners/partner_activities_tab_widget.dart';

class SourcingChannelPartnerProfileScreen extends StatelessWidget {
  final ChannelPartnerModel partner;

  String _formatDate(String dateStr) {
    if (dateStr.isEmpty) return '-';
    try {
      final parts = dateStr.split('-');
      if (parts.length == 3 && parts[0].length == 4) {
        final year = parts[0];
        final month = int.tryParse(parts[1]) ?? 1;
        final day = int.tryParse(parts[2]) ?? 1;
        return '$month/$day/$year';
      }

      final slashParts = dateStr.split('/');
      if (slashParts.length == 3) {
        final month = int.tryParse(slashParts[0]) ?? 1;
        final day = int.tryParse(slashParts[1]) ?? 1;
        final year = slashParts[2];
        return '$month/$day/$year';
      }

      final parsed = DateTime.tryParse(dateStr);
      if (parsed != null) {
        return '${parsed.month}/${parsed.day}/${parsed.year}';
      }
    } catch (_) {}
    return dateStr;
  }

  const SourcingChannelPartnerProfileScreen({super.key, required this.partner});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppTheme.minicardOf(context),
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 100),
                  child: Column(
                    children: [
                      nav.HeaderCard(
                        screenTitle: 'Partner Profile',
                        entityName: partner.name,
                        entityId: partner.id,
                        statusText: AppTheme.partnerStatusLabel(partner.status),
                        statusTextColor: AppTheme.partnerStatusColor(
                          partner.status,
                        ),
                        statusBgColor: AppTheme.partnerStatusBackgroundColor(
                          partner.status,
                        ),
                        statusBorderColor: AppTheme.partnerStatusColor(
                          partner.status,
                        ).withAlpha(80),
                        badgeText: partner.partnerType,
                        badgeIcon:
                            partner.partnerType.toLowerCase() == 'associates'
                            ? LucideIcons.building
                            : LucideIcons.user,
                        phone: partner.phone,
                        email: partner.email,
                        address: partner.address.isNotEmpty
                            ? partner.address
                            : partner.city,
                        onEditPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Edit action triggered'),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 14),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 0),
                        child: Column(
                          children: [
                            // Stats Grid
                            _buildStatsGrid(context),

                            const SizedBox(height: 12),

                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppTheme.cardOf(context),
                                border: Border(
                                  bottom: BorderSide(
                                    color: AppTheme.borderOf(
                                      context,
                                    ).withAlpha(50),
                                    width: 1,
                                  ),
                                ),
                              ),
                              child: TabBar(
                                labelColor: const Color(0xFF2563EB),
                                unselectedLabelColor: const Color(0xFF64748B),
                                labelStyle: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                                unselectedLabelStyle: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                                indicatorColor: const Color(0xFF2563EB),
                                indicatorSize: TabBarIndicatorSize.tab,
                                indicatorWeight: 3.0,
                                dividerColor: Colors.transparent,
                                isScrollable: true,
                                tabAlignment: TabAlignment.start,
                                physics: const ClampingScrollPhysics(),
                                tabs: const [
                                  Tab(text: 'Profile'),
                                  Tab(text: 'Activities'),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),

                            // Tab Content
                            _buildTabContent(context),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent(BuildContext context) {
    return Builder(
      builder: (context) {
        final tabController = DefaultTabController.of(context);

        return AnimatedBuilder(
          animation: tabController,
          builder: (context, _) {
            final index = tabController.index.clamp(0, 1);
            return AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: KeyedSubtree(
                key: ValueKey(index),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _tabContentForIndex(context, index),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _tabContentForIndex(BuildContext context, int index) {
    switch (index) {
      case 0:
        return _buildProfileTab(context);
      case 1:
        return _buildActivityTab(context);
      default:
        return _buildProfileTab(context);
    }
  }

  Widget _buildProfileHeaderCard(BuildContext context, String initials) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context).withAlpha(235),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.emerald500.withAlpha(70)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withAlpha(14),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: AppTheme.sourcingPartnersGradient,
                    ),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.sourcingPartners.withAlpha(60),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      initials.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              partner.name,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.textPrimaryOf(context),
                              ),
                            ),
                          ),
                          SourcingCircleIconButton(
                            icon: LucideIcons.edit,
                            size: 28,
                            iconColor: AppTheme.rose500,
                            onTap: () {},
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.partnerTypeBackgroundColor(
                            partner.partnerType,
                          ),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: AppTheme.partnerTypeBorderColor(
                              partner.partnerType,
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              partner.partnerType.toLowerCase() == 'associates'
                                  ? LucideIcons.building
                                  : LucideIcons.user,
                              size: 10,
                              color: AppTheme.partnerTypeColor(
                                partner.partnerType,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              partner.partnerType.toUpperCase(),
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.partnerTypeColor(
                                  partner.partnerType,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            LucideIcons.mapPin,
                            size: 12,
                            color: AppTheme.rose500,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              partner.city,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11,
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
            const SizedBox(height: 16),
            // Actions
            Row(
              children: [
                Expanded(
                  child: _buildHeaderActionPill(
                    context,
                    icon: LucideIcons.phone,
                    label: 'Call',
                    color: AppTheme.emerald500,
                    onTap: () =>
                        SourcingActionService.makeCall(context, partner.phone),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildHeaderActionPill(
                    context,
                    icon: LucideIcons.mail,
                    label: 'Email',
                    color: AppTheme.blue500,
                    onTap: () => SourcingActionService.sendMail(
                      context,
                      email: partner.email,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildHeaderActionPill(
                    context,
                    icon: LucideIcons.messageCircle,
                    label: 'WhatsApp',
                    color: Colors.green,
                    onTap: () => SourcingActionService.openWhatsApp(
                      context,
                      phone: partner.phone,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderActionPill(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: color.withAlpha(15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color.withAlpha(80), width: 1.5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 12, color: color),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            context,
            icon: LucideIcons.eye,
            value: '${partner.siteVisits}',
            label: 'VISITS',
            color: AppTheme.blue500,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildStatCard(
            context,
            icon: LucideIcons.calendar,
            value: '${partner.bookings}',
            label: 'BOOKINGS',
            color: AppTheme.emerald500,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildStatCard(
            context,
            icon: LucideIcons.briefcase,
            value: partner.revenue,
            label: 'REVENUE',
            color: AppTheme.violet500,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildStatCard(
            context,
            icon: LucideIcons.award,
            value: '${partner.visitRate.toStringAsFixed(1)}%',
            label: 'CONV',
            color: AppTheme.amber500,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context).withAlpha(180),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withAlpha(30)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: AppTheme.textPrimaryOf(context),
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.w700,
              color: AppTheme.textSecondaryOf(context),
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileTab(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        children: [
          MainCardDetailSection(
            icon: LucideIcons.user,
            title: 'Personal Details',
            gradient: LinearGradient(colors: AppTheme.emeraldToTeal),
            children: [
              SubCardDetailSection(
                label: 'Full Name',
                value: partner.name,
                icon: LucideIcons.user,
                iconColor: AppTheme.violet500,
                fullWidth: true,
              ),
              const SizedBox(width: 8),
              SubCardDetailSection(
                label: 'Mobile',
                value: partner.phone,
                icon: LucideIcons.smartphone,
                iconColor: AppTheme.blue500,
                isLink: true,
              ),

              const SizedBox(width: 8),
              SubCardDetailSection(
                label: 'Email',
                value: partner.email,
                icon: LucideIcons.mail,
                iconColor: AppTheme.rose500,
                isLink: true,
              ),

              const SizedBox(width: 8),
              SubCardDetailSection(
                label: 'Gender',
                value: partner.gender,
                icon: LucideIcons.users,
                iconColor: AppTheme.amber500,
              ),

              const SizedBox(width: 8),
              SubCardDetailSection(
                label: 'Date Of Birth',
                value: _formatDate(partner.dateOfBirth),
                icon: LucideIcons.calendar,
                iconColor: Colors.teal,
              ),
            ],
          ),
          const SizedBox(height: 16),
          MainCardDetailSection(
            icon: LucideIcons.settings,
            title: 'Configuration',
            gradient: LinearGradient(colors: AppTheme.violetToPurple),
            children: [
              _buildCompactConfigCard(
                context,
                label: 'Partner Type',
                value: partner.partnerType,
                icon: partner.partnerType.toLowerCase() == 'freelancer'
                    ? LucideIcons.user
                    : LucideIcons.building,
                color: AppTheme.violet500,
              ),
              const SizedBox(height: 8),
              SubCardDetailSection(
                label: 'Channel Partner Type',
                value: partner.brokerType,
              ),

              const SizedBox(width: 8),

              SubCardDetailSection(
                label: 'Assigned To',
                value: partner.assignedTo,
              ),

              const SizedBox(width: 8),
              _buildPlanCard(
                context,
                label: 'Channel Partner Plan',
                value: partner.brokerPlan,
                icon: LucideIcons.award,
                color: AppTheme.amber500,
              ),
              const SizedBox(height: 8),
              SubCardDetailSection(label: 'RERA NUMBER', value: partner.reraNo),

              const SizedBox(width: 8),
              SubCardDetailSection(label: 'GST NUMBER', value: partner.gstNo),
            ],
          ),
          const SizedBox(height: 16),
          MainCardDetailSection(
            icon: LucideIcons.smartphone,
            title: 'Access Control',
            gradient: LinearGradient(colors: AppTheme.cyanToBlue),
            children: [
              _buildAccessStatusCard(
                context,
                label: 'Mobile App Access',
                value: partner.mobileAccess ? 'Enabled' : 'Disabled',
                isEnabled: partner.mobileAccess,
                icon: LucideIcons.smartphone,
                color: partner.mobileAccess
                    ? AppTheme.emerald500
                    : AppTheme.rose500,
              ),
            ],
          ),
          const SizedBox(height: 16),
          MainCardDetailSection(
            icon: LucideIcons.creditCard,
            title: 'Identity Documents',
            gradient: LinearGradient(colors: AppTheme.violetToPurple),
            children: [
              SubCardDetailSection(
                label: 'Aadhaar Number',
                value: partner.aadhaarNo,
                icon: LucideIcons.creditCard,
                iconColor: AppTheme.blue500,
              ),

              const SizedBox(width: 8),
              SubCardDetailSection(
                label: 'Pan Number',
                value: partner.panNo,
                icon: LucideIcons.hash,
                iconColor: AppTheme.amber500,
              ),
            ],
          ),
          const SizedBox(height: 16),
          MainCardDetailSection(
            icon: LucideIcons.fileText,
            title: 'Documents',
            gradient: const LinearGradient(
              colors: [AppTheme.emerald500, AppTheme.emerald500],
            ),
            children: [
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1.45,
                children: [
                  _buildDocStatusCard(
                    context,
                    label: 'RERA Certificate',
                    status: partner.reraUploaded ? 'Uploaded' : 'Pending',
                    icon: LucideIcons.shield,
                    color: AppTheme.emerald500,
                  ),
                  _buildDocStatusCard(
                    context,
                    label: 'Pan Card',
                    status: partner.panUploaded ? 'Uploaded' : 'Pending',
                    icon: LucideIcons.creditCard,
                    color: AppTheme.rose500,
                  ),
                  _buildDocStatusCard(
                    context,
                    label: 'Aadhaar Card',
                    status: partner.aadhaarUploaded ? 'Uploaded' : 'Pending',
                    icon: LucideIcons.creditCard,
                    color: AppTheme.blue500,
                  ),
                  _buildDocStatusCard(
                    context,
                    label: 'Address Proof',
                    status: partner.addressProofUploaded
                        ? 'Uploaded'
                        : 'Pending',
                    icon: LucideIcons.fileText,
                    color: AppTheme.sourcingDashboard,
                  ),
                  _buildDocStatusCard(
                    context,
                    label: 'Cancelled Cheque',
                    status: partner.chequeUploaded ? 'Uploaded' : 'Pending',
                    icon: LucideIcons.fileText,
                    color: AppTheme.violet500,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          MainCardDetailSection(
            icon: LucideIcons.mapPin,
            title: 'Address Information',
            gradient: const LinearGradient(
              colors: [AppTheme.amber500, AppTheme.amber500],
            ),
            children: [
              SubCardDetailSection(
                label: 'Full Address',
                value: partner.address,
                fullWidth: true,
              ),
              const SizedBox(width: 8),
              SubCardDetailSection(
                label: 'Locality',
                value: partner.locality.isEmpty
                    ? partner.city
                    : partner.locality,
              ),

              const SizedBox(width: 8),
              SubCardDetailSection(label: 'City', value: partner.city),
              const SizedBox(width: 8),
              const SizedBox(width: 8),
              SubCardDetailSection(label: 'State', value: partner.state),
              const SizedBox(width: 8),
              SubCardDetailSection(label: 'Pin Code', value: partner.pinCode),
              const SizedBox(width: 8),
              SubCardDetailSection(
                label: 'Country',
                value: partner.country,
                fullWidth: true,
              ),
            ],
          ),
          const SizedBox(height: 16),
          MainCardDetailSection(
            icon: LucideIcons.briefcase,
            title: 'Business Details',
            gradient: const LinearGradient(
              colors: [AppTheme.blue500, AppTheme.blue500],
            ),
            children: [
              SubCardDetailSection(
                label: 'Channel Partner Type',
                value: partner.brokerType,
              ),

              const SizedBox(width: 8),

              SubCardDetailSection(
                label: 'Assigned To',
                value: partner.assignedTo,
              ),
              const SizedBox(width: 8),
              _buildPlanCard(
                context,
                label: 'Channel Partner Plan',
                value: partner.brokerPlan,
                icon: LucideIcons.award,
                color: AppTheme.amber500,
              ),
            ],
          ),
          const SizedBox(height: 16),
          MainCardDetailSection(
            icon: LucideIcons.building,
            title: 'Assigned Projects',
            gradient: LinearGradient(colors: AppTheme.cyanToBlue),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.start,
                  children: partner.projects
                      .map(
                        (project) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.cyan500.withAlpha(14),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: AppTheme.cyan500.withAlpha(36),
                            ),
                          ),
                          child: Text(
                            project,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.blue600,
                             ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          MainCardDetailSection(
            icon: LucideIcons.landmark,
            title: 'Banking Information',
            gradient: LinearGradient(colors: AppTheme.emeraldToGreen),
            children: [
              SubCardDetailSection(
                label: 'Bank Name',
                value: partner.bankName,
                icon: LucideIcons.landmark,
                iconColor: AppTheme.blue500,
              ),

              const SizedBox(width: 8),
              SubCardDetailSection(
                label: 'Branch',
                value: partner.branch,
                icon: LucideIcons.mapPin,
                iconColor: AppTheme.violet500,
              ),

              const SizedBox(width: 8),
              SubCardDetailSection(
                label: 'Account Number',
                value: partner.accountNumber,
                icon: LucideIcons.hash,
                iconColor: AppTheme.emerald500,
              ),

              const SizedBox(width: 8),
              SubCardDetailSection(
                label: 'IFSC Code',
                value: partner.ifscCode,
                icon: LucideIcons.fileText,
                iconColor: AppTheme.amber500,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCompactConfigCard(
    BuildContext context, {
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withAlpha(12), color.withAlpha(5)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withAlpha(34)),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withAlpha(20),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: color),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 8,
                  fontWeight: FontWeight.w700,
                  color: color.withAlpha(180),
                  letterSpacing: 0.5,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard(
    BuildContext context, {
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withAlpha(15), color.withAlpha(5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withAlpha(40)),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withAlpha(25),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    color: color.withAlpha(200),
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccessStatusCard(
    BuildContext context, {
    required String label,
    required String value,
    required bool isEnabled,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withAlpha(15), color.withAlpha(5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withAlpha(40)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.withAlpha(25),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 20, color: color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                        color: color.withAlpha(200),
                        letterSpacing: 0.5,
                      ),
                    ),
                    Text(
                      value,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: color,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withAlpha(20),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: color.withAlpha(40)),
                ),
                child: Text(
                  isEnabled ? 'ACTIVE' : 'OFF',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
          if (isEnabled) ...[
            const SizedBox(height: 12),
            const Divider(color: Color(0x3010B981), height: 1),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 4.5,
              children: [
                _buildAccessFeature('Push notifications', color),
                _buildAccessFeature('Real-time analytics', color),
                _buildAccessFeature('In-app messaging', color),
                _buildAccessFeature('Quick lead submissions', color),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAccessFeature(String label, Color color) {
    return Row(
      children: [
        Icon(LucideIcons.check, size: 12, color: color),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: color.withAlpha(180),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildDocStatusCard(
    BuildContext context, {
    required String label,
    required String status,
    required IconData icon,
    required Color color,
  }) {
    final bool isUploaded = status.toLowerCase() == 'uploaded';
    final Color statusColor = isUploaded
        ? AppTheme.emerald500
        : AppTheme.sourcingDashboard;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context).withAlpha(220),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isUploaded
              ? AppTheme.emerald500.withAlpha(40)
              : AppTheme.amber500.withAlpha(40),
          width: 1.1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: color.withAlpha(15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 14, color: color),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label.replaceAll(' ', '\n'),
                  maxLines: 2,
                  overflow: TextOverflow.fade,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textSecondaryOf(context),
                    letterSpacing: 0.35,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: statusColor.withAlpha(16),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: statusColor.withAlpha(58)),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    color: statusColor,
                  ),
                ),
              ),
              if (isUploaded)
                Row(
                  children: [
                    Icon(LucideIcons.eye, size: 12, color: AppTheme.blue500),
                    const SizedBox(width: 4),
                    Icon(
                      LucideIcons.download,
                      size: 12,
                      color: AppTheme.emerald500,
                    ),
                  ],
                )
              else
                Icon(
                  LucideIcons.upload,
                  size: 12,
                  color: AppTheme.textSecondaryOf(context),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActivityTab(BuildContext context) {
    return PartnerActivitiesTabWidget(partnerName: partner.name);
  }
}
