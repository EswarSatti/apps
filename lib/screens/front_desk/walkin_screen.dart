import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../theme/app_theme.dart';

class WalkInScreen extends StatefulWidget {
  const WalkInScreen({super.key});

  @override
  State<WalkInScreen> createState() => _WalkInScreenState();
}

class _WalkInScreenState extends State<WalkInScreen> {
  int _currentStep = 1;
  bool _sameAsResidential = false;

  final Map<String, String> _formData = {
    'firstName': '',
    'lastName': '',
    'mobileNumber': '',
    'email': '',
    'maritalStatus': '',
    'gender': '',
    'dob': '',
    'propertyType': '',
    'budget': '',
    'unitType': '',
    'preferredLocation': '',
    'purchaseTimeframe': '',
    'reasonForBuying': '',
    'residentialAddress': '',
    'pinCode': '',
    'country': '',
    'state': '',
    'city': '',
    'organization': '',
    'profession': '',
    'designation': '',
    'industry': '',
    'monthlyIncome': '',
  };

  final Map<String, TextEditingController> _controllers = {};

  final List<_WalkInStep> _steps = const [
    _WalkInStep(
      id: 1,
      label: 'Personal',
      icon: LucideIcons.user,
      gradient: AppTheme.blueToIndigo,
    ),
    _WalkInStep(
      id: 2,
      label: 'Property',
      icon: LucideIcons.home,
      gradient: AppTheme.violetToPurple,
    ),
    _WalkInStep(
      id: 3,
      label: 'Address',
      icon: LucideIcons.mapPin,
      gradient: AppTheme.emeraldToGreen,
    ),
    _WalkInStep(
      id: 4,
      label: 'Work',
      icon: LucideIcons.briefcase,
      gradient: AppTheme.amberToOrange,
    ),
  ];

  @override
  void initState() {
    super.initState();
    for (final entry in _formData.entries) {
      _controllers[entry.key] = TextEditingController(text: entry.value);
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _setField(String key, String value) {
    setState(() {
      _formData[key] = value;
      _controllers[key]?.text = value;
    });
  }

  void _handleNext() {
    if (_currentStep < _steps.length) {
      setState(() {
        _currentStep++;
      });
    }
  }

  void _handlePrevious() {
    if (_currentStep > 1) {
      setState(() {
        _currentStep--;
      });
    }
  }

  void _handleClear() {
    setState(() {
      _sameAsResidential = false;
      for (final key in _formData.keys) {
        _formData[key] = '';
        _controllers[key]?.clear();
      }
    });
  }

  void _handleSubmit() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Lead registered successfully!'),
        backgroundColor: AppTheme.emerald500,
      ),
    );
  }

  String _formatHeaderDate(DateTime date) {
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    final day = date.day.toString().padLeft(2, '0');
    return '${weekdays[date.weekday - 1]}, $day ${months[date.month - 1]} ${date.year}';
  }

  String _getSectionTitle() {
    return switch (_currentStep) {
      1 => 'Personal Details',
      2 => 'Property Details',
      3 => 'Address Details',
      4 => 'Work Details',
      _ => '',
    };
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(1940),
      lastDate: DateTime(now.year + 1),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(
              context,
            ).colorScheme.copyWith(primary: AppTheme.blue500),
          ),
          child: child!,
        );
      },
    );

    if (selected != null) {
      final day = selected.day.toString().padLeft(2, '0');
      final month = selected.month.toString().padLeft(2, '0');
      _setField('dob', '$day-$month-${selected.year}');
    }
  }

  void _openQrDialog() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final isDark = AppTheme.isDark(dialogContext);
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: AppTheme.cardOf(dialogContext),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Scan QR Code',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.textPrimaryOf(dialogContext),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => Navigator.of(dialogContext).pop(),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF1E293B)
                              : const Color(0xFFF1F5F9),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          LucideIcons.x,
                          size: 16,
                          color: AppTheme.textSecondaryOf(dialogContext),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFF5F3FF), Color(0xFFEEF2FF)],
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Container(
                      width: 130,
                      height: 130,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        LucideIcons.qrCode,
                        size: 84,
                        color: AppTheme.violet500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Scan this QR code to fill the form on your device',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    color: AppTheme.textSecondaryOf(dialogContext),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'https://acrobuild.com/walk-in-form',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10,
                    color: AppTheme.blue500,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF1E293B)
                        : const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.borderOf(dialogContext)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        LucideIcons.download,
                        size: 16,
                        color: AppTheme.textSecondary,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Download QR Code',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimaryOf(dialogContext),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final progress = _currentStep / _steps.length;
    final currentStepData = _steps[_currentStep - 1];
    final isDark = AppTheme.isDark(context);
    final cardColor = AppTheme.cardOf(context);
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: AppTheme.backgroundOf(context),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          /*   physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag, */
          padding: EdgeInsets.only(bottom: bottomPadding > 0 ? bottomPadding + 100 : 100),
          child: Column(
            children: [
              SizedBox(height: isDark ? 2 : 8),
              Container(
                decoration: BoxDecoration(
                  color: cardColor,
                  border: Border(
                    bottom: BorderSide(color: AppTheme.borderOf(context)),
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: AppTheme.blueToIndigo,
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.blue500.withAlpha(70),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: const Icon(
                            LucideIcons.building2,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    'AcroBuild Heights',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: AppTheme.textPrimaryOf(context),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFDBEAFE),
                                      borderRadius: BorderRadius.circular(999),
                                      border: Border.all(
                                        color: const Color(0xFFBFDBFE),
                                      ),
                                    ),
                                    child: const Text(
                                      'Walk-in Registration',
                                      style: TextStyle(
                                        fontSize: 9,
                                        fontWeight: FontWeight.w700,
                                        color: AppTheme.blue600,
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: _openQrDialog,
                                    child: Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFEDE9FE),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: const Color(0xFFDDD6FE),
                                        ),
                                      ),
                                      child: const Icon(
                                        LucideIcons.qrCode,
                                        size: 14,
                                        color: AppTheme.violet500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 6,
                                children: [
                                  const Icon(
                                    LucideIcons.calendar,
                                    size: 12,
                                    color: AppTheme.blue500,
                                  ),
                                  Text(
                                    _formatHeaderDate(now),
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.blue600,
                                    ),
                                  ),
                                  Text(
                                    '•',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppTheme.textSecondaryOf(context),
                                    ),
                                  ),
                                  const Icon(
                                    LucideIcons.clock,
                                    size: 12,
                                    color: AppTheme.emerald500,
                                  ),
                                  const Text(
                                    '~5 mins',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.emerald500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () => Navigator.of(context).maybePop(),
                          borderRadius: BorderRadius.circular(999),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFE4E6),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFFECDD3),
                              ),
                            ),
                            child: const Icon(
                              LucideIcons.x,
                              size: 16,
                              color: AppTheme.rose500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Text(
                          'PROGRESS',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textSecondaryOf(context),
                            letterSpacing: 0.9,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '${(progress * 100).round()}%',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.blue600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: Container(
                        height: 8,
                        width: double.infinity,
                        color: const Color(0xFFDDE3ED),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: AnimatedFractionallySizedBox(
                                duration: const Duration(milliseconds: 450),
                                curve: Curves.easeOut,
                                widthFactor: progress,
                                child: Container(
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                      colors: AppTheme.blueToIndigo,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: _steps.asMap().entries.map((entry) {
                        final index = entry.key;
                        final step = entry.value;
                        final isCompleted = _currentStep > step.id;
                        final isCurrent = _currentStep == step.id;
                        final stepColor = isCompleted
                            ? AppTheme.emerald500
                            : isCurrent
                            ? AppTheme.blue500
                            : AppTheme.borderOf(context);
                        final iconColor = isCompleted || isCurrent
                            ? Colors.white
                            : AppTheme.textSecondaryOf(context);

                        return Row(
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: stepColor,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: isCompleted
                                    ? const Icon(
                                        LucideIcons.check,
                                        size: 16,
                                        color: Colors.white,
                                      )
                                    : Icon(
                                        step.icon,
                                        size: 16,
                                        color: iconColor,
                                      ),
                              ),
                            ),
                            if (index < _steps.length - 1)
                              Container(
                                width: 24,
                                height: 2,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                color: isCompleted
                                    ? AppTheme.emerald500
                                    : AppTheme.borderOf(context),
                              ),
                          ],
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: currentStepData.gradient,
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                currentStepData.icon,
                                size: 16,
                                color: Colors.white.withAlpha(220),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _getSectionTitle(),
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Please fill in the required details to proceed.',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.white.withAlpha(180),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildCurrentStepForm(),
                    const SizedBox(height: 22),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.only(top: 14),
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(color: AppTheme.borderOf(context)),
                        ),
                      ),
                      child: Row(
                        children: [
                          Row(
                            children: [
                              if (_currentStep > 1)
                                _buildSecondaryButton(
                                  icon: LucideIcons.chevronLeft,
                                  label: 'Previous',
                                  textColor: AppTheme.textPrimaryOf(context),
                                  background: isDark
                                      ? const Color(0xFF1E293B)
                                      : const Color(0xFFF1F5F9),
                                  borderColor: AppTheme.borderOf(context),
                                  onTap: _handlePrevious,
                                ),
                              if (_currentStep > 1) const SizedBox(width: 8),
                              _buildSecondaryButton(
                                icon: LucideIcons.x,
                                label: 'Clear',
                                textColor: AppTheme.rose500,
                                background: const Color(0xFFFFF1F2),
                                borderColor: const Color(0xFFFECDD3),
                                onTap: _handleClear,
                              ),
                            ],
                          ),
                          const Spacer(),
                          if (_currentStep < _steps.length)
                            _buildGradientButton(
                              icon: LucideIcons.chevronRight,
                              label: 'Next',
                              gradient: AppTheme.blueToIndigo,
                              shadowColor: AppTheme.blue500,
                              iconFirst: false,
                              onTap: _handleNext,
                            ),
                          if (_currentStep == _steps.length)
                            _buildGradientButton(
                              icon: LucideIcons.checkCircle,
                              label: 'Submit',
                              gradient: AppTheme.emeraldToTeal,
                              shadowColor: AppTheme.emerald500,
                              iconFirst: true,
                              onTap: _handleSubmit,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentStepForm() {
    return Column(
      children: switch (_currentStep) {
        1 => _buildPersonalForm(),
        2 => _buildPropertyForm(),
        3 => _buildAddressForm(),
        _ => _buildWorkForm(),
      },
    );
  }

  List<Widget> _buildPersonalForm() {
    return [
      _buildTextField(
        keyName: 'firstName',
        label: 'First Name',
        icon: LucideIcons.user,
        iconColor: AppTheme.blue500,
        required: true,
        hint: 'e.g., Rajesh',
      ),
      _buildTextField(
        keyName: 'lastName',
        label: 'Last Name',
        icon: LucideIcons.user,
        iconColor: AppTheme.indigo500,
        required: true,
        hint: 'e.g., Kumar',
      ),
      _buildTextField(
        keyName: 'mobileNumber',
        label: 'Mobile Number',
        icon: LucideIcons.phone,
        iconColor: AppTheme.emerald500,
        required: true,
        hint: '98765 43210',
        keyboardType: TextInputType.phone,
      ),
      _buildTextField(
        keyName: 'email',
        label: 'Email Address',
        icon: LucideIcons.mail,
        iconColor: AppTheme.violet500,
        hint: 'rajesh@email.com',
        keyboardType: TextInputType.emailAddress,
      ),
      _buildDropdownField(
        keyName: 'maritalStatus',
        label: 'Marital Status',
        icon: LucideIcons.heart,
        iconColor: AppTheme.rose500,
        hint: 'Choose status',
        items: const ['Single', 'Married', 'Divorced', 'Widowed'],
      ),
      _buildDropdownField(
        keyName: 'gender',
        label: 'Gender',
        icon: LucideIcons.users,
        iconColor: AppTheme.cyan500,
        hint: 'Choose gender',
        items: const ['Male', 'Female', 'Other'],
      ),
      _buildDateField(),
    ];
  }

  List<Widget> _buildPropertyForm() {
    return [
      _buildDropdownField(
        keyName: 'propertyType',
        label: 'Property Type',
        icon: LucideIcons.home,
        iconColor: AppTheme.violet500,
        required: true,
        hint: 'Choose property type',
        items: const ['Apartment', 'Villa', 'Plot', 'Penthouse', 'Row House'],
      ),
      _buildDropdownField(
        keyName: 'budget',
        label: 'Budget',
        icon: LucideIcons.dollarSign,
        iconColor: AppTheme.emerald500,
        required: true,
        hint: 'Select your budget',
        items: const [
          '₹25 - 50 Lakhs',
          '₹50 - 75 Lakhs',
          '₹75 Lakhs - 1 Crore',
          '₹1 - 2 Crore',
          '₹2 Crore+',
        ],
      ),
      _buildDropdownField(
        keyName: 'unitType',
        label: 'Required Unit Type',
        icon: LucideIcons.ruler,
        iconColor: AppTheme.blue500,
        hint: 'Select unit type',
        items: const ['1 BHK', '2 BHK', '3 BHK', '4 BHK', '5 BHK+'],
      ),
      _buildTextField(
        keyName: 'preferredLocation',
        label: 'Preferred Location',
        icon: LucideIcons.mapPin,
        iconColor: AppTheme.rose500,
        hint: 'e.g., Whitefield, Bangalore',
      ),
      _buildDropdownField(
        keyName: 'purchaseTimeframe',
        label: 'Purchase Timeframe',
        icon: LucideIcons.clock,
        iconColor: AppTheme.amber500,
        hint: 'When will you buy?',
        items: const [
          'Within 1 Month',
          'Within 3 Months',
          'Within 6 Months',
          'Within 1 Year',
          'Just Exploring',
        ],
      ),
      _buildDropdownField(
        keyName: 'reasonForBuying',
        label: 'Reason for Buying',
        icon: LucideIcons.shoppingCart,
        iconColor: AppTheme.indigo500,
        hint: 'Why are you buying?',
        items: const [
          'Self Use',
          'Investment',
          'Rental Income',
          'For Parents',
          'Upgrading Home',
        ],
      ),
    ];
  }

  List<Widget> _buildAddressForm() {
    return [
      _buildTextField(
        keyName: 'residentialAddress',
        label: 'Residential Address',
        icon: LucideIcons.home,
        iconColor: AppTheme.emerald500,
        hint: 'e.g., Flat 301, Sunshine Apartments, MG Road',
        maxLines: 4,
      ),
      _buildCheckboxCard(),
      _buildTextField(
        keyName: 'pinCode',
        label: 'Pin Code',
        icon: LucideIcons.map,
        iconColor: AppTheme.blue500,
        required: true,
        hint: 'e.g., 400001',
        keyboardType: TextInputType.number,
      ),
      _buildDropdownField(
        keyName: 'country',
        label: 'Country',
        icon: LucideIcons.globe,
        iconColor: AppTheme.violet500,
        required: true,
        hint: 'Select country',
        items: const ['India', 'USA', 'UK', 'UAE', 'Singapore'],
      ),
      _buildDropdownField(
        keyName: 'state',
        label: 'State',
        icon: LucideIcons.flag,
        iconColor: AppTheme.amber500,
        required: true,
        hint: 'Select state',
        items: const [
          'Karnataka',
          'Maharashtra',
          'Delhi',
          'Telangana',
          'Tamil Nadu',
        ],
      ),
      _buildDropdownField(
        keyName: 'city',
        label: 'City',
        icon: LucideIcons.building,
        iconColor: AppTheme.rose500,
        required: true,
        hint: 'Select city',
        items: const ['Bangalore', 'Mumbai', 'Delhi', 'Hyderabad', 'Chennai'],
      ),
    ];
  }

  List<Widget> _buildWorkForm() {
    return [
      _buildTextField(
        keyName: 'organization',
        label: 'Organization',
        icon: LucideIcons.building2,
        iconColor: AppTheme.orange500,
        hint: 'e.g., Acme Corporation',
      ),
      _buildDropdownField(
        keyName: 'profession',
        label: 'Profession',
        icon: LucideIcons.briefcase,
        iconColor: AppTheme.blue500,
        hint: 'Choose your profession',
        items: const [
          'Salaried Employee',
          'Business Owner',
          'Self Employed',
          'Professional (Doctor/Lawyer)',
          'Retired',
        ],
      ),
      _buildTextField(
        keyName: 'designation',
        label: 'Designation',
        icon: LucideIcons.graduationCap,
        iconColor: AppTheme.violet500,
        hint: 'e.g., Senior Manager',
      ),
      _buildDropdownField(
        keyName: 'industry',
        label: 'Industry',
        icon: LucideIcons.target,
        iconColor: AppTheme.emerald500,
        hint: 'Select your industry',
        items: const [
          'IT / Software',
          'Banking / Finance',
          'Healthcare',
          'Manufacturing',
          'Retail',
          'Education',
          'Real Estate',
        ],
      ),
      _buildDropdownField(
        keyName: 'monthlyIncome',
        label: 'Monthly Income',
        icon: LucideIcons.wallet,
        iconColor: AppTheme.amber500,
        hint: 'Select income range',
        items: const [
          'Below ₹50,000',
          '₹50,000 - 1 Lakh',
          '₹1 - 2 Lakhs',
          '₹2 - 5 Lakhs',
          '₹5 Lakhs+',
        ],
      ),
    ];
  }

  Widget _buildTextField({
    required String keyName,
    required String label,
    required IconData icon,
    required Color iconColor,
    required String hint,
    bool required = false,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    final isDark = AppTheme.isDark(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFieldLabel(
            label: label,
            icon: icon,
            iconColor: iconColor,
            required: required,
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _controllers[keyName],
            onChanged: (value) => _formData[keyName] = value,
            keyboardType: keyboardType,
            maxLines: maxLines,
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.textPrimaryOf(context),
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                color: AppTheme.textSecondaryOf(context).withAlpha(180),
                fontSize: 14,
              ),
              filled: true,
              fillColor: isDark ? const Color(0xFF0B1220) : Colors.white,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14,
                vertical: maxLines > 1 ? 14 : 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppTheme.borderOf(context)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppTheme.borderOf(context)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppTheme.blue500),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField({
    required String keyName,
    required String label,
    required IconData icon,
    required Color iconColor,
    required String hint,
    required List<String> items,
    bool required = false,
  }) {
    final isDark = AppTheme.isDark(context);
    final currentValue = _formData[keyName];
    final hasValidValue = currentValue != null && currentValue.isNotEmpty;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFieldLabel(
            label: label,
            icon: icon,
            iconColor: iconColor,
            required: required,
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: hasValidValue ? currentValue : null,
            icon: Icon(
              LucideIcons.chevronDown,
              size: 16,
              color: AppTheme.textSecondaryOf(context),
            ),
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.textPrimaryOf(context),
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: isDark ? const Color(0xFF0B1220) : Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppTheme.borderOf(context)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppTheme.borderOf(context)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppTheme.blue500),
              ),
            ),
            hint: Text(
              hint,
              style: TextStyle(
                color: AppTheme.textSecondaryOf(context).withAlpha(180),
                fontSize: 14,
              ),
            ),
            onChanged: (value) {
              _setField(keyName, value ?? '');
            },
            items: items
                .map(
                  (item) =>
                      DropdownMenuItem<String>(value: item, child: Text(item)),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildDateField() {
    final isDark = AppTheme.isDark(context);
    final value = _formData['dob'] ?? '';
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFieldLabel(
            label: 'Date of Birth',
            icon: LucideIcons.calendar,
            iconColor: AppTheme.amber500,
          ),
          const SizedBox(height: 8),
          InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: _pickDate,
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF0B1220) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.borderOf(context)),
              ),
              child: Row(
                children: [
                  const Icon(
                    LucideIcons.calendar,
                    size: 16,
                    color: AppTheme.amber500,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    value.isEmpty ? 'dd-mm-yyyy' : value,
                    style: TextStyle(
                      fontSize: 14,
                      color: value.isEmpty
                          ? AppTheme.textSecondaryOf(context).withAlpha(180)
                          : AppTheme.textPrimaryOf(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckboxCard() {
    final isDark = AppTheme.isDark(context);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF102A24) : const Color(0xFFECFDF5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? const Color(0xFF1A5F4E) : const Color(0xFFA7F3D0),
        ),
      ),
      child: Row(
        children: [
          Checkbox(
            value: _sameAsResidential,
            activeColor: AppTheme.emerald500,
            side: BorderSide(color: AppTheme.textSecondaryOf(context)),
            onChanged: (value) {
              setState(() {
                _sameAsResidential = value ?? false;
              });
            },
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Permanent address is same as residential',
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.textPrimaryOf(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFieldLabel({
    required String label,
    required IconData icon,
    required Color iconColor,
    bool required = false,
  }) {
    return Row(
      children: [
        Icon(icon, size: 14, color: iconColor),
        const SizedBox(width: 5),
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppTheme.textSecondaryOf(context),
            letterSpacing: 0.8,
          ),
        ),
        if (required)
          const Text(
            ' *',
            style: TextStyle(
              color: AppTheme.rose500,
              fontWeight: FontWeight.w800,
            ),
          ),
      ],
    );
  }

  Widget _buildSecondaryButton({
    required IconData icon,
    required String label,
    required Color textColor,
    required Color background,
    required Color borderColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: textColor),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGradientButton({
    required IconData icon,
    required String label,
    required List<Color> gradient,
    required Color shadowColor,
    required bool iconFirst,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: gradient),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: shadowColor.withAlpha(70),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (iconFirst) Icon(icon, size: 16, color: Colors.white),
            if (iconFirst) const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
            if (!iconFirst) const SizedBox(width: 6),
            if (!iconFirst) Icon(icon, size: 16, color: Colors.white),
          ],
        ),
      ),
    );
  }
}

class _WalkInStep {
  const _WalkInStep({
    required this.id,
    required this.label,
    required this.icon,
    required this.gradient,
  });

  final int id;
  final String label;
  final IconData icon;
  final List<Color> gradient;
}
