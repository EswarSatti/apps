import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../services/sourcing_action_service.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/sourcing/sourcing_widgets.dart';

class SourcingTrackerScreen extends StatefulWidget {
  const SourcingTrackerScreen({super.key});

  @override
  State<SourcingTrackerScreen> createState() => _SourcingTrackerScreenState();
}

class _SourcingTrackerScreenState extends State<SourcingTrackerScreen> {
  final TextEditingController _tokenController = TextEditingController();
  final ValueNotifier<_TrackerEntity?> _selectedNotifier =
      ValueNotifier<_TrackerEntity?>(null);

  final List<_TrackerEntity> _entities = const [
    _TrackerEntity(
      id: 'CPF001',
      name: 'Skyline Realty Partners',
      type: 'cpfirm',
      status: 'Active',
      phone: '+91 9876543210',
      email: 'rajesh@skylinerealty.com',
      deals: 42,
      location: 'Pimpri, Pune',
      pin: '411018',
      x: 0.38,
      y: 0.23,
    ),
    _TrackerEntity(
      id: 'CPF002',
      name: 'Prime Properties Group',
      type: 'cpfirm',
      status: 'Active',
      phone: '+91 9876543211',
      email: 'priya@primeproperties.com',
      deals: 28,
      location: 'Wakad, Pune',
      pin: '411057',
      x: 0.22,
      y: 0.35,
    ),
    _TrackerEntity(
      id: 'CPF003',
      name: 'Golden Gate Consultants',
      type: 'cpfirm',
      status: 'Inactive',
      phone: '+91 9876543212',
      email: 'anil@goldengate.com',
      deals: 58,
      location: 'Baner, Pune',
      pin: '411045',
      x: 0.48,
      y: 0.48,
    ),
    _TrackerEntity(
      id: 'BRK001',
      name: 'Ramesh Verma',
      type: 'partner',
      status: 'Active',
      phone: '+91 9876543210',
      email: 'ramesh@email.com',
      deals: 12,
      location: 'Kothrud, Pune',
      pin: '411038',
      x: 0.59,
      y: 0.33,
    ),
    _TrackerEntity(
      id: 'BRK002',
      name: 'Sunita Kapoor',
      type: 'partner',
      status: 'Active',
      phone: '+91 9876543211',
      email: 'sunita@email.com',
      deals: 8,
      location: 'Pashan, Pune',
      pin: '411021',
      x: 0.66,
      y: 0.58,
    ),
    _TrackerEntity(
      id: 'BRK003',
      name: 'Anil Mehta',
      type: 'partner',
      status: 'Inactive',
      phone: '+91 9876543212',
      email: 'anil@email.com',
      deals: 15,
      location: 'Wagholi, Pune',
      pin: '412207',
      x: 0.80,
      y: 0.44,
    ),
    _TrackerEntity(
      id: 'BRK004',
      name: 'Deepak Malhotra',
      type: 'partner',
      status: 'Active',
      phone: '+91 9876543214',
      email: 'deepak@email.com',
      deals: 22,
      location: 'Khadki, Pune',
      pin: '411003',
      x: 0.31,
      y: 0.67,
    ),
  ];

  @override
  void dispose() {
    _tokenController.dispose();
    _selectedNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      body: SafeArea(bottom: false, child: _buildTokenAccessView(context)),
    );
  }

  Widget _buildTokenAccessView(BuildContext context) {
    final buttonEnabled = _tokenController.text.trim().isNotEmpty;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.of(context).maybePop(),
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(8),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6EE7D5), Color(0xFF0EA5A8)],
                    ),
                  ),
                  child: const Icon(
                    LucideIcons.navigation,
                    size: 14,
                    color: Color.fromARGB(255, 250, 250, 250),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tracker',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimaryOf(context),
                      height: 0.9,
                    ),
                  ),
                  Text(
                    'Map view of partners',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppTheme.textSecondaryOf(context),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 180),
          Center(
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFFCFF1F3),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Icon(
                LucideIcons.navigation,
                size: 30,
                color: Color(0xFF0F918C),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: Text(
              'Mapbox Access Token',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimaryOf(context),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text.rich(
              TextSpan(
                text: 'Get your token from ',
                style: TextStyle(
                  fontSize: 16,
                  color: AppTheme.textSecondaryOf(context),
                ),
                children: const [
                  TextSpan(
                    text: 'mapbox.com',
                    style: TextStyle(
                      color: AppTheme.blue600,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.cardOf(context),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.borderOf(context)),
            ),
            child: TextField(
              controller: _tokenController,
              onChanged: (_) => setState(() {}),
              style: TextStyle(color: AppTheme.textPrimaryOf(context)),
              decoration: InputDecoration(
                hintText: 'pk.eyJ1...',
                hintStyle: TextStyle(color: AppTheme.textSecondaryOf(context)),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: buttonEnabled
                ? () async {
                    if (!context.mounted) return;
                    _selectedNotifier.value = null;
                    await Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (routeContext) => _TrackerMapViewScreen(
                          child: _buildMapView(routeContext),
                        ),
                      ),
                    );
                  }
                : null,
            child: Opacity(
              opacity: buttonEnabled ? 1 : 0.6,
              child: Container(
                width: double.infinity,
                height: 46,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,

                  gradient: const LinearGradient(
                    colors: [Color(0xFF8CD7CB), Color(0xFF7FBBD5)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Text(
                    'Save Token',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapView(BuildContext context) {
    return Column(
      children: [
        SourcingHeader(
          title: 'Tracker',
          subtitle: 'Map view of partners and CP firms',
          icon: LucideIcons.navigation,
          iconColor: AppTheme.sourcingTracker,
          iconGradient: AppTheme.sourcingTrackerGradient,
          trailing: _buildHeaderActions(context),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                _buildSummaryStrip(context),
                const SizedBox(height: 10),
                Expanded(child: _buildMapPanel(context)),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderActions(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SourcingCircleIconButton(
          icon: LucideIcons.arrowLeft,
          onTap: () => Navigator.of(context).maybePop(),
          size: 36,
          iconSize: 16,
        ),
        const SizedBox(width: 8),
        SourcingCircleIconButton(
          icon: LucideIcons.bell,
          onTap: () =>
              SourcingActionService.ensureNotificationPermission(context),
          size: 36,
          iconSize: 16,
        ),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildSummaryStrip(BuildContext context) {
    final active = _entities.where((e) => e.status == 'Active').length;
    final inactive = _entities.length - active;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.borderOf(context)),
      ),
      child: Row(
        children: [
          _pill(
            label: 'Total',
            value: '${_entities.length}',
            color: AppTheme.sourcingTracker,
          ),
          const SizedBox(width: 8),
          _pill(label: 'Active', value: '$active', color: AppTheme.orange500),
          const SizedBox(width: 8),
          _pill(
            label: 'Inactive',
            value: '$inactive',
            color: const Color(0xFF94A3B8),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.sourcingTracker.withAlpha(16),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppTheme.sourcingTracker.withAlpha(50)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  LucideIcons.activity,
                  size: 12,
                  color: AppTheme.sourcingTracker,
                ),
                SizedBox(width: 4),
                Text(
                  'Live',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.sourcingTracker,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pill({
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: color.withAlpha(16),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapPanel(BuildContext context) {
    return ValueListenableBuilder<_TrackerEntity?>(
      valueListenable: _selectedNotifier,
      builder: (context, selected, _) {
        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFF1E293B)),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              Positioned.fill(child: CustomPaint(painter: _FakeMapPainter())),
              if (selected != null)
                Positioned.fill(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _selectedNotifier.value = null,
                  ),
                ),
              ..._entities.map((entity) => _buildMarker(context, entity)),
              Positioned(
                top: 10,
                right: 10,
                child: Column(
                  children: [
                    _mapControlButton(icon: LucideIcons.plus, onTap: () {}),
                    const SizedBox(height: 6),
                    _mapControlButton(icon: LucideIcons.minus, onTap: () {}),
                    const SizedBox(height: 6),
                    _mapControlButton(
                      icon: LucideIcons.navigation,
                      onTap: () => SourcingActionService.openMap(
                        context,
                        query: 'Pune Maharashtra',
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(left: 10, bottom: 14, child: _buildLegend()),
              if (selected != null)
                Positioned(
                  left: 10,
                  right: 10,
                  top: 12,
                  child: _buildSelectedPopup(context, selected),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMarker(BuildContext context, _TrackerEntity entity) {
    final color = entity.status == 'Active'
        ? AppTheme.orange500
        : const Color(0xFF9CA3AF);
    return Positioned(
      left: entity.x * 300,
      top: entity.y * 360,
      child: GestureDetector(
        onTap: () => _selectedNotifier.value = entity,
        child: Column(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: color.withAlpha(100),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(
                entity.type == 'cpfirm'
                    ? LucideIcons.building2
                    : LucideIcons.user,
                size: 14,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 2),
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mapControlButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: const Color(0xFF0B1220).withAlpha(220),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF334155)),
        ),
        child: Icon(icon, size: 14, color: Colors.white),
      ),
    );
  }

  Widget _buildLegend() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1220).withAlpha(220),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF334155)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Legend',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 6),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _LegendDot(color: AppTheme.orange500),
              SizedBox(width: 5),
              Text(
                'Active Partner/Firm',
                style: TextStyle(fontSize: 9, color: Color(0xFFCBD5E1)),
              ),
            ],
          ),
          SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _LegendDot(color: Color(0xFF9CA3AF)),
              SizedBox(width: 5),
              Text(
                'Inactive',
                style: TextStyle(fontSize: 9, color: Color(0xFFCBD5E1)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedPopup(BuildContext context, _TrackerEntity e) {
    final isActive = e.status == 'Active';
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderOf(context).withAlpha(120)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    Text(
                      e.name,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: AppTheme.textPrimaryOf(context),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: isActive
                            ? const Color(0xFFD1FAE5)
                            : const Color(0xFFE2E8F0),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        e.status,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: isActive
                              ? const Color(0xFF047857)
                              : const Color(0xFF475569),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => _selectedNotifier.value = null,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    LucideIcons.x,
                    size: 13,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            e.type == 'cpfirm' ? 'CP Firm' : 'Channel Partner',
            style: TextStyle(
              fontSize: 11,
              color: AppTheme.textSecondaryOf(context),
            ),
          ),
          const SizedBox(height: 8),
          _popupLine(LucideIcons.phone, e.phone, AppTheme.blue500, context),
          const SizedBox(height: 4),
          _popupLine(
            LucideIcons.messageSquare,
            e.email,
            AppTheme.blue500,
            context,
          ),
          const SizedBox(height: 4),
          _popupLine(
            LucideIcons.building2,
            '${e.deals} deals closed',
            AppTheme.textSecondaryOf(context),
            context,
          ),
          const SizedBox(height: 4),
          _popupLine(
            LucideIcons.navigation,
            '${e.location} • PIN ${e.pin}',
            AppTheme.orange500,
            context,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => SourcingActionService.openMap(
                    context,
                    query: '${e.location}, Pune',
                  ),
                  child: Container(
                    height: 34,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF97316), Color(0xFFF59E0B)],
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          LucideIcons.navigation,
                          size: 13,
                          color: Colors.white,
                        ),
                        SizedBox(width: 5),
                        Text(
                          'Get Directions',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _smallActionButton(
                icon: LucideIcons.phone,
                onTap: () => SourcingActionService.makeCall(context, e.phone),
              ),
              const SizedBox(width: 6),
              _smallActionButton(
                icon: LucideIcons.messageSquare,
                onTap: () => SourcingActionService.openWhatsApp(
                  context,
                  phone: e.phone,
                  message: 'Hi ${e.name}',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _popupLine(
    IconData icon,
    String text,
    Color iconColor,
    BuildContext context,
  ) {
    return Row(
      children: [
        Icon(icon, size: 12, color: iconColor),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 11,
              color: AppTheme.textPrimaryOf(context),
            ),
          ),
        ),
      ],
    );
  }

  Widget _smallActionButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Icon(icon, size: 15, color: const Color(0xFF64748B)),
      ),
    );
  }
}

class _TrackerEntity {
  const _TrackerEntity({
    required this.id,
    required this.name,
    required this.type,
    required this.status,
    required this.phone,
    required this.email,
    required this.deals,
    required this.location,
    required this.pin,
    required this.x,
    required this.y,
  });

  final String id;
  final String name;
  final String type;
  final String status;
  final String phone;
  final String email;
  final int deals;
  final String location;
  final String pin;
  final double x;
  final double y;
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _FakeMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final bg = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF020617), Color(0xFF0F172A), Color(0xFF111827)],
      ).createShader(rect);
    canvas.drawRect(rect, bg);

    final grid = Paint()
      ..color = const Color(0xFF334155).withAlpha(70)
      ..strokeWidth = 1;

    for (double x = 0; x <= size.width; x += 28) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y <= size.height; y += 28) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    final route = Paint()
      ..color = const Color(0xFF22D3EE).withAlpha(120)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2;

    final path = Path()
      ..moveTo(size.width * 0.14, size.height * 0.78)
      ..quadraticBezierTo(
        size.width * 0.32,
        size.height * 0.50,
        size.width * 0.46,
        size.height * 0.62,
      )
      ..quadraticBezierTo(
        size.width * 0.62,
        size.height * 0.76,
        size.width * 0.86,
        size.height * 0.42,
      );
    canvas.drawPath(path, route);

    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..color = const Color(0xFF38BDF8).withAlpha(80);
    for (final c in [
      Offset(size.width * 0.25, size.height * 0.2),
      Offset(size.width * 0.72, size.height * 0.3),
      Offset(size.width * 0.45, size.height * 0.78),
    ]) {
      for (double r = 14; r <= 40; r += 10) {
        canvas.drawCircle(c, r, ring);
      }
    }

    final glow = Paint()
      ..shader =
          RadialGradient(
            colors: [const Color(0xFF0EA5E9).withAlpha(50), Colors.transparent],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.55, size.height * 0.45),
              radius: math.max(size.width, size.height) * 0.5,
            ),
          );
    canvas.drawRect(rect, glow);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TrackerMapViewScreen extends StatelessWidget {
  const _TrackerMapViewScreen({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      body: SafeArea(bottom: false, child: child),
    );
  }
}
