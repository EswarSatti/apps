// ignore_for_file: unused_element, non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../models/sourcing/sourcing_entities.dart';
import '../../../services/sourcing_action_service.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/sourcing/sourcing_widgets.dart';
import '../../../widgets/navHeader/header_card.dart' as nav;
import '../../../widgets/sourcing/card/main_card_detail_section.dart';
import '../../../widgets/sourcing/card/sub_card_detail_section.dart';

class SourcingCpFirmProfileScreen extends StatelessWidget {
  final CPFirmModel firm;

  const SourcingCpFirmProfileScreen({super.key, required this.firm});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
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
                        screenTitle: 'Firm Profile',
                        entityName: firm.name,
                        entityId: firm.id,
                        statusText: 'Active',
                        statusTextColor: const Color(0xFF34D399),
                        statusBgColor: const Color(0xFF10B981).withAlpha(35),
                        statusBorderColor: const Color(
                          0xFF10B981,
                        ).withAlpha(80),
                        badgeText: 'CP Firm',
                        badgeIcon: LucideIcons.building,
                        phone: firm.phone,
                        email: firm.email,
                        address: firm.address,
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
                            // Profile Header Card is now inside HeaderCard at the top

                            // Stats Grid
                            _buildStatsGrid(context),

                            const SizedBox(height: 12),

                            // Tabs List
                            Tabbar(context),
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

  Widget Navbar(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: Color(0xFF475569)),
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
    );
  }

  Widget TabbarOld(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context).withAlpha(150),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderOf(context).withAlpha(60)),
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
              color: AppTheme.sourcingCpFirms.withAlpha(80),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        labelColor: Colors.white,
        unselectedLabelColor: AppTheme.textSecondaryOf(context),
        labelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
        unselectedLabelStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        tabs: const [
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(LucideIcons.building2, size: 14),
                SizedBox(width: 4),
                Text('Profile'),
              ],
            ),
          ),
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(LucideIcons.users, size: 14),
                SizedBox(width: 4),
                Text('Channel Partners'),
              ],
            ),
          ),
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(LucideIcons.trendingUp, size: 14),
                SizedBox(width: 4),
                Text('Activities'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget Tabbar(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.minicardOf(context),
        border: Border(
          bottom: BorderSide(
            color: AppTheme.borderOfBorder(context).withAlpha(50),
            width: 1,
          ),
        ),
      ),
      child: TabBar(
        labelColor: const Color(0xFF2563EB),
        unselectedLabelColor: const Color(0xFF64748B),
        labelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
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
          Tab(text: 'Channel Partners'),
          Tab(text: 'Activities'),
        ],
      ),
    );
  }

  Widget HeaderCard(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: const [Color(0xFF1E293B), Color(0xFF0F172A)],
        ),

        border: Border.all(color: Colors.white.withAlpha(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(100),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row 1: Back, Title, Edit
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(
                        LucideIcons.arrowLeft,
                        color: Colors.white,
                        size: 24,
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Firm Profile',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(
                    LucideIcons.edit,
                    color: Color(0xFFFBBF24),
                    size: 20,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Edit action triggered')),
                    );
                  },
                ),
              ],
            ),
          ),

          // Divider/Spacing between header and details
          const SizedBox(height: 8),

          // Details content inside padding
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title, ID, and Status
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          Text(
                            firm.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '#${firm.id}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withAlpha(120),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withAlpha(35),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: const Color(0xFF10B981).withAlpha(80),
                        ),
                      ),
                      child: const Text(
                        'Active',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF34D399),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // CP Firm Badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(15),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.white.withAlpha(30)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        LucideIcons.building,
                        size: 13,
                        color: Colors.white.withAlpha(180),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'CP Firm',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.white.withAlpha(180),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Contact details
                // Phone
                InkWell(
                  onTap: () =>
                      SourcingActionService.makeCall(context, firm.phone),
                  child: Row(
                    children: [
                      const Icon(
                        LucideIcons.phoneCall,
                        size: 15,
                        color: Color(0xFF10B981),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        firm.phone,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF60A5FA),
                          decoration: TextDecoration.underline,
                          decorationColor: Color(0xFF60A5FA),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Email
                InkWell(
                  onTap: () => SourcingActionService.sendMail(
                    context,
                    email: firm.email,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        LucideIcons.mail,
                        size: 15,
                        color: Color(0xFF3B82F6),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        firm.email,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withAlpha(220),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Location
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      LucideIcons.mapPin,
                      size: 15,
                      color: Color(0xFFEF4444),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        firm.address,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withAlpha(200),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Action Button Icons Grid
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: Colors.white.withAlpha(15),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _actionIconButton(
                        icon: LucideIcons.phone,
                        label: 'Call',
                        color: const Color(0xFF34D399),
                        onTap: () =>
                            SourcingActionService.makeCall(context, firm.phone),
                      ),
                      _actionIconButton(
                        icon: LucideIcons.mail,
                        label: 'Email',
                        color: const Color(0xFF60A5FA),
                        onTap: () => SourcingActionService.sendMail(
                          context,
                          email: firm.email,
                        ),
                      ),
                      _actionIconButton(
                        icon: LucideIcons.messageCircle,
                        label: 'WhatsApp',
                        color: const Color(0xFF34D399),
                        onTap: () => SourcingActionService.openWhatsApp(
                          context,
                          phone: firm.phone,
                        ),
                      ),
                      _actionIconButton(
                        icon: LucideIcons.camera,
                        label: 'Photo',
                        color: const Color(0xFFFBBF24),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Photo action triggered'),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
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

  Widget profileHeaderCard(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: const [Color(0xFF1E293B), Color(0xFF0F172A)],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withAlpha(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(100),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: Title, ID, and Status
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      Text(
                        firm.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '#${firm.id}',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withAlpha(120),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981).withAlpha(35),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: const Color(0xFF10B981).withAlpha(80),
                    ),
                  ),
                  child: const Text(
                    'Active',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF34D399),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Row 2: CP Firm Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(15),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white.withAlpha(30)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    LucideIcons.building,
                    size: 13,
                    color: Colors.white.withAlpha(180),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'CP Firm',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.white.withAlpha(180),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Row 3: Contact details
            // Phone
            InkWell(
              onTap: () => SourcingActionService.makeCall(context, firm.phone),
              child: Row(
                children: [
                  const Icon(
                    LucideIcons.phoneCall,
                    size: 15,
                    color: Color(0xFF10B981),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    firm.phone,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF60A5FA),
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFF60A5FA),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Email
            InkWell(
              onTap: () =>
                  SourcingActionService.sendMail(context, email: firm.email),
              child: Row(
                children: [
                  const Icon(
                    LucideIcons.mail,
                    size: 15,
                    color: Color(0xFF3B82F6),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    firm.email,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withAlpha(220),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Location
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  LucideIcons.mapPin,
                  size: 15,
                  color: Color(0xFFEF4444),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    firm.address,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withAlpha(200),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Row 4: Action Button Icons Grid
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.white.withAlpha(15), width: 1),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _actionIconButton(
                    icon: LucideIcons.phone,
                    label: 'Call',
                    color: const Color(0xFF34D399),
                    onTap: () =>
                        SourcingActionService.makeCall(context, firm.phone),
                  ),
                  _actionIconButton(
                    icon: LucideIcons.mail,
                    label: 'Email',
                    color: const Color(0xFF60A5FA),
                    onTap: () => SourcingActionService.sendMail(
                      context,
                      email: firm.email,
                    ),
                  ),
                  _actionIconButton(
                    icon: LucideIcons.messageCircle,
                    label: 'WhatsApp',
                    color: const Color(0xFF34D399),
                    onTap: () => SourcingActionService.openWhatsApp(
                      context,
                      phone: firm.phone,
                    ),
                  ),
                  _actionIconButton(
                    icon: LucideIcons.camera,
                    label: 'Photo',
                    color: const Color(0xFFFBBF24),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Photo action triggered')),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionIconButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 22, color: color),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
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
            value: '${firm.siteVisits}',
            label: 'VISITS',
            color: AppTheme.blue500,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildStatCard(
            context,
            icon: LucideIcons.calendar,
            value: '${firm.bookings}',
            label: 'BOOKINGS',
            color: AppTheme.emerald500,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildStatCard(
            context,
            icon: LucideIcons.briefcase,
            value: firm.brokerage,
            label: 'BROKERAGE',
            color: AppTheme.violet500,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildStatCard(
            context,
            icon: LucideIcons.award,
            value: '${firm.visitRate.toStringAsFixed(1)}%',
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

  Widget _buildTabContent(BuildContext context) {
    return Builder(
      builder: (context) {
        final tabController = DefaultTabController.maybeOf(context);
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
        MainCardDetailSection(
          icon: LucideIcons.user,
          title: 'Contact Details',
          gradient: LinearGradient(colors: AppTheme.emeraldToTeal),
          children: [
            SubCardDetailSection(
              label: 'CONTACT PERSON',
              value: firm.contact,
              icon: LucideIcons.user,
              iconColor: AppTheme.violet500,
              fullWidth: true,
            ),
            SubCardDetailSection(
              label: 'MOBILE',
              value: firm.phone,
              icon: LucideIcons.smartphone,
              iconColor: AppTheme.blue500,
              isLink: true,
            ),

            const SizedBox(width: 8),

            SubCardDetailSection(
              label: 'EMAIL',
              value: firm.email,
              icon: LucideIcons.mail,
              iconColor: AppTheme.rose500,
              isLink: true,
            ),
          ],
        ),
        const SizedBox(height: 16),
        MainCardDetailSection(
          icon: LucideIcons.shield,
          title: 'Identity & Registration',
          gradient: LinearGradient(colors: AppTheme.violetToPurple),
          children: [
            SubCardDetailSection(
              label: 'GST NUMBER',
              value: '27AABCU9603R1ZM',
              icon: LucideIcons.hash,
              iconColor: AppTheme.amber500,
            ),

            const SizedBox(width: 8),
            SubCardDetailSection(
              label: 'PAN NUMBER',
              value: 'ABCDE1234F',
              icon: LucideIcons.fileText,
              iconColor: AppTheme.blue500,
            ),
            const SizedBox(width: 8),
            SubCardDetailSection(
              label: 'RERA NUMBER',
              value: 'A52000001234',
              icon: LucideIcons.award,
              iconColor: AppTheme.emerald500,
              fullWidth: true,
            ),
          ],
        ),
        const SizedBox(height: 16),
        MainCardDetailSection(
          icon: LucideIcons.mapPin,
          title: 'Address',
          gradient: LinearGradient(colors: AppTheme.amberToOrange),
          children: [
            SubCardDetailSection(
              label: 'FULL ADDRESS',
              value: firm.address,
              icon: LucideIcons.mapPin,
              iconColor: AppTheme.rose500,
              fullWidth: true,
            ),
            const SizedBox(width: 8),
            SubCardDetailSection(
              label: 'CITY',
              value: firm.city,
              icon: LucideIcons.building2,
              iconColor: AppTheme.indigo500,
            ),

            const SizedBox(width: 8),
            SubCardDetailSection(
              label: 'STATE',
              value: firm.state,
              icon: LucideIcons.globe,
              iconColor: Colors.teal,
            ),
            const SizedBox(width: 8),

            SubCardDetailSection(
              label: 'PIN CODE',
              value: firm.pinCode,
              icon: LucideIcons.hash,
              iconColor: AppTheme.textSecondaryOf(context),
            ),
          ],
        ),
        const SizedBox(height: 16),
        MainCardDetailSection(
          icon: LucideIcons.landmark,
          title: 'Banking Details',
          gradient: LinearGradient(colors: AppTheme.cyanToBlue),
          children: [
            SubCardDetailSection(
              label: 'BANK NAME',
              value: 'HDFC Bank',
              icon: LucideIcons.landmark,
              iconColor: AppTheme.blue500,
            ),

            const SizedBox(width: 8),

            SubCardDetailSection(
              label: 'BRANCH',
              value: 'Andheri East',
              icon: LucideIcons.building2,
              iconColor: AppTheme.violet500,
            ),
            const SizedBox(width: 8),
            SubCardDetailSection(
              label: 'ACCOUNT NO.',
              value: '1234567890',
              icon: LucideIcons.hash,
              iconColor: AppTheme.emerald500,
            ),

            const SizedBox(width: 8),
            SubCardDetailSection(
              label: 'IFSC CODE',
              value: 'HDFC0001234',
              icon: LucideIcons.fileText,
              iconColor: AppTheme.amber500,
            ),
          ],
        ),
        const SizedBox(height: 16),
        MainCardDetailSection(
          icon: LucideIcons.briefcase,
          title: 'Associated Projects',
          gradient: LinearGradient(colors: AppTheme.blueToIndigo),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.start,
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
            ),
          ],
        ),
      ],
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
