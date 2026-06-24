import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../theme/app_theme.dart';

class AddChannelPartnerBottomSheet extends StatefulWidget {
  const AddChannelPartnerBottomSheet({super.key});

  @override
  State<AddChannelPartnerBottomSheet> createState() =>
      _AddChannelPartnerBottomSheetState();

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddChannelPartnerBottomSheet(),
    );
  }
}

class _AddChannelPartnerBottomSheetState
    extends State<AddChannelPartnerBottomSheet> {
  int _currentStep = 1;
  final int _totalSteps = 7;

  // Form Data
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
    'country': 'India',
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

  final Map<String, bool> _uploadedDocs = {};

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

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final isDark = AppTheme.isDark(context);
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: AppTheme.backgroundOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle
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
          _buildHeader(),

          // Progress Bar
          _buildProgressBar(),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: _buildCurrentStep(),
            ),
          ),

          // Footer
          _buildFooter(context, bottomPadding, isDark),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    String title = '';
    IconData icon = LucideIcons.user;
    Color color = AppTheme.blue500;

    switch (_currentStep) {
      case 1:
        title = 'Basic Details';
        icon = LucideIcons.user;
        color = AppTheme.blue500;
        break;
      case 2:
        title = 'Location & Address';
        icon = LucideIcons.mapPin;
        color = AppTheme.orange500;
        break;
      case 3:
        title = 'Partner Config';
        icon = LucideIcons.settings;
        color = AppTheme.violet500;
        break;
      case 4:
        title = 'Documents';
        icon = LucideIcons.fileText;
        color = AppTheme.emerald500;
        break;
      case 5:
        title = 'Access Control';
        icon = LucideIcons.smartphone;
        color = AppTheme.teal500;
        break;
      case 6:
        title = 'Bank Details';
        icon = LucideIcons.creditCard;
        color = AppTheme.amber500;
        break;
      case 7:
        title = 'Team Assignment';
        icon = LucideIcons.users;
        color = AppTheme.rose500;
        break;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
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
                    'Add Channel Partner',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSecondaryOf(context),
                    ),
                  ),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimaryOf(context),
                    ),
                  ),
                ],
              ),
            ],
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(LucideIcons.x, size: 20),
            style: IconButton.styleFrom(
              backgroundColor: AppTheme.cardOf(context),
              foregroundColor: AppTheme.textSecondaryOf(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.cardOf(context).withAlpha(100),
        border: Border(
          bottom: BorderSide(color: AppTheme.borderOf(context).withAlpha(50)),
        ),
      ),
      child: Row(
        children: List.generate(_totalSteps, (index) {
          final step = index + 1;
          final isActive = step == _currentStep;
          final isCompleted = step < _currentStep;

          return Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(right: index == _totalSteps - 1 ? 0 : 4),
              decoration: BoxDecoration(
                color: isCompleted
                    ? AppTheme.emerald500
                    : isActive
                    ? AppTheme.blue500
                    : AppTheme.borderOf(context).withAlpha(80),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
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
        return const SizedBox();
    }
  }

  Widget _buildStep1() {
    return Column(
      children: [
        _buildTextField(
          label: 'First Name',
          field: 'firstName',
          icon: LucideIcons.user,
          iconColor: AppTheme.blue500,
          required: true,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          label: 'Middle Name',
          field: 'middleName',
          icon: LucideIcons.user,
          iconColor: Colors.blueGrey,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          label: 'Last Name',
          field: 'lastName',
          icon: LucideIcons.user,
          iconColor: AppTheme.blue500,
          required: true,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          label: 'Date of Birth',
          field: 'dob',
          icon: LucideIcons.calendar,
          iconColor: AppTheme.orange500,
          hint: 'DD/MM/YYYY',
        ),
        const SizedBox(height: 16),
        _buildTextField(
          label: 'Aadhaar Number',
          field: 'aadhaarNo',
          icon: LucideIcons.hash,
          iconColor: AppTheme.violet500,
          hint: '12 digit Aadhaar number',
          maxLength: 12,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          label: 'PAN Number',
          field: 'panNo',
          icon: LucideIcons.fileText,
          iconColor: AppTheme.emerald500,
          hint: 'ABCDE1234F',
        ),
        const SizedBox(height: 16),
        _buildPhoneField(),
        const SizedBox(height: 16),
        _buildTextField(
          label: 'Email Address',
          field: 'email',
          icon: LucideIcons.mail,
          iconColor: AppTheme.blue500,
          required: true,
          hint: 'partner@email.com',
        ),
        const SizedBox(height: 16),
        _buildGenderSelection(),
      ],
    );
  }

  Widget _buildStep2() {
    // Simplified for now, will expand later
    return Column(
      children: [
        _buildTextField(
          label: 'Location Search',
          field: 'locationSearch',
          icon: LucideIcons.search,
          iconColor: AppTheme.blue500,
          hint: 'Search area or landmark...',
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                label: 'Pin Code',
                field: 'pinCode',
                icon: LucideIcons.mapPin,
                iconColor: AppTheme.rose500,
                hint: '6 digits',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTextField(
                label: 'City',
                field: 'city',
                icon: LucideIcons.building,
                iconColor: AppTheme.indigo500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildTextField(
          label: 'Full Address',
          field: 'address',
          icon: LucideIcons.home,
          iconColor: AppTheme.teal500,
          maxLines: 3,
        ),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildPartnerTypeSelection(),
        const SizedBox(height: 20),
        _buildTextField(
          label: 'Associated Project',
          field: 'project',
          icon: LucideIcons.building2,
          iconColor: AppTheme.blue500,
          required: true,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          label: 'Brokerage Plan',
          field: 'brokeragePlan',
          icon: LucideIcons.trendingUp,
          iconColor: AppTheme.emerald500,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          label: 'RERA Number',
          field: 'reraNo',
          icon: LucideIcons.award,
          iconColor: AppTheme.amber500,
        ),
      ],
    );
  }

  Widget _buildStep4() {
    final docs = [
      {'id': 'pan', 'name': 'PAN Card', 'color': Colors.red},
      {'id': 'aadhaar', 'name': 'Aadhaar Card', 'color': Colors.blue},
      {'id': 'rera', 'name': 'RERA Certificate', 'color': Colors.green},
      {'id': 'address', 'name': 'Address Proof', 'color': Colors.orange},
      {'id': 'cheque', 'name': 'Cancelled Cheque', 'color': Colors.purple},
      {'id': 'photo', 'name': 'Photo', 'color': Colors.teal},
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: docs.map((doc) => _buildDocUpload(doc)).toList(),
    );
  }

  Widget _buildStep5() {
    return Column(
      children: [
        _buildAccessCard(
          'yes',
          'Enable Mobile Access',
          'Full app features enabled',
          LucideIcons.smartphone,
          AppTheme.emerald500,
        ),
        const SizedBox(height: 12),
        _buildAccessCard(
          'no',
          'No Mobile Access',
          'Web portal only',
          LucideIcons.xCircle,
          AppTheme.rose500,
        ),
      ],
    );
  }

  Widget _buildStep6() {
    return Column(
      children: [
        _buildTextField(
          label: 'Bank Name',
          field: 'bankName',
          icon: LucideIcons.landmark,
          iconColor: AppTheme.blue500,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          label: 'Account Number',
          field: 'accountNo',
          icon: LucideIcons.hash,
          iconColor: AppTheme.violet500,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          label: 'Branch',
          field: 'branch',
          icon: LucideIcons.mapPin,
          iconColor: AppTheme.orange500,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          label: 'IFSC Code',
          field: 'ifscCode',
          icon: LucideIcons.fileText,
          iconColor: AppTheme.emerald500,
        ),
      ],
    );
  }

  Widget _buildStep7() {
    return Column(
      children: [
        _buildTextField(
          label: 'Assign Role',
          field: 'role',
          icon: LucideIcons.briefcase,
          iconColor: AppTheme.rose500,
        ),
        const SizedBox(height: 20),
        const Text('Implementation of multi-select list will be here'),
      ],
    );
  }

  Widget _buildFooter(BuildContext context, double bottomPadding, bool isDark) {
    return Container(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 12,
        bottom: bottomPadding > 0 ? bottomPadding + 8 : 16,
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
          if (_currentStep > 1)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 12),
                child: OutlinedButton(
                  onPressed: _prevStep,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    side: BorderSide(color: AppTheme.borderOf(context)),
                  ),
                  child: const Text('Back'),
                ),
              ),
            ),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: _currentStep == _totalSteps
                  ? () => Navigator.of(context).pop()
                  : _nextStep,
              style: ElevatedButton.styleFrom(
                backgroundColor: _currentStep == _totalSteps
                    ? AppTheme.emerald500
                    : AppTheme.blue500,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                shadowColor:
                    (_currentStep == _totalSteps
                            ? AppTheme.emerald500
                            : AppTheme.blue500)
                        .withAlpha(100),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _currentStep == _totalSteps
                        ? 'Submit Application'
                        : 'Next Step',
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    _currentStep == _totalSteps
                        ? LucideIcons.check
                        : LucideIcons.arrowRight,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Supporting Field Builders
  Widget _buildTextField({
    required String label,
    required String field,
    required IconData icon,
    required Color iconColor,
    String? hint,
    bool required = false,
    int? maxLength,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: iconColor),
            const SizedBox(width: 8),
            Text(
              label.toUpperCase(),
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
                color: AppTheme.textSecondaryOf(context),
              ),
            ),
            if (required) ...[
              const SizedBox(width: 4),
              const Text(
                '*',
                style: TextStyle(color: Colors.red, fontSize: 14),
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: AppTheme.textSecondaryOf(context).withAlpha(100),
              fontSize: 14,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            filled: true,
            fillColor: AppTheme.cardOf(context).withAlpha(100),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppTheme.borderOf(context).withAlpha(60),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppTheme.borderOf(context).withAlpha(60),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppTheme.blue500, width: 1.5),
            ),
          ),
          onChanged: (val) => _formData[field] = val,
        ),
      ],
    );
  }

  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(LucideIcons.phone, size: 14, color: AppTheme.emerald500),
            const SizedBox(width: 8),
            Text(
              'MOBILE NUMBER',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: AppTheme.textSecondaryOf(context),
              ),
            ),
            const SizedBox(width: 4),
            const Text('*', style: TextStyle(color: Colors.red)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: AppTheme.cardOf(context).withAlpha(150),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.borderOf(context).withAlpha(60),
                ),
              ),
              child: const Text(
                '+91',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: '10 digit number',
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  filled: true,
                  fillColor: AppTheme.cardOf(context).withAlpha(100),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppTheme.borderOf(context).withAlpha(60),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGenderSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'GENDER',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: AppTheme.textSecondaryOf(context),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: ['male', 'female', 'others'].map((g) {
            final isSelected = _formData['gender'] == g;
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _formData['gender'] = g),
                child: Container(
                  margin: EdgeInsets.only(right: g == 'others' ? 0 : 8),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.blue500.withAlpha(20)
                        : AppTheme.cardOf(context).withAlpha(100),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.blue500
                          : AppTheme.borderOf(context).withAlpha(60),
                      width: isSelected ? 1.5 : 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      g[0].toUpperCase() + g.substring(1),
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: isSelected
                            ? AppTheme.blue500
                            : AppTheme.textPrimaryOf(context),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPartnerTypeSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTypeCard(
          'freelancer',
          'Freelancer',
          'Individual solo partner',
          LucideIcons.user,
          AppTheme.violet500,
        ),
        const SizedBox(height: 12),
        _buildTypeCard(
          'firm',
          'Firm',
          'Associated with a CP firm',
          LucideIcons.building,
          AppTheme.blue500,
        ),
      ],
    );
  }

  Widget _buildTypeCard(
    String type,
    String title,
    String desc,
    IconData icon,
    Color color,
  ) {
    final isSelected = _formData['partnerType'] == type;
    return GestureDetector(
      onTap: () => setState(() => _formData['partnerType'] = type),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withAlpha(15)
              : AppTheme.cardOf(context).withAlpha(100),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? color
                : AppTheme.borderOf(context).withAlpha(60),
            width: isSelected ? 2 : 1,
          ),
          gradient: isSelected
              ? LinearGradient(
                  colors: [color.withAlpha(5), color.withAlpha(10)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isSelected
                    ? color.withAlpha(20)
                    : AppTheme.borderOf(context).withAlpha(40),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isSelected ? color : AppTheme.textSecondaryOf(context),
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: isSelected
                          ? color
                          : AppTheme.textPrimaryOf(context),
                    ),
                  ),
                  Text(
                    desc,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondaryOf(context),
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(LucideIcons.checkCircle2, color: color, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildAccessCard(
    String val,
    String title,
    String desc,
    IconData icon,
    Color color,
  ) {
    final isSelected = _formData['mobileAccess'] == val;
    return GestureDetector(
      onTap: () => setState(() => _formData['mobileAccess'] = val),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withAlpha(15)
              : AppTheme.cardOf(context).withAlpha(100),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? color
                : AppTheme.borderOf(context).withAlpha(60),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? color : AppTheme.textSecondaryOf(context),
              size: 24,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: isSelected
                          ? color
                          : AppTheme.textPrimaryOf(context),
                    ),
                  ),
                  Text(
                    desc,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondaryOf(context),
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(LucideIcons.checkCircle2, color: color, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDocUpload(Map<String, dynamic> doc) {
    final isUploaded = _uploadedDocs[doc['id']] ?? false;
    final color = doc['color'] as Color;

    return GestureDetector(
      onTap: () => setState(() => _uploadedDocs[doc['id']] = !isUploaded),
      child: Container(
        width: (MediaQuery.of(context).size.width - 52) / 2,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isUploaded
              ? color.withAlpha(15)
              : AppTheme.cardOf(context).withAlpha(100),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isUploaded
                ? color
                : AppTheme.borderOf(context).withAlpha(60),
            style: isUploaded
                ? BorderStyle.solid
                : BorderStyle.none, // Mimic dashed if not uploaded
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withAlpha(20),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(LucideIcons.fileText, size: 16, color: color),
                ),
                if (isUploaded)
                  Icon(LucideIcons.checkCircle2, color: color, size: 16),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              doc['name'],
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              isUploaded ? 'File Ready' : 'Tap to upload',
              style: TextStyle(
                fontSize: 10,
                color: isUploaded ? color : AppTheme.textSecondaryOf(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
