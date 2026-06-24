import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../models/lead_details.dart';
import '../../models/mock_leads.dart';
import '../../theme/app_theme.dart';
import '../../widgets/checkin/search_results_list.dart';
import '../../widgets/checkin/lead_details_card.dart';
import '../../widgets/checkin/lead_schedule_card.dart';

enum ViewMode { search, scanDetails, searchSchedule }

class CheckInScreen extends StatefulWidget {
  const CheckInScreen({super.key});

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  bool _searchFocused = false;
  String _searchValue = "";
  LeadDetails? _selectedLead;
  LeadDetails? _tempSelectedLead;
  List<LeadDetails> _searchResults = [];
  bool _isSearching = false;
  bool _showScanner = false;
  ViewMode _viewMode = ViewMode.search;
  Timer? _searchTimer;

  late AnimationController _scannerAnimationController;

  @override
  void initState() {
    super.initState();
    _searchFocusNode.addListener(() {
      setState(() {
        _searchFocused = _searchFocusNode.hasFocus;
      });
    });

    _scannerAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    _searchTimer?.cancel();
    _scannerAnimationController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchValue = value;
    });

    _searchTimer?.cancel();

    if (value.isEmpty) {
      setState(() {
        _searchResults = [];
        _isSearching = false;
      });
      return;
    }

    setState(() {
      _isSearching = true;
    });

    _searchTimer = Timer(const Duration(milliseconds: 300), () {
      final cleanSearch = value.replaceAll(RegExp(r'\s+'), '');
      List<LeadDetails> results = [];

      // Check if it's phone number
      if (RegExp(r'^\d{10}$').hasMatch(cleanSearch) ||
          RegExp(r'^\+91\d{10}$').hasMatch(cleanSearch)) {
        results = mockLeads.where((lead) {
          return lead.phone
                  .replaceAll(RegExp(r'\s+'), '')
                  .contains(cleanSearch) ||
              lead.phone.replaceAll(RegExp(r'[^\d]'), '').contains(cleanSearch);
        }).toList();
      } else {
        // Regular search
        String lowerSearch = value.toLowerCase();
        results = mockLeads.where((lead) {
          return lead.name.toLowerCase().contains(lowerSearch) ||
              lead.email.toLowerCase().contains(lowerSearch) ||
              lead.id.contains(value);
        }).toList();
      }

      setState(() {
        _searchResults = results;
        _isSearching = false;
      });
    });
  }

  void _handleScanBadge() {
    setState(() {
      _showScanner = true;
    });

    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _showScanner = false;
          _selectedLead = mockLeads[0];
          _viewMode = ViewMode.scanDetails;
        });
      }
    });
  }

  void _resetState() {
    setState(() {
      _selectedLead = null;
      _tempSelectedLead = null;
      _searchValue = "";
      _searchController.clear();
      _searchResults = [];
      _viewMode = ViewMode.search;
    });
  }

  void _handleConfirmCheckIn() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Check-in successful for ${_selectedLead?.name}!'),
        backgroundColor: Colors.green,
      ),
    );
    _resetState();
  }

  void _handleScheduleConfirm(
    DateTime visitDate,
    String visitTime,
    String notes,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${_selectedLead?.name} scheduled for ${visitDate.day}/${visitDate.month}/${visitDate.year} at $visitTime.',
        ),
        backgroundColor: Colors.green,
      ),
    );
    _resetState();
  }

  @override
  Widget build(BuildContext context) {
    if (_showScanner) return _buildScannerOverlay();

    if (_viewMode == ViewMode.scanDetails && _selectedLead != null) {
      return LeadDetailsCard(
        lead: _selectedLead!,
        onConfirm: _handleConfirmCheckIn,
        onScanAnother: () {
          _resetState();
          _handleScanBadge();
        },
        onClose: _resetState,
      );
    }

    if (_viewMode == ViewMode.searchSchedule && _selectedLead != null) {
      return LeadScheduleCard(
        lead: _selectedLead!,
        onConfirm: _handleScheduleConfirm,
        onScanAnother: () {
          _resetState();
          _handleScanBadge();
        },
        onClose: _resetState,
      );
    }

    bool isSearchActive = _searchFocused || _searchValue.isNotEmpty;

    return Container(
      color: AppTheme.backgroundOf(context),
      child: Column(
        children: [
          // Header content (when search is not fully taking over)
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: isSearchActive
                ? 0
                : 380, // Approximate height of the hero content
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFF59E0B),
                          Color(0xFFF97316),
                          Color(0xFFF59E0B),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(LucideIcons.zap, color: Colors.white, size: 14),
                        SizedBox(width: 8),
                        Text(
                          'VERIFICATION PORTAL',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Secure Check-In',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Verify registered visitors using QR code\nor manual directory search',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF64748B), fontSize: 12),
                  ),
                  const SizedBox(height: 24),
                  // App Scanner button
                  GestureDetector(
                    onTap: _handleScanBadge,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                        ),
                        borderRadius: BorderRadius.circular(32),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x660F172A),
                            blurRadius: 20,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          const Icon(
                            LucideIcons.qrCode,
                            color: Colors.white,
                            size: 40,
                          ),
                          Positioned(
                            bottom: 12,
                            right: 12,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF3B82F6),
                                    Color(0xFF4F46E5),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                LucideIcons.scan,
                                color: Colors.white,
                                size: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Scan Badge',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD1FAE5),
                      border: Border.all(color: const Color(0xFFA7F3D0)),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          LucideIcons.shield,
                          color: Color(0xFF10B981),
                          size: 10,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'PRIMARY VERIFICATION',
                          style: TextStyle(
                            color: Color(0xFF059669),
                            fontWeight: FontWeight.bold,
                            fontSize: 8,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 32.0,
                      vertical: 24.0,
                    ),
                    child: Row(
                      children: [
                        Expanded(child: Divider()),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          child: Text(
                            'LEAD DIRECTORY',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                        Expanded(child: Divider()),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Search Header if active
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: isSearchActive ? 60 : 0,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Search Leads',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  GestureDetector(
                    onTap: _handleScanBadge,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.cardOf(context),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppTheme.borderOf(context)),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            LucideIcons.qrCode,
                            size: 16,
                            color: AppTheme.textSecondaryOf(context),
                          ),
                          SizedBox(width: 6),
                          Text(
                            'Scan QR',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: AppTheme.textSecondaryOf(context),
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

          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _searchFocused
                      ? [const Color(0xFF8B5CF6), const Color(0xFF6366F1)]
                      : [const Color(0x808B5CF6), const Color(0x806366F1)],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: _searchFocused
                    ? const [
                        BoxShadow(color: Color(0x338B5CF6), blurRadius: 10),
                      ]
                    : null,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.cardOf(context),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Icon(
                      LucideIcons.search,
                      color: _searchFocused
                          ? const Color(0xFF8B5CF6)
                          : Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        focusNode: _searchFocusNode,
                        onChanged: _onSearchChanged,
                        decoration: const InputDecoration(
                          hintText: 'Search by Name, Phone or ID...',
                          hintStyle: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                    if (_searchValue.isNotEmpty)
                      GestureDetector(
                        onTap: () {
                          _searchController.clear();
                          _onSearchChanged('');
                          setState(() {
                            _tempSelectedLead = null;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFFF43F5E), Color(0xFFE11D48)],
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            LucideIcons.x,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            child: SearchResultsList(
              results: _searchResults,
              isLoading: _isSearching,
              selectedLead: _tempSelectedLead,
              onSelectLead: (lead) {
                setState(() {
                  _tempSelectedLead = lead;
                });
              },
              onConfirmSelection: _tempSelectedLead != null
                  ? () {
                      setState(() {
                        _selectedLead = _tempSelectedLead;
                        _viewMode = ViewMode.searchSchedule;
                      });
                    }
                  : null,
              onCancelSelection: _tempSelectedLead != null
                  ? () {
                      setState(() {
                        _tempSelectedLead = null;
                      });
                    }
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScannerOverlay() {
    return Container(
      color: const Color(0xFF020617),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0x803B82F6), width: 4),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(
                    LucideIcons.qrCode,
                    color: Colors.white30,
                    size: 80,
                  ),
                  AnimatedBuilder(
                    animation: _scannerAnimationController,
                    builder: (context, child) {
                      return Positioned(
                        top: 250 * _scannerAnimationController.value - 10,
                        child: Container(
                          width: 250,
                          height: 2,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                Color(0xFF3B82F6),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Scanning for QR Code...',
              style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),
            GestureDetector(
              onTap: () {
                setState(() {
                  _showScanner = false;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(20),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Cancel',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
