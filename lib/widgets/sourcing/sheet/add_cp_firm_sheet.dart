import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../theme/app_theme.dart';
import '../../dropdown/custom_single_select_dropdown.dart';

class AddCpFirmSheet extends StatefulWidget {
  const AddCpFirmSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddCpFirmSheet(),
    );
  }

  @override
  State<AddCpFirmSheet> createState() => _AddCpFirmSheetState();
}

class _AddCpFirmSheetState extends State<AddCpFirmSheet>
    with SingleTickerProviderStateMixin {
  static const int _totalSteps = 6;
  int _currentStep = 1;

  final Map<String, dynamic> _formData = {
    'firmName': '',
    'contactPerson': '',
    'incorporationDate': '',
    'cin': '',
    'gstNumber': '',
    'reraNumber': '',
    'contactCode': '91',
    'contact': '',
    'altCode': '91',
    'altContact': '',
    'email': '',
    'locationSearch': '',
    'pinCode': '',
    'country': 'india',
    'state': '',
    'city': '',
    'address': '',
    'bankName': '',
    'accountNumber': '',
    'branch': '',
    'ifsc': '',
  };

  final List<Map<String, dynamic>> _assignedProjects = [];
  bool _showProjectPicker = false;
  String? _planPickerFor;
  String? _ownerPickerFor;

  final Map<String, String> _uploadedDocs = {};
  final Map<String, TextEditingController> _controllers = {};

  static const List<Map<String, dynamic>> _steps = [
    {
      'id': 1,
      'name': 'Firm',
      'icon': LucideIcons.building2,
      'color': AppTheme.blue500,
      'subtitle': 'Basic firm information',
    },
    {
      'id': 2,
      'name': 'Contact',
      'icon': LucideIcons.phone,
      'color': AppTheme.emerald500,
      'subtitle': 'Phone numbers and email',
    },
    {
      'id': 3,
      'name': 'Address',
      'icon': LucideIcons.mapPin,
      'color': AppTheme.amber500,
      'subtitle': 'Office address and coordinates',
    },
    {
      'id': 4,
      'name': 'Registration',
      'icon': LucideIcons.shield,
      'color': AppTheme.violet500,
      'subtitle': 'Project & Brokerage Plan Assignment',
    },
    {
      'id': 5,
      'name': 'Documents',
      'icon': LucideIcons.folderOpen,
      'color': AppTheme.teal500,
      'subtitle': 'Upload company verification documents',
    },
    {
      'id': 6,
      'name': 'Bank',
      'icon': LucideIcons.creditCard,
      'color': AppTheme.rose500,
      'subtitle': 'Bank account for commission payouts',
    },
  ];

  static const List<Map<String, dynamic>> _documentTypes = [
    {
      'id': 'incorp',
      'name': 'Incorporation Certificate',
      'sub': 'Company registration',
      'color': Color(0xFF3B82F6),
      'bg': Color(0xFFEFF6FF),
    },
    {
      'id': 'tan',
      'name': 'TAN Certificate',
      'sub': 'Tax Deduction Account',
      'color': Color(0xFF10B981),
      'bg': Color(0xFFF0FDF4),
    },
    {
      'id': 'pan',
      'name': 'Company PAN',
      'sub': 'Business PAN card',
      'color': Color(0xFFA855F7),
      'bg': Color(0xFFFAF5FF),
    },
    {
      'id': 'gst',
      'name': 'GST Certificate',
      'sub': 'GST registration',
      'color': Color(0xFFF59E0B),
      'bg': Color(0xFFFEF3C7),
    },
    {
      'id': 'rera',
      'name': 'RERA Certificate',
      'sub': 'RERA registration',
      'color': Color(0xFFEF4444),
      'bg': Color(0xFFFEF2F2),
    },
    {
      'id': 'addr',
      'name': 'Address Proof',
      'sub': 'Office address',
      'color': Color(0xFF14B8A6),
      'bg': Color(0xFFF0FDFA),
    },
    {
      'id': 'cheque',
      'name': 'Cancelled Cheque',
      'sub': 'Bank verification',
      'color': Color(0xFF0EA5E9),
      'bg': Color(0xFFF0F9FF),
    },
    {
      'id': 'moa',
      'name': 'MOA / AOA',
      'sub': 'Memorandum of Association',
      'color': Color(0xFFF97316),
      'bg': Color(0xFFFFF7ED),
    },
    {
      'id': 'other',
      'name': 'Other Documents',
      'sub': 'Additional documents',
      'color': Color(0xFF64748B),
      'bg': Color(0xFFF8FAFC),
    },
  ];

  static const List<Map<String, dynamic>> _projectOptions = [
    {
      'id': 'p1',
      'name': 'The Canary Sky Oasis',
      'color': [Color(0xFF3B82F6), Color(0xFF4F46E5)],
    },
    {
      'id': 'p2',
      'name': 'Sunrise Apartments',
      'color': [Color(0xFF10B981), Color(0xFF0D9488)],
    },
    {
      'id': 'p3',
      'name': 'Royal Residency',
      'color': [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
    },
    {
      'id': 'p4',
      'name': 'Ocean View Towers',
      'color': [Color(0xFFF59E0B), Color(0xFFD97706)],
    },
  ];

  static const List<Map<String, String>> _planOptions = [
    {'id': 'plan1', 'name': 'Standard 2%', 'sub': '2% on booking value'},
    {'id': 'plan2', 'name': 'Premium 3%', 'sub': '3% + milestone bonus'},
    {'id': 'plan3', 'name': 'Elite 4%', 'sub': '4% on luxury inventory'},
  ];

  static const List<Map<String, dynamic>> _ownerOptions = [
    {
      'id': 'u1',
      'name': 'Rahul Sharma',
      'role': 'Sales Manager',
      'color': [Color(0xFF3B82F6), Color(0xFF4F46E5)],
    },
    {
      'id': 'u2',
      'name': 'Priya Verma',
      'role': 'Sales Lead',
      'color': [Color(0xFF10B981), Color(0xFF0D9488)],
    },
    {
      'id': 'u3',
      'name': 'Anil Kumar',
      'role': 'Channel Manager',
      'color': [Color(0xFFF59E0B), Color(0xFFD97706)],
    },
    {
      'id': 'u4',
      'name': 'Sneha Patel',
      'role': 'Sales Executive',
      'color': [Color(0xFFEC4899), Color(0xFFD946EF)],
    },
  ];

  @override
  void initState() {
    super.initState();
    for (final entry in _formData.entries) {
      if (entry.value is String) {
        _controllers[entry.key] = TextEditingController(
          text: entry.value as String,
        );
      }
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _setField(String field, String value) {
    _formData[field] = value;
    if (field == 'locationSearch' && value.trim().length > 3) {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (!mounted) return;
        setState(() {
          _formData['pinCode'] = '400001';
          _formData['state'] = 'maharashtra';
          _formData['city'] = 'Mumbai';
          _formData['country'] = 'india';
          _controllers['pinCode']?.text = '400001';
          _controllers['city']?.text = 'Mumbai';
        });
      });
    }
  }

  void _nextStep() {
    if (_currentStep < _totalSteps) {
      setState(() => _currentStep++);
    }
  }

  void _prevStep() {
    if (_currentStep > 1) {
      setState(() => _currentStep--);
    }
  }

  void _handleClose() {
    setState(() {
      _currentStep = 1;
      _assignedProjects.clear();
      _uploadedDocs.clear();
    });
    Navigator.of(context).pop();
  }

  Widget _buildFieldLabel({
    required IconData icon,
    required String label,
    required Color color,
    bool required = false,
    Color? textColor,
  }) {
    return Row(
      children: [
        Icon(icon, size: 13, color: color),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
            color: textColor ?? AppTheme.textSecondaryOf(context),
          ),
        ),
        if (required)
          const Text(
            ' *',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFFEF4444),
              fontWeight: FontWeight.w700,
            ),
          ),
      ],
    );
  }

  Widget _buildInputField({
    required String field,
    required String label,
    required IconData icon,
    required Color iconColor,
    String? hint,
    bool required = false,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    int? maxLength,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel(
          icon: icon,
          label: label,
          color: iconColor,
          required: required,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _controllers[field],
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          maxLength: maxLength,
          maxLines: maxLines,
          style: TextStyle(
            fontSize: 12.0, // <-- Set your desired input text size
          ),
          decoration: InputDecoration(
            hintText: hint,
            counterText: '',
            filled: true,
            fillColor: AppTheme.backgroundOf(context).withAlpha(140),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: AppTheme.borderOf(context).withAlpha(120),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: AppTheme.borderOfBorder(context).withAlpha(50),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(16)),
              borderSide: BorderSide(color: AppTheme.blue500, width: 1.5),
            ),
          ),
          onChanged: (v) => _setField(field, v),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.emerald500, AppTheme.teal600],
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              LucideIcons.building2,
              size: 14,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add CP Firm',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimaryOf(context),
                  ),
                ),
                Text(
                  'Complete all steps',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppTheme.textSecondaryOf(context),
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: _handleClose,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppTheme.borderOf(context).withAlpha(100),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                LucideIcons.x,
                size: 15,
                color: Color(0xFF64748B),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgress() {
    final stepData = _steps.firstWhere((e) => e['id'] == _currentStep);
    final IconData icon = stepData['icon'] as IconData;
    final String name = stepData['name'] as String;
    final String subtitle = stepData['subtitle'] as String;
    final Color color = stepData['color'] as Color;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppTheme.borderOf(context).withAlpha(80)),
          bottom: BorderSide(color: AppTheme.borderOf(context).withAlpha(80)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(_totalSteps, (index) {
              final step = index + 1;
              final isDone = _currentStep > step;
              final isCurrent = _currentStep == step;
              return Expanded(
                child: Container(
                  margin: EdgeInsets.only(
                    right: index == _totalSteps - 1 ? 0 : 3,
                  ),
                  height: 5,
                  decoration: BoxDecoration(
                    color: isDone
                        ? AppTheme.emerald500
                        : isCurrent
                        ? AppTheme.blue500
                        : AppTheme.borderOf(context).withAlpha(100),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: color.withAlpha(25),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 15, color: color),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Step $_currentStep: $name',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimaryOf(context),
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 10,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '$_currentStep/$_totalSteps',
                style: TextStyle(
                  fontSize: 11,
                  color: AppTheme.textSecondaryOf(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStep1() {
    return Column(
      children: [
        _buildInputField(
          field: 'firmName',
          label: 'Firm Name',
          icon: LucideIcons.building2,
          iconColor: AppTheme.blue500,
          hint: 'Enter Firm Name',
          required: true,
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'contactPerson',
          label: 'Contact Person',
          icon: LucideIcons.user,
          iconColor: AppTheme.emerald500,
          hint: 'Enter Contact Person',
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'incorporationDate',
          label: 'Date of Incorporation',
          icon: LucideIcons.calendar,
          iconColor: AppTheme.orange500,
          hint: 'dd/mm/yyyy',
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'cin',
          label: 'CIN Number',
          icon: LucideIcons.hash,
          iconColor: AppTheme.violet500,
          hint: 'Enter CIN Number',
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'gstNumber',
          label: 'GST Number',
          icon: LucideIcons.fileText,
          iconColor: AppTheme.emerald500,
          hint: 'Enter GST Number',
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'reraNumber',
          label: 'RERA Registration Number',
          icon: LucideIcons.fileText,
          iconColor: AppTheme.cyan500,
          hint: 'Enter RERA Registration Number',
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFBFDBFE)),
          ),
          child: Row(
            children: [
              const Icon(
                LucideIcons.helpCircle,
                size: 14,
                color: AppTheme.blue500,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Provide accurate firm details for legal and compliance purposes.',
                  style: TextStyle(fontSize: 11, color: AppTheme.blue600),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      children: [
        _buildPhoneField('contactCode', 'contact', 'Contact Number', true),
        const SizedBox(height: 14),
        _buildPhoneField(
          'altCode',
          'altContact',
          'Alternate Contact Number',
          false,
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'email',
          label: 'Email',
          icon: LucideIcons.mail,
          iconColor: AppTheme.cyan500,
          hint: 'Enter Email',
          keyboardType: TextInputType.emailAddress,
        ),
      ],
    );
  }

  Widget _buildPhoneField(
    String codeField,
    String numField,
    String label,
    bool required,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel(
          icon: LucideIcons.phone,
          label: label,
          color: AppTheme.emerald500,
          required: required,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              height: 48,
              decoration: BoxDecoration(
                color: AppTheme.backgroundOf(context).withAlpha(140),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppTheme.borderOf(context).withAlpha(120),
                ),
              ),
              alignment: Alignment.center,
              child: DropdownButton<String>(
                value: _formData[codeField],
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(value: '91', child: Text('+91')),
                  DropdownMenuItem(value: '1', child: Text('+1')),
                  DropdownMenuItem(value: '44', child: Text('+44')),
                  DropdownMenuItem(value: '971', child: Text('+971')),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _formData[codeField] = v);
                },
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _controllers[numField],
                keyboardType: TextInputType.phone,
                maxLength: 10,
                style: const TextStyle(
                  fontSize: 12.0, // <-- Set your desired input text size
                ),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  counterText: '',
                  hintText: '10 digit number',
                  filled: true,
                  fillColor: AppTheme.backgroundOf(context).withAlpha(140),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: AppTheme.borderOf(context).withAlpha(120),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: AppTheme.borderOf(context).withAlpha(120),
                    ),
                  ),
                ),
                onChanged: (v) => _setField(numField, v),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStep3() {
    final isDark = AppTheme.isDark(context);

    final warningBg = isDark
        ? const Color(0xFF450A0A).withAlpha(102)
        : const Color(0xFFFEF2F2);
    final warningBorder = isDark
        ? const Color(0xFF991B1B).withAlpha(102)
        : const Color(0xFFFDE68A);
    final locationText = isDark
        ? AppTheme.partnerTypeFreelancer
        : AppTheme.redWithAlpha102.withAlpha(102);
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: warningBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: warningBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFieldLabel(
                icon: LucideIcons.mapPin,
                label: 'Location',
                color: AppTheme.orange500,
                textColor: locationText,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _controllers['locationSearch'],
                decoration: InputDecoration(
                  prefixIcon: const Icon(LucideIcons.search, size: 16),
                  hintText: 'Search location',
                  filled: true,
                  fillColor: AppTheme.backgroundOf(context).withAlpha(120),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onChanged: (v) => _setField('locationSearch', v),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _buildInputField(
                field: 'pinCode',
                label: 'Pin Code',
                icon: LucideIcons.mapPin,
                iconColor: AppTheme.rose500,
                keyboardType: TextInputType.number,
                maxLength: 6,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                required: true,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _dropdownField(
                'country',
                LucideIcons.globe,
                AppTheme.blue500,
                'Country',
                const ['India', 'UAE', 'USA'],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _dropdownField(
          'state',
          LucideIcons.flag,
          AppTheme.rose500,
          'State',
          const ['Maharashtra', 'Karnataka', 'Delhi', 'Tamil Nadu'],
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'city',
          label: 'City',
          icon: LucideIcons.map,
          iconColor: AppTheme.violet500,
          required: true,
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'address',
          label: 'Address',
          hint: 'Enter complete address',
          icon: LucideIcons.home,
          iconColor: AppTheme.rose500,
          maxLines: 3,
          required: true,
        ),
      ],
    );
  }

  Widget _dropdownField(
    String field,
    IconData icon,
    Color iconColor,
    String label,
    List<String> items,
  ) {
    final rawValue = _formData[field] as String;
    final String selected = items.firstWhere(
      (item) => item.toLowerCase() == rawValue.toLowerCase(),
      orElse: () => '',
    );
    final selectedValue = selected == '' ? null : selected;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel(
          icon: icon,
          label: label,
          color: iconColor,
          required: true,
        ),
        const SizedBox(height: 8),
        CustomSingleSelectDropdown(
          items: items,
          selectedValue: selectedValue,
          isGreen: true,
          onChanged: (v) {
            if (v != null) {
              setState(() => _formData[field] = v.toLowerCase());
            }
          },
        ),
      ],
    );
  }

  Widget _buildStep4() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel(
          icon: LucideIcons.mapPin,
          label: 'Project & Brokerage Plan Assignment',
          color: AppTheme.rose500,
          required: true,
        ),
        const SizedBox(height: 10),
        InkWell(
          onTap: () => setState(() => _showProjectPicker = !_showProjectPicker),
          borderRadius: BorderRadius.circular(16),
          child: CustomPaint(
            painter: DottedBorderPainter(
              color: AppTheme.assignProjectBorder,
              strokeWidth: 1.5,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Ink(
              width: double.infinity,
              height: 56,
              decoration: BoxDecoration(
                color: AppTheme.assignProjectBg,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    LucideIcons.plus,
                    size: 16,
                    color: AppTheme.assignProjectText,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Assign Project',
                    style: TextStyle(
                      color: AppTheme.assignProjectText,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (_showProjectPicker) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.cardOf(context),
              border: Border.all(color: AppTheme.borderOf(context)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: _projectOptions
                  .where(
                    (p) => !_assignedProjects.any((a) => a['id'] == p['id']),
                  )
                  .map(
                    (p) => InkWell(
                      onTap: () {
                        setState(() {
                          _assignedProjects.add({
                            'id': p['id'],
                            'name': p['name'],
                            'plan': null,
                            'owners': <Map<String, dynamic>>[],
                          });
                          _showProjectPicker = false;
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 4,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: p['color'] as List<Color>,
                                ),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                (p['name'] as String)
                                    .split(' ')
                                    .take(2)
                                    .map((w) => w[0])
                                    .join(''),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              p['name'] as String,
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
        const SizedBox(height: 16),
        if (_assignedProjects.isNotEmpty) ...[
          Text(
            'ASSIGNED (${_assignedProjects.length})',
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.8,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 8),
          ..._assignedProjects.map((p) {
            final projectId = p['id'] as String;
            final hasPlan = p['plan'] != null;
            final owners = p['owners'] as List<Map<String, dynamic>>;

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              color: const Color(0xFFF0F9FF),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: Color(0xFFBFDBFE), width: 1),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: const Color(0xFF3B82F6),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            (p['name'] as String)
                                .split(' ')
                                .take(2)
                                .map((w) => w[0])
                                .join(''),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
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
                                p['name'] as String,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: Color(0xFF1E293B),
                                ),
                              ),
                              const SizedBox(height: 4),
                              GestureDetector(
                                onTap: () => setState(
                                  () => _planPickerFor =
                                      _planPickerFor == projectId
                                      ? null
                                      : projectId,
                                ),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFD1FAE5),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        hasPlan
                                            ? LucideIcons.check
                                            : LucideIcons.plus,
                                        size: 10,
                                        color: const Color(0xFF065F46),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        hasPlan
                                            ? (p['plan']
                                                  as Map<
                                                    String,
                                                    String
                                                  >)['name']!
                                            : 'Assign Plan',
                                        style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF065F46),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            LucideIcons.trash2,
                            size: 16,
                            color: Color(0xFFEF4444),
                          ),
                          onPressed: () => setState(
                            () => _assignedProjects.removeWhere(
                              (x) => x['id'] == projectId,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (_planPickerFor == projectId) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFD1FAE5)),
                        ),
                        child: Column(
                          children: _planOptions
                              .map(
                                (pl) => ListTile(
                                  title: Text(
                                    pl['name']!,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: Text(
                                    pl['sub']!,
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                  trailing: p['plan']?['id'] == pl['id']
                                      ? const Icon(
                                          LucideIcons.check,
                                          size: 16,
                                          color: Colors.green,
                                        )
                                      : null,
                                  onTap: () => setState(() {
                                    p['plan'] = pl;
                                    _planPickerFor = null;
                                  }),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ],
                    const Divider(height: 24, color: Color(0xFFDBEAFE)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              LucideIcons.userPlus,
                              size: 14,
                              color: Color(0xFF7C3AED),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'OWNERS ${owners.isNotEmpty ? '(${owners.length})' : ''}',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF7C3AED),
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                        OutlinedButton.icon(
                          onPressed: () => setState(
                            () => _ownerPickerFor = _ownerPickerFor == projectId
                                ? null
                                : _ownerPickerFor == null
                                ? projectId
                                : null,
                          ),
                          icon: const Icon(
                            LucideIcons.userPlus,
                            size: 12,
                            color: Color(0xFF7C3AED),
                          ),
                          label: const Text(
                            'Add Owner',
                            style: TextStyle(
                              fontSize: 10,
                              color: Color(0xFF7C3AED),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: const Color(0xFFF5F3FF),
                            side: const BorderSide(color: Color(0xFFDDD6FE)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (_ownerPickerFor == projectId) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFDDD6FE)),
                        ),
                        child: Column(
                          children: _ownerOptions
                              .where(
                                (o) => !owners.any((po) => po['id'] == o['id']),
                              )
                              .map(
                                (o) => ListTile(
                                  leading: CircleAvatar(
                                    radius: 12,
                                    backgroundColor:
                                        (o['color'] as List<Color>).first,
                                    child: Text(
                                      (o['name'] as String)
                                          .split(' ')
                                          .map((e) => e[0])
                                          .join(''),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 8,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  title: Text(
                                    o['name'] as String,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  subtitle: Text(
                                    o['role'] as String,
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                  trailing: const Icon(
                                    LucideIcons.plus,
                                    size: 14,
                                    color: Color(0xFF7C3AED),
                                  ),
                                  onTap: () => setState(() {
                                    owners.add(o);
                                    _ownerPickerFor = null;
                                  }),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    if (owners.isEmpty)
                      const Text(
                        'No owner assigned. Leads from this project will be unassigned.',
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF64748B),
                        ),
                      )
                    else
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: owners
                            .map(
                              (o) => Chip(
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  side: const BorderSide(
                                    color: Color(0xFFDDD6FE),
                                  ),
                                ),
                                avatar: CircleAvatar(
                                  backgroundColor:
                                      (o['color'] as List<Color>).first,
                                  child: Text(
                                    (o['name'] as String)
                                        .split(' ')
                                        .map((e) => e[0])
                                        .join(''),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 8,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                label: Text(
                                  o['name'] as String,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF475569),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                onDeleted: () => setState(
                                  () => owners.removeWhere(
                                    (x) => x['id'] == o['id'],
                                  ),
                                ),
                                deleteIconColor: const Color(0xFF94A3B8),
                              ),
                            )
                            .toList(),
                      ),
                  ],
                ),
              ),
            );
          }),
        ],
      ],
    );
  }

  Widget _buildStep5() {
    final uploadedCount = _uploadedDocs.length;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Company Documents',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  'Upload incorporation and compliance docs',
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
            Chip(label: Text('$uploadedCount / 9')),
          ],
        ),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.6,
          ),
          itemCount: _documentTypes.length,
          itemBuilder: (context, idx) {
            final doc = _documentTypes[idx];
            final id = doc['id'] as String;
            final isUploaded = _uploadedDocs.containsKey(id);
            final docColor = doc['color'] as Color;

            final itemChild = Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isUploaded
                    ? const Color.fromARGB(255, 134, 218, 179)
                    : AppTheme.backgroundOf(context),
                border: isUploaded
                    ? Border.all(color: Colors.green, width: 1.5)
                    : null,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(LucideIcons.fileText, size: 14, color: docColor),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          doc['name'] as String,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 10.5,
                            color: AppTheme.textPrimaryOf(context),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            isUploaded ? LucideIcons.check : LucideIcons.upload,
                            size: 16,
                            color: isUploaded ? Colors.green : docColor,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            isUploaded ? 'Uploaded' : 'Browse File',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                              color: isUploaded ? Colors.green : docColor,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            doc['sub'] as String,
                            style: TextStyle(
                              fontSize: 9,
                              color: AppTheme.textSecondaryOf(context),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );

            return InkWell(
              onTap: () {
                setState(() {
                  if (isUploaded) {
                    _uploadedDocs.remove(id);
                  } else {
                    _uploadedDocs[id] = 'document-$id.pdf';
                  }
                });
              },
              borderRadius: BorderRadius.circular(12),
              child: isUploaded
                  ? itemChild
                  : CustomPaint(
                      painter: DottedBorderPainter(
                        color: docColor,
                        strokeWidth: 1.5,
                        borderRadius: BorderRadius.circular(12),
                        dashWidth: 4.0,
                        dashSpace: 3.0,
                      ),
                      child: itemChild,
                    ),
            );
          },
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.cyan[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(LucideIcons.helpCircle, color: Colors.cyan[800], size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'PDF, JPG, PNG accepted. Max 10MB each.',
                  style: TextStyle(color: Colors.cyan[900], fontSize: 10),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep6() {
    return Column(
      children: [
        _buildInputField(
          field: 'bankName',
          label: 'Bank Name',
          icon: LucideIcons.creditCard,
          iconColor: AppTheme.blue500,
          hint: 'Enter Bank Name',
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'accountNumber',
          label: 'Account Number',
          icon: LucideIcons.hash,
          iconColor: AppTheme.emerald500,
          hint: 'Enter Account Number',
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'branch',
          label: 'Branch',
          icon: LucideIcons.mapPin,
          iconColor: AppTheme.orange500,
          hint: 'Enter Branch Name',
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'ifsc',
          label: 'IFSC Code',
          icon: LucideIcons.fileText,
          iconColor: AppTheme.cyan500,
          hint: 'Enter IFSC Code',
          inputFormatters: [UpperCaseTextFormatter()],
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.red[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(LucideIcons.alertCircle, color: Colors.red[800], size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Ensure bank details are accurate to avoid payout issues.',
                  style: TextStyle(color: Colors.red[900], fontSize: 10),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCurrentStepWidget() {
    switch (_currentStep) {
      case 1:
        return _buildStep1();
      case 2:
        return _buildStep2();
      case 3:
        return _buildStep3();
      case 4:
        return _buildStep4();
      case 5:
        return _buildStep5();
      case 6:
        return _buildStep6();
      default:
        return _buildStep1();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final isDark = AppTheme.isDark(context);

    return Container(
      height: MediaQuery.of(context).size.height * 0.95,
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(),
            _buildProgress(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Padding(
                  padding: EdgeInsets.only(bottom: bottomInset),
                  child: _buildCurrentStepWidget(),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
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
                  OutlinedButton.icon(
                    onPressed: _currentStep == 1 ? null : _prevStep,
                    icon: const Icon(LucideIcons.chevronLeft, size: 16),
                    label: const Text('Back'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(100, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_currentStep < _totalSteps) {
                          _nextStep();
                        } else {
                          final name = _formData['firmName'] as String;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Successfully created firm: $name'),
                            ),
                          );
                          _handleClose();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _currentStep == _totalSteps
                            ? Colors.green[700]
                            : AppTheme.blue500,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _currentStep == _totalSteps
                                ? 'Save Firm'
                                : 'Continue',
                          ),
                          if (_currentStep < _totalSteps) ...[
                            const SizedBox(width: 4),
                            const Icon(LucideIcons.chevronRight, size: 16),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}

class DottedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final BorderRadius borderRadius;
  final double dashWidth;
  final double dashSpace;

  DottedBorderPainter({
    required this.color,
    this.strokeWidth = 1.5,
    required this.borderRadius,
    this.dashWidth = 4.0,
    this.dashSpace = 3.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final RRect rrect = borderRadius.toRRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
    );
    final Path path = Path()..addRRect(rrect);

    final Path dashedPath = Path();
    double distance = 0.0;
    for (final PathMetric pathMetric in path.computeMetrics()) {
      while (distance < pathMetric.length) {
        dashedPath.addPath(
          pathMetric.extractPath(distance, distance + dashWidth),
          Offset.zero,
        );
        distance += dashWidth + dashSpace;
      }
    }
    canvas.drawPath(dashedPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
