import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../theme/app_theme.dart';

class CompleteMeetingDialog extends StatefulWidget {
  final Map<String, dynamic> meeting;
  final Function(Map<String, dynamic>) onComplete;

  const CompleteMeetingDialog({
    super.key,
    required this.meeting,
    required this.onComplete,
  });

  static void show(BuildContext context, {
    required Map<String, dynamic> meeting,
    required Function(Map<String, dynamic>) onComplete,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CompleteMeetingDialog(
        meeting: meeting,
        onComplete: onComplete,
      ),
    );
  }

  @override
  State<CompleteMeetingDialog> createState() => _CompleteMeetingDialogState();
}

class _CompleteMeetingDialogState extends State<CompleteMeetingDialog> {
  final List<String> _outcomeOptions = [
    "Property Discussion Completed",
    "Commission Terms Agreed",
    "Training Delivered",
    "Issue Resolved",
    "Follow-up Required",
    "Contract Signed",
    "Site Visit Scheduled"
  ];

  final List<String> _selectedOutcomes = [];
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  
  bool _otpSent = false;
  bool _otpVerified = false;
  bool _showOutcomeDropdown = false;
  bool _selfieUploaded = false;

  // Mock location for parity
  final Map<String, dynamic> _location = {
    'lat': 18.556972,
    'lng': 73.786508,
    'name': 'Baner, Pune'
  };

  void _sendOtp() {
    setState(() => _otpSent = true);
  }

  void _verifyOtp() {
    if (_otpController.text.length == 4) {
      setState(() => _otpVerified = true);
    }
  }

  void _toggleOutcome(String outcome) {
    setState(() {
      if (_selectedOutcomes.contains(outcome)) {
        _selectedOutcomes.remove(outcome);
      } else {
        _selectedOutcomes.add(outcome);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: AppTheme.backgroundOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Drawer Handle
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.borderOf(context).withAlpha(100),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.emerald500.withAlpha(20),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(LucideIcons.checkCircle, size: 20, color: AppTheme.emerald500),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Complete Meeting',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimaryOf(context),
                      ),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(LucideIcons.x, size: 20),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Meeting Summary Card
                  _buildSummaryCard(),

                  const SizedBox(height: 24),

                  // Broker Verification
                  _buildSectionHeader(LucideIcons.send, 'BROKER VERIFICATION', AppTheme.blue500),
                  const SizedBox(height: 12),
                  _buildOtpSection(),

                  const SizedBox(height: 24),

                  // Selfie Section
                  _buildSectionHeader(LucideIcons.camera, 'SELFIE WITH BROKER', AppTheme.violet500),
                  const SizedBox(height: 12),
                  _buildSelfieSection(),

                  const SizedBox(height: 24),

                  // Location Section
                  _buildSectionHeader(LucideIcons.mapPin, 'MEETING LOCATION', AppTheme.rose500),
                  const SizedBox(height: 12),
                  _buildLocationSection(),

                  const SizedBox(height: 24),

                  // Outcome Section
                  _buildSectionHeader(LucideIcons.target, 'MEETING OUTCOME', AppTheme.emerald500),
                  const SizedBox(height: 12),
                  _buildOutcomeSelection(),

                  const SizedBox(height: 24),

                  // Notes Section
                  _buildSectionHeader(LucideIcons.fileText, 'MEETING NOTES', AppTheme.blue500),
                  const SizedBox(height: 12),
                  _buildNotesSection(),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

          // Footer
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context).withAlpha(100),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.borderOf(context).withAlpha(40)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'MEETING SUMMARY',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
              color: AppTheme.textSecondaryOf(context),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildSummaryItem(LucideIcons.user, 'Broker', widget.meeting['cpName'], AppTheme.emerald500),
              ),
              Expanded(
                child: _buildSummaryItem(LucideIcons.calendar, 'Date', widget.meeting['date'], AppTheme.blue500),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildSummaryItem(LucideIcons.clock, 'Scheduled', widget.meeting['time'], AppTheme.orange500),
              ),
              Expanded(
                child: _buildSummaryItem(LucideIcons.clock, 'Completed', '05:30 PM', AppTheme.emerald500),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(IconData icon, String label, String value, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(color: color.withAlpha(15), borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, size: 14, color: color),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 10, color: AppTheme.textSecondaryOf(context))),
            Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionHeader(IconData icon, String title, Color color) {
    return Row(
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
            color: AppTheme.textSecondaryOf(context),
          ),
        ),
      ],
    );
  }

  Widget _buildOtpSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.amber500.withAlpha(10),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.amber500.withAlpha(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!_otpSent) ...[
            Text(
              'Broker will send OTP to manager for completion verification',
              style: TextStyle(fontSize: 13, color: AppTheme.textSecondaryOf(context)),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _sendOtp,
              icon: const Icon(LucideIcons.send, size: 16),
              label: const Text('Send OTP Request'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.amber500,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ] else if (!_otpVerified) ...[
            const Text(
              'OTP sent to broker!',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.emerald500),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _otpController,
                    keyboardType: TextInputType.number,
                    maxLength: 4,
                    textAlign: TextAlign.center,
                    style: const TextStyle(letterSpacing: 8, fontWeight: FontWeight.w800),
                    decoration: InputDecoration(
                      hintText: '0000',
                      counterText: '',
                      filled: true,
                      fillColor: AppTheme.cardOf(context),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _verifyOtp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.emerald500,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  ),
                  child: const Text('Verify'),
                ),
              ],
            ),
          ] else ...[
            const Row(
              children: [
                Icon(LucideIcons.checkCircle2, color: AppTheme.emerald500, size: 20),
                SizedBox(width: 12),
                Text('OTP Verified Successfully', style: TextStyle(fontWeight: FontWeight.w700, color: AppTheme.emerald500)),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSelfieSection() {
    return GestureDetector(
      onTap: () => setState(() => _selfieUploaded = true),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _selfieUploaded ? AppTheme.violet500.withAlpha(10) : AppTheme.cardOf(context).withAlpha(100),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _selfieUploaded ? AppTheme.violet500.withAlpha(30) : AppTheme.borderOf(context).withAlpha(60),
            style: _selfieUploaded ? BorderStyle.solid : BorderStyle.none, // Should be dashed in real app
          ),
        ),
        child: Column(
          children: [
            if (_selfieUploaded) ...[
              const Icon(LucideIcons.checkCircle2, size: 32, color: AppTheme.violet500),
              const SizedBox(height: 12),
              const Text('Selfie Captured', style: TextStyle(fontWeight: FontWeight.w700)),
              Text('Verification criteria met', style: TextStyle(fontSize: 12, color: AppTheme.textSecondaryOf(context))),
            ] else ...[
              Icon(LucideIcons.camera, size: 32, color: AppTheme.textSecondaryOf(context).withAlpha(100)),
              const SizedBox(height: 12),
              const Text('Take/Upload Selfie', style: TextStyle(fontWeight: FontWeight.w700)),
              Text('Required for verification', style: TextStyle(fontSize: 12, color: AppTheme.textSecondaryOf(context))),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLocationSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.blue500.withAlpha(10),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.blue500.withAlpha(30)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppTheme.emerald500.withAlpha(20), shape: BoxShape.circle),
            child: const Icon(LucideIcons.mapPin, size: 18, color: AppTheme.emerald500),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Location Verified', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.emerald500)),
                Text(_location['name'], style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textPrimaryOf(context))),
                Text('${_location['lat']}°N, ${_location['lng']}°E', style: TextStyle(fontSize: 11, color: AppTheme.textSecondaryOf(context))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOutcomeSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => setState(() => _showOutcomeDropdown = !_showOutcomeDropdown),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppTheme.cardOf(context).withAlpha(100),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.borderOf(context).withAlpha(60)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _selectedOutcomes.isEmpty ? 'Select outcomes...' : '${_selectedOutcomes.length} selected',
                  style: TextStyle(fontSize: 14, color: _selectedOutcomes.isEmpty ? AppTheme.textSecondaryOf(context).withAlpha(100) : AppTheme.textPrimaryOf(context)),
                ),
                Icon(_showOutcomeDropdown ? LucideIcons.chevronUp : LucideIcons.chevronDown, size: 18),
              ],
            ),
          ),
        ),
        if (_showOutcomeDropdown) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.cardOf(context),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.borderOf(context).withAlpha(60)),
            ),
            child: Column(
              children: _outcomeOptions.map((opt) {
                final isSelected = _selectedOutcomes.contains(opt);
                return InkWell(
                  onTap: () => _toggleOutcome(opt),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    child: Row(
                      children: [
                        Icon(isSelected ? LucideIcons.checkSquare : LucideIcons.square, size: 18, color: isSelected ? AppTheme.emerald500 : AppTheme.textSecondaryOf(context)),
                        const SizedBox(width: 12),
                        Text(opt, style: TextStyle(fontSize: 13, color: isSelected ? AppTheme.emerald500 : AppTheme.textPrimaryOf(context))),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
        if (_selectedOutcomes.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _selectedOutcomes.map((o) => Chip(
              label: Text(o, style: const TextStyle(fontSize: 10, color: AppTheme.emerald500, fontWeight: FontWeight.w700)),
              backgroundColor: AppTheme.emerald500.withAlpha(20),
              side: BorderSide.none,
              padding: EdgeInsets.zero,
              onDeleted: () => _toggleOutcome(o),
              deleteIcon: const Icon(LucideIcons.x, size: 12, color: AppTheme.emerald500),
            )).toList(),
          ),
        ],
      ],
    );
  }

  Widget _buildNotesSection() {
    return TextField(
      controller: _notesController,
      maxLines: 4,
      decoration: InputDecoration(
        hintText: 'Document key discussion points...',
        hintStyle: TextStyle(color: AppTheme.textSecondaryOf(context).withAlpha(100), fontSize: 13),
        filled: true,
        fillColor: AppTheme.cardOf(context).withAlpha(100),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        border: Border(top: BorderSide(color: AppTheme.borderOf(context).withAlpha(50))),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text('Cancel'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: (_otpVerified && _selectedOutcomes.isNotEmpty) ? () {
                widget.onComplete({
                  'outcomes': _selectedOutcomes,
                  'notes': _notesController.text,
                  'location': _location,
                  'selfieUploaded': _selfieUploaded,
                });
                Navigator.of(context).pop();
              } : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.emerald500,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                disabledBackgroundColor: AppTheme.emerald500.withAlpha(80),
              ),
              child: const Text('Complete Meeting'),
            ),
          ),
        ],
      ),
    );
  }
}
