import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../models/sourcing/sourcing_entities.dart';
import '../../services/sourcing_action_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/sourcing/sourcing_widgets.dart';

class SourcingCpFirmProfileScreen extends StatelessWidget {
  final CPFirmModel firm;

  const SourcingCpFirmProfileScreen({super.key, required this.firm});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppTheme.backgroundOf(context),
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(
                      LucideIcons.arrowLeft,
                      color: Color(0xFF475569),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  Expanded(
                    child: SourcingHeader(
                      title: 'Firm Profile',
                      subtitle: 'Detailed CP firm information',
                      icon: LucideIcons.building2,
                      iconColor: AppTheme.sourcingCpFirms,
                      iconGradient: AppTheme.sourcingCpFirmsGradient,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 100),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            // Profile Header Card
                            _buildProfileHeaderCard(context),

                            const SizedBox(height: 12),

                            // Stats Grid
                            _buildStatsGrid(context),

                            const SizedBox(height: 12),

                            // Tabs List
                            Container(
                              height: 48,
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: AppTheme.cardOf(context).withAlpha(150),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: AppTheme.borderOf(
                                    context,
                                  ).withAlpha(60),
                                ),
                              ),
                              child: TabBar(
                                indicator: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: AppTheme.sourcingCpFirms,

                                  /*  gradient: LinearGradient(
                                    colors: AppTheme.sourcingCpFirmsGradient,
                                  ), */
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppTheme.sourcingCpFirms.withAlpha(
                                        80,
                                      ),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                labelColor: Colors.white,
                                unselectedLabelColor: AppTheme.textSecondaryOf(
                                  context,
                                ),
                                labelStyle: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                                unselectedLabelStyle: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                                indicatorSize: TabBarIndicatorSize.tab,
                                dividerColor: Colors.transparent,
                                tabs: const [
                                  Tab(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(LucideIcons.building2, size: 14),
                                        SizedBox(width: 8),
                                        Text('Profile'),
                                      ],
                                    ),
                                  ),
                                  Tab(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(LucideIcons.users, size: 14),
                                        SizedBox(width: 8),
                                        Text('Brokers'),
                                      ],
                                    ),
                                  ),
                                  Tab(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(LucideIcons.trendingUp, size: 14),
                                        SizedBox(width: 8),
                                        Text('Activity'),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),

                            // Tab Content (auto height based on selected tab)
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

  Widget _buildProfileHeaderCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.emerald500.withAlpha(40)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.emerald500.withAlpha(15),
            blurRadius: 10,
            offset: const Offset(0, 4),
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
                      colors: AppTheme.sourcingCpFirmsGradient,
                    ),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.sourcingCpFirms.withAlpha(60),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Icon(
                      LucideIcons.building2,
                      color: Colors.white,
                      size: 24,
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
                              firm.name,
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
                          color: AppTheme.emerald500.withAlpha(20),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: AppTheme.emerald500.withAlpha(40),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              LucideIcons.building2,
                              size: 10,
                              color: AppTheme.emerald500,
                            ),
                            const SizedBox(width: 4),
                            const Text(
                              'CP FIRM',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.emerald500,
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
                              firm.address,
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
                        SourcingActionService.makeCall(context, firm.phone),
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
                      email: firm.email,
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
                      phone: firm.phone,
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
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 4,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      childAspectRatio: 0.9,
      children: [
        _buildStatCard(
          context,
          icon: LucideIcons.eye,
          value: '${firm.siteVisits}',
          label: 'VISITS',
          color: AppTheme.blue500,
        ),
        _buildStatCard(
          context,
          icon: LucideIcons.calendar,
          value: '${firm.bookings}',
          label: 'BOOKINGS',
          color: AppTheme.emerald500,
        ),
        _buildStatCard(
          context,
          icon: LucideIcons.briefcase,
          value: firm.brokerage,
          label: 'BROKERAGE',
          color: AppTheme.violet500,
        ),
        _buildStatCard(
          context,
          icon: LucideIcons.award,
          value: '${firm.visitRate.toStringAsFixed(1)}%',
          label: 'CONV.',
          color: AppTheme.amber500,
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

  Widget _buildTabContent(BuildContext context) {
    return Builder(
      builder: (context) {
        final tabController = DefaultTabController.of(context);
        if (tabController == null) {
          return _buildProfileTab(context);
        }

        return AnimatedBuilder(
          animation: tabController,
          builder: (context, _) {
            final index = tabController.index.clamp(0, 2);
            return AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: KeyedSubtree(
                key: ValueKey(index),
                child: _tabContentForIndex(context, index),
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
        return _buildBrokersTab(context);
      case 2:
        return _buildActivityTab(context);
      default:
        return _buildProfileTab(context);
    }
  }

  Widget _buildProfileTab(BuildContext context) {
    return Column(
      children: [
        _buildDetailSection(
          context,
          icon: LucideIcons.user,
          title: 'Contact Details',
          gradient: LinearGradient(colors: AppTheme.emeraldToTeal),
          children: [
            _buildFieldCard(
              context,
              label: 'CONTACT PERSON',
              value: firm.contact,
              icon: LucideIcons.user,
              iconColor: AppTheme.violet500,
              fullWidth: true,
            ),
            Row(
              children: [
                Expanded(
                  child: _buildFieldCard(
                    context,
                    label: 'MOBILE',
                    value: firm.phone,
                    icon: LucideIcons.smartphone,
                    iconColor: AppTheme.blue500,
                    isLink: true,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildFieldCard(
                    context,
                    label: 'EMAIL',
                    value: firm.email,
                    icon: LucideIcons.mail,
                    iconColor: AppTheme.rose500,
                    isLink: true,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildDetailSection(
          context,
          icon: LucideIcons.shield,
          title: 'Identity & Registration',
          gradient: LinearGradient(colors: AppTheme.violetToPurple),
          children: [
            Row(
              children: [
                Expanded(
                  child: _buildFieldCard(
                    context,
                    label: 'GST NUMBER',
                    value: '27AABCU9603R1ZM',
                    icon: LucideIcons.hash,
                    iconColor: AppTheme.amber500,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildFieldCard(
                    context,
                    label: 'PAN NUMBER',
                    value: 'ABCDE1234F',
                    icon: LucideIcons.fileText,
                    iconColor: AppTheme.blue500,
                  ),
                ),
              ],
            ),
            _buildFieldCard(
              context,
              label: 'RERA NUMBER',
              value: 'A52000001234',
              icon: LucideIcons.award,
              iconColor: AppTheme.emerald500,
              fullWidth: true,
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildDetailSection(
          context,
          icon: LucideIcons.mapPin,
          title: 'Address',
          gradient: LinearGradient(colors: AppTheme.amberToOrange),
          children: [
            _buildFieldCard(
              context,
              label: 'FULL ADDRESS',
              value: firm.address,
              icon: LucideIcons.mapPin,
              iconColor: AppTheme.rose500,
              fullWidth: true,
            ),
            Row(
              children: [
                Expanded(
                  child: _buildFieldCard(
                    context,
                    label: 'CITY',
                    value: firm.city,
                    icon: LucideIcons.building2,
                    iconColor: AppTheme.indigo500,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildFieldCard(
                    context,
                    label: 'STATE',
                    value: firm.state,
                    icon: LucideIcons.globe,
                    iconColor: Colors.teal,
                  ),
                ),
              ],
            ),
            _buildFieldCard(
              context,
              label: 'PIN CODE',
              value: firm.pinCode,
              icon: LucideIcons.hash,
              iconColor: AppTheme.textSecondaryOf(context),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildDetailSection(
          context,
          icon: LucideIcons.landmark,
          title: 'Banking Details',
          gradient: LinearGradient(colors: AppTheme.cyanToBlue),
          children: [
            Row(
              children: [
                Expanded(
                  child: _buildFieldCard(
                    context,
                    label: 'BANK NAME',
                    value: 'HDFC Bank',
                    icon: LucideIcons.landmark,
                    iconColor: AppTheme.blue500,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildFieldCard(
                    context,
                    label: 'BRANCH',
                    value: 'Andheri East',
                    icon: LucideIcons.building2,
                    iconColor: AppTheme.violet500,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: _buildFieldCard(
                    context,
                    label: 'ACCOUNT NO.',
                    value: '1234567890',
                    icon: LucideIcons.hash,
                    iconColor: AppTheme.emerald500,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildFieldCard(
                    context,
                    label: 'IFSC CODE',
                    value: 'HDFC0001234',
                    icon: LucideIcons.fileText,
                    iconColor: AppTheme.amber500,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildDetailSection(
          context,
          icon: LucideIcons.briefcase,
          title: 'Associated Projects',
          gradient: LinearGradient(colors: AppTheme.blueToIndigo),
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: firm.projects
                  .map(
                    (project) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.blue500.withAlpha(15),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppTheme.blue500.withAlpha(30),
                        ),
                      ),
                      child: Text(
                        project,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.blue500,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailSection(
    BuildContext context, {
    required IconData icon,
    required String title,
    required LinearGradient gradient,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.borderOf(context).withAlpha(60)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradient.colors.map((c) => c.withAlpha(20)).toList(),
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
              border: Border(
                bottom: BorderSide(color: gradient.colors.first.withAlpha(40)),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: gradient.colors.first.withAlpha(50),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 16, color: gradient.colors.first),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimaryOf(context),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFieldCard(
    BuildContext context, {
    required String label,
    required String value,
    required IconData icon,
    Color? iconColor,
    bool fullWidth = false,
    bool isLink = false,
  }) {
    return Container(
      width: fullWidth ? double.infinity : null,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.backgroundOf(context).withAlpha(100),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderOf(context).withAlpha(40)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: (iconColor ?? Colors.blue).withAlpha(15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 16, color: iconColor ?? Colors.blue),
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
                    color: AppTheme.textSecondaryOf(context),
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isLink
                        ? AppTheme.blue500
                        : AppTheme.textPrimaryOf(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBrokersTab(BuildContext context) {
    return _buildPlaceholderCard(
      context,
      topChild: Row(
        children: [
          _buildBrokerStatusChip(
            icon: LucideIcons.users,
            label: '${firm.activeBrokers} Active',
            foregroundColor: const Color(0xFF047857),
            backgroundColor: const Color(0xFFD1FAE5),
          ),
          const SizedBox(width: 10),
          _buildBrokerStatusChip(
            icon: LucideIcons.users,
            label: '${firm.inactiveBrokers} Inactive',
            foregroundColor: const Color(0xFF64748B),
            backgroundColor: const Color(0xFFE2E8F0),
          ),
        ],
      ),
      message: 'Broker list will appear here',
    );
  }

  Widget _buildPlaceholderCard(
    BuildContext context, {
    Widget? topChild,
    required String message,
  }) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 200),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context).withAlpha(180),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.borderOf(context).withAlpha(60)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (topChild != null) topChild,
          SizedBox(height: topChild == null ? 62 : 54),
          Center(
            child: Text(
              message,
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.textSecondaryOf(context),
              ),
            ),
          ),
          const SizedBox(height: 62),
        ],
      ),
    );
  }

  Widget _buildBrokerStatusChip({
    required IconData icon,
    required String label,
    required Color foregroundColor,
    required Color backgroundColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: foregroundColor),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: foregroundColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityTab(BuildContext context) {
    return _buildPlaceholderCard(
      context,
      message: 'Activity timeline will appear here',
    );
  }
}
