import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../theme/app_theme.dart';
import '../../dropdown/custom_single_select_dropdown.dart';

class AddChannelPartnerSheet extends StatefulWidget {
  const AddChannelPartnerSheet({super.key});

  @override
  State<AddChannelPartnerSheet> createState() => _AddChannelPartnerSheetState();
}

class _AddChannelPartnerSheetState extends State<AddChannelPartnerSheet> {
  static const int _totalSteps = 7;

  int _currentStep = 1;

  final Map<String, dynamic> _formData = {
    'firstName': '',
    'middleName': '',
    'lastName': '',
    'dob': '',
    'aadhaarNo': '',
    'panNo': '',
    'mobile': '',
    'email': '',
    'gender': 'male',
    'locationSearch': '',
    'pinCode': '',
    'country': 'india',
    'state': '',
    'city': '',
    'address': '',
    'partnerType': 'freelancer',
    'firmName': '',
    'project': '',
    'brokeragePlan': '',
    'reraNo': '',
    'gstNo': '',
    'mobileAccess': 'yes',
    'bankName': '',
    'accountNo': '',
    'branch': '',
    'ifscCode': '',
    'role': '',
  };

  final Map<String, bool> _uploadedDocs = <String, bool>{};
  final Set<String> _selectedUsers = <String>{};
  final Map<String, TextEditingController> _controllers =
      <String, TextEditingController>{};

  static const List<Map<String, dynamic>> _steps = [
    {
      'id': 1,
      'name': 'Basic',
      'icon': LucideIcons.user,
      'color': AppTheme.blue500,
    },
    {
      'id': 2,
      'name': 'Address',
      'icon': LucideIcons.mapPin,
      'color': AppTheme.orange500,
    },
    {
      'id': 3,
      'name': 'Config',
      'icon': LucideIcons.settings,
      'color': AppTheme.violet500,
    },
    {
      'id': 4,
      'name': 'Docs',
      'icon': LucideIcons.fileText,
      'color': AppTheme.emerald500,
    },
    {
      'id': 5,
      'name': 'Access',
      'icon': LucideIcons.smartphone,
      'color': AppTheme.teal500,
    },
    {
      'id': 6,
      'name': 'Bank',
      'icon': LucideIcons.creditCard,
      'color': AppTheme.amber500,
    },
    {
      'id': 7,
      'name': 'Team',
      'icon': LucideIcons.users,
      'color': AppTheme.rose500,
    },
  ];

  static const List<Map<String, dynamic>> _documentTypes = [
    {
      'id': 'pan',
      'name': 'PAN Card',
      'required': true,
      'description': 'Personal PAN card',
      'color': Color(0xFFEF4444),
      'bg': Color(0xFFFEF2F2),
    },
    {
      'id': 'aadhaar',
      'name': 'Aadhaar Card',
      'required': true,
      'description': 'Front & back',
      'color': Color(0xFF3B82F6),
      'bg': Color(0xFFEFF6FF),
    },
    {
      'id': 'rera',
      'name': 'RERA Cert',
      'required': false,
      'description': 'If registered',
      'color': Color(0xFF22C55E),
      'bg': Color(0xFFF0FDF4),
    },
    {
      'id': 'address',
      'name': 'Address Proof',
      'required': false,
      'description': 'Utility bill',
      'color': Color(0xFFF97316),
      'bg': Color(0xFFFFF7ED),
    },
    {
      'id': 'cheque',
      'name': 'Cancelled Cheque',
      'required': false,
      'description': 'Bank verification',
      'color': Color(0xFFA855F7),
      'bg': Color(0xFFFAF5FF),
    },
    {
      'id': 'photo',
      'name': 'Photo',
      'required': false,
      'description': 'Recent photo',
      'color': Color(0xFF14B8A6),
      'bg': Color(0xFFF0FDFA),
    },
  ];

  static const Map<String, List<Map<String, String>>> _roleUsers = {
    'sales-manager': [
      {'id': 'sm1', 'name': 'Rahul Sharma', 'avatar': 'RS'},
      {'id': 'sm2', 'name': 'Priya Patel', 'avatar': 'PP'},
      {'id': 'sm3', 'name': 'Amit Kumar', 'avatar': 'AK'},
    ],
    'relationship-manager': [
      {'id': 'rm1', 'name': 'Sneha Gupta', 'avatar': 'SG'},
      {'id': 'rm2', 'name': 'Vikram Singh', 'avatar': 'VS'},
      {'id': 'rm3', 'name': 'Neha Joshi', 'avatar': 'NJ'},
      {'id': 'rm4', 'name': 'Karan Mehta', 'avatar': 'KM'},
    ],
    'team-lead': [
      {'id': 'tl1', 'name': 'Rajesh Verma', 'avatar': 'RV'},
      {'id': 'tl2', 'name': 'Anita Desai', 'avatar': 'AD'},
    ],
    'executive': [
      {'id': 'ex1', 'name': 'Mohit Agarwal', 'avatar': 'MA'},
      {'id': 'ex2', 'name': 'Pooja Reddy', 'avatar': 'PR'},
      {'id': 'ex3', 'name': 'Suresh Nair', 'avatar': 'SN'},
      {'id': 'ex4', 'name': 'Deepa Iyer', 'avatar': 'DI'},
      {'id': 'ex5', 'name': 'Arvind Das', 'avatar': 'AD'},
    ],
  };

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

  void _setFieldAndRefresh(String field, String value) {
    setState(() => _setField(field, value));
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
      _selectedUsers.clear();
    });
    Navigator.of(context).pop();
  }

  void _toggleUserSelection(String userId) {
    setState(() {
      if (_selectedUsers.contains(userId)) {
        _selectedUsers.remove(userId);
      } else {
        _selectedUsers.add(userId);
      }
    });
  }

  Widget _buildFieldLabel({
    required IconData icon,
    required String label,
    required Color color,
    bool required = false,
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
            color: AppTheme.textSecondaryOf(context),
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
          style: const TextStyle(
            fontSize: 12.0, // <-- Set your desired input text size
          ),
          decoration: InputDecoration(
            hintText: hint,
            counterText: '',
            filled: true,
            fillColor: AppTheme.cardOf(context).withAlpha(140),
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
            focusedBorder: const OutlineInputBorder(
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
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.blue500, AppTheme.indigo600],
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(LucideIcons.user, size: 14, color: Colors.white),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add Partner',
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
    final Color color = stepData['color'] as Color;

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppTheme.borderOf(context).withAlpha(80)),
          bottom: BorderSide(color: AppTheme.borderOf(context).withAlpha(80)),
        ),
      ),
      child: Column(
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
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: color.withAlpha(25),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 15, color: color),
              ),
              const SizedBox(width: 8),
              Text(
                'Step $_currentStep: $name',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimaryOf(context),
                ),
              ),
              const Spacer(),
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
          field: 'firstName',
          label: 'First Name',
          icon: LucideIcons.user,
          iconColor: AppTheme.blue500,
          hint: 'Enter first name',
          required: true,
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'middleName',
          label: 'Middle Name',
          icon: LucideIcons.user,
          iconColor: const Color(0xFF94A3B8),
          hint: 'Enter middle name (optional)',
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'lastName',
          label: 'Last Name',
          icon: LucideIcons.user,
          iconColor: AppTheme.blue500,
          hint: 'Enter last name',
          required: true,
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'dob',
          label: 'Date of Birth',
          icon: LucideIcons.calendar,
          iconColor: AppTheme.orange500,
          hint: 'dd/mm/yyyy',
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'aadhaarNo',
          label: 'Aadhaar Number',
          icon: LucideIcons.hash,
          iconColor: AppTheme.violet500,
          hint: 'Enter 12 digit Aadhaar number',
          keyboardType: TextInputType.number,
          maxLength: 12,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              '${(_controllers['aadhaarNo']?.text.length ?? 0)}/12 digits',
              style: TextStyle(
                fontSize: 10,
                color: AppTheme.textSecondaryOf(context),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        _buildInputField(
          field: 'panNo',
          label: 'PAN Number',
          icon: LucideIcons.fileText,
          iconColor: AppTheme.emerald500,
          hint: 'ABCDE1234F',
          inputFormatters: [UpperCaseTextFormatter()],
        ),
        const SizedBox(height: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFieldLabel(
              icon: LucideIcons.phone,
              label: 'Mobile Number',
              color: AppTheme.emerald500,
              required: true,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  width: 54,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppTheme.cardOf(context).withAlpha(140),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppTheme.borderOf(context).withAlpha(120),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '+91',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimaryOf(context),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _controllers['mobile'],
                    keyboardType: TextInputType.number,
                    maxLength: 10,
                    style: const TextStyle(
                      fontSize: 12.0, // <-- Set your desired input text size
                    ),
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      counterText: '',
                      hintText: '10 digit number',
                      filled: true,
                      fillColor: AppTheme.cardOf(context).withAlpha(140),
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
                    onChanged: (v) => _setField('mobile', v),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 14),
        _buildInputField(
          field: 'email',
          label: 'Email Address',
          icon: LucideIcons.mail,
          iconColor: AppTheme.blue500,
          hint: 'partner@email.com',
          required: true,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFieldLabel(
              icon: LucideIcons.users,
              label: 'Gender',
              color: AppTheme.rose500,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _genderOption('male', 'Male'),
                const SizedBox(width: 8),
                _genderOption('female', 'Female'),
                const SizedBox(width: 8),
                _genderOption('others', 'Others'),
              ],
            ),
          ],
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
                  'Provide accurate contact details for verification and communication.',
                  style: TextStyle(fontSize: 11, color: AppTheme.blue600),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _genderOption(String value, String label) {
    final selected = _formData['gender'] == value;
    return Expanded(
      child: InkWell(
        onTap: () => _setFieldAndRefresh('gender', value),
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 42,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected
                ? const Color(0xFFEFF6FF)
                : AppTheme.cardOf(context).withAlpha(140),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected
                  ? AppTheme.blue500
                  : AppTheme.borderOf(context).withAlpha(120),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: selected
                  ? AppTheme.blue600
                  : AppTheme.textPrimaryOf(context),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStep2() {
    return Column(
      children: [
        _buildInputField(
          field: 'locationSearch',
          label: 'Location Search',
          icon: LucideIcons.search,
          iconColor: AppTheme.blue500,
          hint: 'Search for a location, area, or landmark...',
        ),
        const SizedBox(height: 6),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Search and select location to auto-fill address fields',
            style: TextStyle(
              fontSize: 10,
              color: AppTheme.textSecondaryOf(context),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Divider(color: AppTheme.borderOf(context).withAlpha(80), height: 1),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildInputField(
                field: 'pinCode',
                label: 'Pin Code',
                icon: LucideIcons.mapPin,
                iconColor: AppTheme.rose500,
                hint: '6 digit code',
                keyboardType: TextInputType.number,
                maxLength: 6,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _dropdownField(
                icon: LucideIcons.globe,
                iconColor: AppTheme.blue500,
                label: 'Country',
                field: 'country',
                items: const {'india': 'India', 'usa': 'USA', 'uk': 'UK'},
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _dropdownField(
                icon: LucideIcons.mapPin,
                iconColor: AppTheme.orange500,
                label: 'State',
                field: 'state',
                items: const {
                  'maharashtra': 'Maharashtra',
                  'karnataka': 'Karnataka',
                  'delhi': 'Delhi',
                  'tamil-nadu': 'Tamil Nadu',
                },
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildInputField(
                field: 'city',
                label: 'City',
                icon: LucideIcons.building,
                iconColor: AppTheme.indigo500,
                hint: 'Enter city',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildInputField(
          field: 'address',
          label: 'Full Address',
          icon: LucideIcons.home,
          iconColor: AppTheme.teal500,
          hint: 'Enter complete address with landmark...',
          maxLines: 3,
        ),
      ],
    );
  }

  Widget _dropdownField({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String field,
    required Map<String, String> items,
  }) {
    final rawValue = _formData[field] as String;
    final selectedValue = items[rawValue];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel(icon: icon, label: label, color: iconColor),
        const SizedBox(height: 8),
        CustomSingleSelectDropdown(
          items: items.values.toList(),
          selectedValue: selectedValue,
          isGreen: true,
          onChanged: (v) {
            if (v != null) {
              final selectedKey = items.entries
                  .firstWhere(
                    (entry) => entry.value == v,
                    orElse: () => const MapEntry('', ''),
                  )
                  .key;
              if (selectedKey.isNotEmpty) {
                _setFieldAndRefresh(field, selectedKey);
              }
            }
          },
        ),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFieldLabel(
              icon: LucideIcons.building,
              label: 'Select Partner Type',
              color: AppTheme.violet500,
            ),
            const SizedBox(height: 8),
            _partnerTypeCard(
              value: 'freelancer',
              title: 'Freelancer',
              subtitle:
                  'Individual solo channel partner who works independently',
              icon: LucideIcons.user,
              activeColor: AppTheme.violet500,
              chips: const [
                {
                  'text': 'Works independently',
                  'bg': Color(0xFFEFF6FF),
                  'fg': Color(0xFF2563EB),
                },
                {
                  'text': 'Direct partnership',
                  'bg': Color(0xFFF0FDF4),
                  'fg': Color(0xFF15803D),
                },
                {
                  'text': 'Individual commission',
                  'bg': Color(0xFFFFF7ED),
                  'fg': Color(0xFFEA580C),
                },
              ],
            ),
            const SizedBox(height: 10),
            _partnerTypeCard(
              value: 'firm',
              title: 'Firm',
              subtitle: 'Partner works in a firm - select the associated firm',
              icon: LucideIcons.building,
              activeColor: AppTheme.blue500,
              chips: const [
                {
                  'text': 'Works under CP firm',
                  'bg': Color(0xFFEFF6FF),
                  'fg': Color(0xFF2563EB),
                },
                {
                  'text': 'Part of team',
                  'bg': Color(0xFFF0FDF4),
                  'fg': Color(0xFF15803D),
                },
                {
                  'text': 'Firm-based commission',
                  'bg': Color(0xFFFFF7ED),
                  'fg': Color(0xFFEA580C),
                },
              ],
            ),
          ],
        ),
        if (_formData['partnerType'] == 'firm') ...[
          const SizedBox(height: 12),
          _buildInputField(
            field: 'firmName',
            label: 'Firm Name',
            icon: LucideIcons.building2,
            iconColor: const Color(0xFF64748B),
            hint: 'Enter associated firm name',
          ),
        ],
        const SizedBox(height: 12),
        _dropdownField(
          icon: LucideIcons.building2,
          iconColor: AppTheme.blue500,
          label: 'Project',
          field: 'project',
          items: const {
            'sunrise': 'Sunrise Apartments',
            'ocean': 'Ocean View',
            'royal': 'Royal Residency',
          },
        ),
        const SizedBox(height: 12),
        _dropdownField(
          icon: LucideIcons.trendingUp,
          iconColor: AppTheme.emerald500,
          label: 'Brokerage Plan',
          field: 'brokeragePlan',
          items: const {
            'standard': 'Standard - 2%',
            'premium': 'Premium - 3%',
            'elite': 'Elite - 4%',
          },
        ),
        const SizedBox(height: 12),
        _buildInputField(
          field: 'reraNo',
          label: 'RERA Registration Number',
          icon: LucideIcons.fileText,
          iconColor: AppTheme.amber500,
          hint: 'Enter RERA registration number (e.g., A52000001234)',
        ),
        const SizedBox(height: 12),
        _buildInputField(
          field: 'gstNo',
          label: 'GST Number',
          icon: LucideIcons.hash,
          iconColor: AppTheme.violet500,
          hint: 'Enter GST number (e.g., 27AABCU9603R1ZM)',
          inputFormatters: [UpperCaseTextFormatter()],
        ),
      ],
    );
  }

  Widget _partnerTypeCard({
    required String value,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color activeColor,
    required List<Map<String, dynamic>> chips,
  }) {
    final selected = _formData['partnerType'] == value;
    return InkWell(
      onTap: () => _setFieldAndRefresh('partnerType', value),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: selected
              ? LinearGradient(
                  colors: [activeColor.withAlpha(12), activeColor.withAlpha(6)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: selected ? null : AppTheme.cardOf(context).withAlpha(140),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected
                ? activeColor.withAlpha(140)
                : AppTheme.borderOf(context).withAlpha(120),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: selected
                    ? activeColor.withAlpha(18)
                    : AppTheme.borderOf(context).withAlpha(70),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 18,
                color: selected ? activeColor : const Color(0xFF64748B),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: selected
                                ? activeColor
                                : AppTheme.textPrimaryOf(context),
                          ),
                        ),
                      ),
                      if (selected)
                        Icon(
                          LucideIcons.checkCircle2,
                          size: 17,
                          color: activeColor,
                        ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 11,
                      color: AppTheme.textSecondaryOf(context),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: chips.map((c) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: c['bg'],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          (c['text'] as String),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: c['fg'] as Color,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep4() {
    final uploadedCount = _uploadedDocs.values.where((e) => e).length;

    return Column(
      children: [
        Row(
          children: [
            Text(
              'DOCUMENTS',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppTheme.textSecondaryOf(context),
                letterSpacing: 0.5,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '$uploadedCount/6',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF15803D),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _documentTypes.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.3,
          ),
          itemBuilder: (context, index) {
            final doc = _documentTypes[index];
            final id = doc['id'] as String;
            final uploaded = _uploadedDocs[id] ?? false;
            final color = doc['color'] as Color;
            final bg = doc['bg'] as Color;

            return InkWell(
              onTap: () => setState(() => _uploadedDocs[id] = !uploaded),
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: uploaded
                      ? const Color(0xFFF0FDF4)
                      : AppTheme.cardOf(context).withAlpha(120),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: uploaded
                        ? const Color(0xFF34D399)
                        : AppTheme.borderOf(context).withAlpha(120),
                    style: uploaded ? BorderStyle.solid : BorderStyle.solid,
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
                            color: bg,
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Icon(
                            LucideIcons.fileText,
                            size: 13,
                            color: color,
                          ),
                        ),
                        const Spacer(),
                        if (uploaded)
                          const Icon(
                            LucideIcons.checkCircle2,
                            size: 16,
                            color: Color(0xFF10B981),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${doc['name']}${(doc['required'] as bool) ? ' *' : ''}',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: !uploaded
                            ? AppTheme.textPrimaryOf(context)
                            : AppTheme.emerald500,
                      ),
                    ),
                    Text(
                      doc['description'] as String,
                      style: TextStyle(
                        fontSize: 10,
                        color: AppTheme.textSecondaryOf(context),
                      ),
                    ),
                    if (!uploaded) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Tap to upload',
                        style: TextStyle(
                          fontSize: 10,
                          color: AppTheme.blue600,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          decoration: BoxDecoration(
            color: AppTheme.cardOf(context).withAlpha(120),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.borderOf(context).withAlpha(100),
            ),
          ),
          child: Row(
            children: [
              Icon(
                LucideIcons.helpCircle,
                size: 13,
                color: AppTheme.textSecondaryOf(context),
              ),
              const SizedBox(width: 6),
              Text(
                'PDF, JPG, PNG accepted. Max 10MB each.',
                style: TextStyle(
                  fontSize: 11,
                  color: AppTheme.textSecondaryOf(context),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep5() {
    return Column(
      children: [
        _accessCard(
          value: 'yes',
          title: 'Enable Access',
          subtitle: 'Full mobile app features',
          icon: LucideIcons.smartphone,
          color: AppTheme.emerald500,
          features: const [
            'Push notifications',
            'Real-time analytics',
            'In-app messaging',
            'Quick lead submissions',
          ],
        ),
        const SizedBox(height: 10),
        _accessCard(
          value: 'no',
          title: 'No Access',
          subtitle: 'Web portal only',
          icon: LucideIcons.x,
          color: AppTheme.rose500,
          features: const [],
        ),
      ],
    );
  }

  Widget _accessCard({
    required String value,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required List<String> features,
  }) {
    final selected = _formData['mobileAccess'] == value;
    return InkWell(
      onTap: () => _setFieldAndRefresh('mobileAccess', value),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected
              ? color.withAlpha(10)
              : AppTheme.cardOf(context).withAlpha(140),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? color : AppTheme.borderOf(context).withAlpha(120),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: selected
                    ? color.withAlpha(20)
                    : AppTheme.borderOf(context).withAlpha(80),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(
                icon,
                size: 18,
                color: selected ? color : AppTheme.textSecondaryOf(context),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: selected
                                ? color
                                : AppTheme.textPrimaryOf(context),
                          ),
                        ),
                      ),
                      if (selected)
                        Icon(LucideIcons.checkCircle2, size: 16, color: color),
                    ],
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 11,
                      color: AppTheme.textSecondaryOf(context),
                    ),
                  ),
                  if (features.isNotEmpty && selected) ...[
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 18,
                      runSpacing: 6,
                      children: features
                          .map(
                            (f) => Text(
                              '✓ $f',
                              style: TextStyle(
                                fontSize: 10.5,
                                color: color,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep6() {
    return Column(
      children: [
        _buildInputField(
          field: 'bankName',
          label: 'Bank Name',
          icon: LucideIcons.building,
          iconColor: AppTheme.blue500,
          hint: 'Enter bank name',
        ),
        const SizedBox(height: 12),
        _buildInputField(
          field: 'accountNo',
          label: 'Account Number',
          icon: LucideIcons.hash,
          iconColor: AppTheme.violet500,
          hint: 'Enter account number',
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildInputField(
                field: 'branch',
                label: 'Branch',
                icon: LucideIcons.mapPin,
                iconColor: AppTheme.orange500,
                hint: 'Branch name',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildInputField(
                field: 'ifscCode',
                label: 'IFSC Code',
                icon: LucideIcons.fileText,
                iconColor: AppTheme.emerald500,
                hint: 'IFSC code',
                inputFormatters: [UpperCaseTextFormatter()],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFBEB),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFFDE68A)),
          ),
          child: Row(
            children: const [
              Icon(LucideIcons.alertCircle, size: 13, color: Color(0xFFD97706)),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Bank details are used for commission payouts. Ensure accuracy.',
                  style: TextStyle(fontSize: 11, color: Color(0xFFB45309)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep7() {
    final role = _formData['role'] as String;
    final availableUsers = role.isEmpty
        ? <Map<String, String>>[]
        : (_roleUsers[role] ?? const []);

    return Column(
      children: [
        _dropdownField(
          icon: LucideIcons.briefcase,
          iconColor: AppTheme.rose500,
          label: 'Select Role',
          field: 'role',
          items: const {
            'sales-manager': 'Sales Manager',
            'relationship-manager': 'Relationship Manager',
            'team-lead': 'Team Lead',
            'executive': 'Executive',
          },
        ),
        if (role.isNotEmpty) ...[
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                _buildFieldLabel(
                  icon: LucideIcons.users,
                  label: 'Assign Users',
                  color: AppTheme.blue500,
                ),
                const Spacer(),
                if (_selectedUsers.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${_selectedUsers.length} selected',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.blue600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          ...availableUsers.map((u) {
            final id = u['id']!;
            final selected = _selectedUsers.contains(id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                onTap: () => _toggleUserSelection(id),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xFFEFF6FF)
                        : AppTheme.cardOf(context).withAlpha(140),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: selected
                          ? AppTheme.blue500
                          : AppTheme.borderOf(context).withAlpha(120),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: selected
                              ? AppTheme.blue500
                              : AppTheme.borderOf(context).withAlpha(120),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          u['avatar']!,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: selected
                                ? Colors.white
                                : AppTheme.textPrimaryOf(context),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          u['name']!,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: selected
                                ? AppTheme.blue600
                                : AppTheme.textPrimaryOf(context),
                          ),
                        ),
                      ),
                      Checkbox(
                        value: selected,
                        onChanged: (_) => _toggleUserSelection(id),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFBFDBFE)),
          ),
          child: const Row(
            children: [
              Icon(LucideIcons.helpCircle, size: 13, color: AppTheme.blue500),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Select one or more users to assign leads from this partner.',
                  style: TextStyle(fontSize: 11, color: AppTheme.blue600),
                ),
              ),
            ],
          ),
        ),
        if (_selectedUsers.length > 1) ...[
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFBEB),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFFDE68A)),
            ),
            child: Text(
              'Round Robin Assignment: Leads will be distributed among ${_selectedUsers.length} selected users.',
              style: const TextStyle(fontSize: 11, color: Color(0xFFB45309)),
            ),
          ),
        ],
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.cardOf(context).withAlpha(140),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.borderOf(context).withAlpha(120),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'PARTNER SUMMARY',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textSecondaryOf(context),
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 8),
              _summaryRow(
                'Name',
                '${_formData['firstName']} ${_formData['lastName']}'
                        .trim()
                        .isEmpty
                    ? '—'
                    : '${_formData['firstName']} ${_formData['lastName']}',
              ),
              _summaryRow(
                'Type',
                (_formData['partnerType'] as String).isEmpty
                    ? '—'
                    : (_formData['partnerType'] as String),
              ),
              _summaryRow(
                'Mobile Access',
                _formData['mobileAccess'] == 'yes' ? 'Enabled' : 'Disabled',
                valueColor: _formData['mobileAccess'] == 'yes'
                    ? AppTheme.emerald500
                    : AppTheme.rose500,
              ),
              _summaryRow(
                'Assigned Users',
                _selectedUsers.isEmpty ? '—' : '${_selectedUsers.length}',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _summaryRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: AppTheme.textSecondaryOf(context),
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: valueColor ?? AppTheme.textPrimaryOf(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentStep() {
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
      case 7:
        return _buildStep7();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildFooter(BuildContext context, double bottomPadding, bool isDark) {
    return Container(
      padding: EdgeInsets.only(
        left: 12,
        right: 12,
        top: 10,
        bottom: bottomPadding > 0 ? bottomPadding + 8 : 14,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? AppTheme.darkSurface.withAlpha(230)
            : AppTheme.cardOf(context).withAlpha(248),
        border: Border(
          top: BorderSide(
            color: AppTheme.borderOf(context).withAlpha(isDark ? 200 : 230),
          ),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            height: 46,
            child: OutlinedButton(
              onPressed: _currentStep == 1 ? null : _prevStep,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.textPrimaryOf(context),
                side: BorderSide(
                  color: AppTheme.borderOf(context).withAlpha(100),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    LucideIcons.chevronLeft,
                    size: 16,
                    color: AppTheme.textPrimaryOf(context),
                  ),
                  SizedBox(width: 6),
                  Text(
                    'Back',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: AppTheme.textPrimaryOf(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                gradient: _currentStep < _totalSteps
                    ? const LinearGradient(
                        colors: [AppTheme.blue500, AppTheme.indigo600],
                      )
                    : const LinearGradient(
                        colors: [AppTheme.emerald500, AppTheme.teal600],
                      ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: ElevatedButton(
                onPressed: _currentStep < _totalSteps
                    ? _nextStep
                    : () {
                        debugPrint(
                          'Form submitted: $_formData, selectedUsers: $_selectedUsers',
                        );
                        _handleClose();
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _currentStep < _totalSteps ? 'Continue' : 'Save Partner',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(
                      _currentStep < _totalSteps
                          ? LucideIcons.chevronRight
                          : LucideIcons.check,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final isDark = AppTheme.isDark(context);
    return Container(
      height: MediaQuery.of(context).size.height * 0.95,
      decoration: BoxDecoration(
        color: AppTheme.backgroundOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 8, bottom: 6),
            width: 70,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.borderOf(context).withAlpha(140),
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          _buildHeader(),
          _buildProgress(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(10, 12, 10, 8),
              child: _buildCurrentStep(),
            ),
          ),
          _buildFooter(context, bottomPadding, isDark),
        ],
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
    return newValue.copyWith(text: newValue.text.toUpperCase());
  }
}
