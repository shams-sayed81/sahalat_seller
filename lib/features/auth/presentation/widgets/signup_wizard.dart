import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';

class SignupWizard extends StatefulWidget {
  const SignupWizard({super.key});

  @override
  State<SignupWizard> createState() => _SignupWizardState();
}

class _SignupWizardState extends State<SignupWizard> {
  int _currentStep = 0;
  final PageController _pageController = PageController();

  // Step 1: Store Info Form Data
  final _formKey1 = GlobalKey<FormState>();
  final _storeNameCtrl = TextEditingController();
  final _storeEmailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _customCategoryCtrl = TextEditingController();
  final _storeDescCtrl = TextEditingController(); // Used if "نوع آخر" is selected
  String? _selectedCategory;
  final List<String> _categories = [
    'شركة أعلاف',
    'صيدلية',
    'عيادة بيطرية',
    'عيادة بيطرية متنقلة',
    'طبيب بيطري',
    'شركة معدات',
    'شركة أدوات زراعية',
    'نوع آخر',
  ];

  // Step 2: Address & Location Form Data
  final _formKey2 = GlobalKey<FormState>();
  final _addressCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _districtCtrl = TextEditingController();
  final _coverageInputCtrl = TextEditingController();
  final List<String> _selectedLocations = [];

  // Step 3: Skippable Business Details has no form inputs, just a banner

  // Step 4: Legal Documents
  final _formKey4 = GlobalKey<FormState>();
  final _crNumberCtrl = TextEditingController();
  final _vatNumberCtrl = TextEditingController();
  String? _logoFileName;

  // Step 5: Working Hours
  final List<Map<String, dynamic>> _workingHours = [
    {'day': 'الأحد', 'open': true, 'start': '09:00 AM', 'end': '06:00 PM'},
    {'day': 'الاثنين', 'open': true, 'start': '09:00 AM', 'end': '06:00 PM'},
    {'day': 'الثلاثاء', 'open': true, 'start': '09:00 AM', 'end': '06:00 PM'},
    {'day': 'الأربعاء', 'open': true, 'start': '09:00 AM', 'end': '06:00 PM'},
    {'day': 'الخميس', 'open': true, 'start': '09:00 AM', 'end': '06:00 PM'},
    {'day': 'الجمعة', 'open': false, 'start': '12:00 AM', 'end': '12:00 AM'},
    {'day': 'السبت', 'open': true, 'start': '09:00 AM', 'end': '06:00 PM'},
  ];

  // Step 6: Account Information
  final _formKey6 = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _storeNameCtrl.addListener(_updateButtonState);
    _storeEmailCtrl.addListener(_updateButtonState);
    _phoneCtrl.addListener(_updateButtonState);
    _customCategoryCtrl.addListener(_updateButtonState);
    _storeDescCtrl.addListener(_updateButtonState);
    _addressCtrl.addListener(_updateButtonState);
    _cityCtrl.addListener(_updateButtonState);
    _districtCtrl.addListener(_updateButtonState);
    _crNumberCtrl.addListener(_updateButtonState);
    _vatNumberCtrl.addListener(_updateButtonState);
    _usernameCtrl.addListener(_updateButtonState);
    _passwordCtrl.addListener(_updateButtonState);
    _confirmPasswordCtrl.addListener(_updateButtonState);
  }

  void _updateButtonState() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _storeNameCtrl.removeListener(_updateButtonState);
    _storeEmailCtrl.removeListener(_updateButtonState);
    _phoneCtrl.removeListener(_updateButtonState);
    _customCategoryCtrl.removeListener(_updateButtonState);
    _storeDescCtrl.removeListener(_updateButtonState);
    _addressCtrl.removeListener(_updateButtonState);
    _cityCtrl.removeListener(_updateButtonState);
    _districtCtrl.removeListener(_updateButtonState);
    _crNumberCtrl.removeListener(_updateButtonState);
    _vatNumberCtrl.removeListener(_updateButtonState);
    _usernameCtrl.removeListener(_updateButtonState);
    _passwordCtrl.removeListener(_updateButtonState);
    _confirmPasswordCtrl.removeListener(_updateButtonState);

    _pageController.dispose();
    _storeNameCtrl.dispose();
    _storeEmailCtrl.dispose();
    _phoneCtrl.dispose();
    _customCategoryCtrl.dispose();
    _storeDescCtrl.dispose();
    _addressCtrl.dispose();
    _cityCtrl.dispose();
    _districtCtrl.dispose();
    _coverageInputCtrl.dispose();
    _crNumberCtrl.dispose();
    _vatNumberCtrl.dispose();
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_validateCurrentStep()) {
      if (_currentStep < 5) {
        setState(() {
          _currentStep++;
        });
        _pageController.animateToPage(
          _currentStep,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  bool _validateCurrentStep() {
    switch (_currentStep) {
      case 0:
        if (_formKey1.currentState?.validate() ?? false) {
          if (_selectedCategory == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('يرجى اختيار نوع النشاط التجاري')),
            );
            return false;
          }
          return true;
        }
        return false;
      case 1:
        return _formKey2.currentState?.validate() ?? false;
      case 2:
        return true; // Step 3 skippable
      case 3:
        return _formKey4.currentState?.validate() ?? false;
      case 4:
        return true; // Step 5 working hours has toggle switches, always valid
      default:
        return true;
    }
  }

  void _submitData() {
    if (_formKey6.currentState?.validate() ?? false) {
      if (_passwordCtrl.text != _confirmPasswordCtrl.text) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('كلمة المرور وتأكيدها غير متطابقتين')),
        );
        return;
      }

      final cat = _selectedCategory == 'نوع آخر' ? _customCategoryCtrl.text.trim() : _selectedCategory;
      final sellerData = {
        'storeName': _storeNameCtrl.text.trim(),
        'category': cat,
        'description': _selectedCategory == 'نوع آخر' ? _storeDescCtrl.text.trim() : 'متجر مسجل في منصة سهالات',
        'email': _storeEmailCtrl.text.trim(),
        'phone': _phoneCtrl.text.trim(),
        'address': _addressCtrl.text.trim(),
        'city': _cityCtrl.text.trim(),
        'district': _districtCtrl.text.trim(),
        'coverage': _selectedLocations,
        'crNumber': _crNumberCtrl.text.trim(),
        'vatNumber': _vatNumberCtrl.text.trim(),
        'logoFile': _logoFileName ?? '',
        'workingHours': _workingHours,
        'username': _usernameCtrl.text.trim(),
      };

      context.read<AuthCubit>().registerSeller(sellerData);
    }
  }

  Future<void> _selectTime(BuildContext context, int index, bool isStart) async {
    final Map<String, dynamic> dayData = _workingHours[index];
    if (!dayData['open']) return;

    final initialTimeStr = isStart ? dayData['start'] as String : dayData['end'] as String;
    TimeOfDay initialTime = const TimeOfDay(hour: 9, minute: 0);
    try {
      final parts = initialTimeStr.split(' ');
      final hm = parts[0].split(':');
      int hour = int.parse(hm[0]);
      int minute = int.parse(hm[1]);
      if (parts[1].toUpperCase() == 'PM' && hour != 12) {
        hour += 12;
      } else if (parts[1].toUpperCase() == 'AM' && hour == 12) {
        hour = 0;
      }
      initialTime = TimeOfDay(hour: hour, minute: minute);
    } catch (_) {}

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final formattedTime = _formatTimeOfDay(picked);
      setState(() {
        if (isStart) {
          _workingHours[index]['start'] = formattedTime;
        } else {
          _workingHours[index]['end'] = formattedTime;
        }
      });
    }
  }

  String _formatTimeOfDay(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '${hour.toString().padLeft(2, '0')}:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildProgressIndicator(),
        AppSpacing.v24,
        Expanded(
          child: PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _buildStep1StoreInfo(),
              _buildStep2Location(),
              _buildStep3Details(),
              _buildStep4Verification(),
              _buildStep5WorkingHours(),
              _buildStep6AccountInfo(),
            ],
          ),
        ),
        AppSpacing.v16,
        _buildNavigationButtons(),
      ],
    );
  }

  Widget _buildProgressIndicator() {
    final stepsTitles = [
      'معلومات المتجر',
      'العنوان والموقع',
      'تفاصيل النشاط',
      'الوثائق القانونية',
      'ساعات العمل',
      'معلومات الحساب',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'الخطوة ${_currentStep + 1} من 6',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black54,
                fontSize: 14, // Bumped from 12
                fontFamily: 'Cairo',
              ),
            ),
            Text(
              stepsTitles[_currentStep],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                fontSize: 14, // Bumped from 12
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
        AppSpacing.v8,
        LinearProgressIndicator(
          value: (_currentStep + 1) / 6,
          backgroundColor: Colors.grey[200],
          color: AppColors.primary,
          minHeight: 4,
          borderRadius: BorderRadius.circular(2),
        ),
      ],
    );
  }

  Widget _buildStepHeader(IconData icon, String title) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: AppColors.accent.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(icon, color: AppColors.accent, size: 20),
        ),
        AppSpacing.h12,
        Text(
          title,
          style: const TextStyle(
            fontSize: 17, // Bumped from 15
            fontWeight: FontWeight.bold,
            fontFamily: 'Cairo',
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  bool _checkIfCurrentStepIsValid() {
    switch (_currentStep) {
      case 0:
        final nameOk = _storeNameCtrl.text.trim().isNotEmpty;
        final email = _storeEmailCtrl.text.trim();
        final emailOk = email.isNotEmpty && RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
        final phoneOk = _phoneCtrl.text.trim().length >= 9;
        final categoryOk = _selectedCategory != null;
        if (!nameOk || !emailOk || !phoneOk || !categoryOk) return false;
        if (_selectedCategory == 'نوع آخر') {
          final customOk = _customCategoryCtrl.text.trim().isNotEmpty;
          final descOk = _storeDescCtrl.text.trim().isNotEmpty;
          if (!customOk || !descOk) return false;
        }
        return true;
      case 1:
        final addressOk = _addressCtrl.text.trim().isNotEmpty;
        final cityOk = _cityCtrl.text.trim().isNotEmpty;
        final districtOk = _districtCtrl.text.trim().isNotEmpty;
        return addressOk && cityOk && districtOk;
      case 2:
        return true; // Step 3 is skippable
      case 3:
        final crOk = _crNumberCtrl.text.trim().length >= 10;
        final vatOk = _vatNumberCtrl.text.trim().length >= 15;
        return crOk && vatOk;
      case 4:
        return true; // Step 5 working hours has switches, always valid
      case 5:
        final userOk = _usernameCtrl.text.trim().isNotEmpty;
        final pass = _passwordCtrl.text;
        final confirm = _confirmPasswordCtrl.text;
        final passOk = pass.length >= 8;
        final confirmOk = confirm.length >= 8 && pass == confirm;
        return userOk && passOk && confirmOk;
      default:
        return false;
    }
  }

  Widget _buildNavigationButtons() {
    final isFirstStep = _currentStep == 0;
    final isLastStep = _currentStep == 5;
    final isStepValid = _checkIfCurrentStepIsValid();

    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: isFirstStep ? null : _prevStep,
            style: OutlinedButton.styleFrom(
              foregroundColor: isFirstStep ? Colors.grey[300] : AppColors.primary,
              side: BorderSide(
                color: isFirstStep ? Colors.grey[200]! : AppColors.border,
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'السابق',
                  style: TextStyle(
                    color: isFirstStep ? Colors.grey[400] : AppColors.textPrimary,
                    fontFamily: 'Cairo',
                    fontSize: 16, // Bumped from 14
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 16,
                  color: isFirstStep ? Colors.grey[400] : AppColors.textPrimary,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: ElevatedButton(
            onPressed: isStepValid ? (isLastStep ? _submitData : _nextStep) : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              disabledBackgroundColor: Colors.grey[300],
              disabledForegroundColor: Colors.grey[500],
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  isLastStep ? 'إنشاء الحساب' : 'التالي',
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 16), // Bumped from 14
                ),
                const SizedBox(width: 8),
                Icon(
                  isLastStep ? Icons.check_circle_outline_rounded : Icons.arrow_back_rounded,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Step 1 UI: Store Info
  Widget _buildStep1StoreInfo() {
    final showOtherFields = _selectedCategory == 'نوع آخر';
    return Form(
      key: _formKey1,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildStepHeader(Icons.storefront_rounded, 'معلومات المتجر الأساسية'),
            AppSpacing.v16,
            CustomTextField(
              controller: _storeNameCtrl,
              labelText: '* اسم المتجر',
              hintText: 'صيدلية الرعاية البيطرية',
              validator: (v) => AppValidators.validateRequired(v, 'اسم المتجر'),
            ),
            AppSpacing.v16,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '* نوع النشاط التجاري',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                AppSpacing.v8,
                DropdownButtonFormField<String>(
                  initialValue: _selectedCategory,
                  hint: const Text('اختر نوع النشاط'),
                  items: _categories
                      .map((cat) => DropdownMenuItem(
                            value: cat,
                            child: Text(cat),
                          ))
                      .toList(),
                  onChanged: (val) {
                    setState(() {
                      _selectedCategory = val;
                    });
                  },
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: AppColors.surface,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                  style: Theme.of(context).textTheme.bodyLarge,
                  dropdownColor: AppColors.background,
                ),
              ],
            ),
            if (showOtherFields) ...[
              AppSpacing.v16,
              CustomTextField(
                controller: _customCategoryCtrl,
                labelText: '* حدد نوع نشاطك التجاري',
                hintText: 'مثال: مزرعة دواجن',
                validator: (v) => AppValidators.validateRequired(v, 'نوع النشاط'),
              ),
              AppSpacing.v16,
              CustomTextField(
                controller: _storeDescCtrl,
                labelText: '* صف المنتجات أو الخدمات التي تقدمها',
                hintText: '...وصف تفصيلي للمنتجات والخدمات',
                maxLines: 3,
                validator: (v) => AppValidators.validateRequired(v, 'وصف المنتجات والخدمات'),
              ),
            ],
            AppSpacing.v16,
            CustomTextField(
              controller: _storeEmailCtrl,
              labelText: '* البريد الإلكتروني',
              hintText: 'info@store.sa',
              keyboardType: TextInputType.emailAddress,
              validator: AppValidators.validateEmail,
            ),
            AppSpacing.v16,
            CustomTextField(
              controller: _phoneCtrl,
              labelText: '* رقم الجوال',
              hintText: '+966501234567',
              keyboardType: TextInputType.phone,
              validator: (v) {
                final err = AppValidators.validateRequired(v, 'رقم الجوال');
                if (err != null) return err;
                if (v!.length < 9) {
                  return 'رقم الجوال يجب أن يتكون من 9 أرقام على الأقل';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  // Step 2 UI: Address and Location
  Widget _buildStep2Location() {
    return Form(
      key: _formKey2,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildStepHeader(Icons.location_on_rounded, 'العنوان والموقع'),
            AppSpacing.v16,
            CustomTextField(
              controller: _addressCtrl,
              labelText: '* العنوان الكامل',
              hintText: 'شارع الملك فهد، حي الروضة',
              validator: (v) => AppValidators.validateRequired(v, 'العنوان الكامل'),
            ),
            AppSpacing.v16,
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: _cityCtrl,
                    labelText: '* المدينة',
                    hintText: 'الرياض',
                    validator: (v) => AppValidators.validateRequired(v, 'المدينة'),
                  ),
                ),
                AppSpacing.h12,
                Expanded(
                  child: CustomTextField(
                    controller: _districtCtrl,
                    labelText: '* الحي',
                    hintText: 'الروضة',
                    validator: (v) => AppValidators.validateRequired(v, 'الحي'),
                  ),
                ),
              ],
            ),
            AppSpacing.v16,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'مناطق التغطية (اختياري)',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    fontFamily: 'Cairo',
                  ),
                ),
                AppSpacing.v8,
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _coverageInputCtrl,
                        decoration: const InputDecoration(
                          hintText: 'اسم المنطقة',
                        ),
                      ),
                    ),
                    AppSpacing.h12,
                    ElevatedButton(
                      onPressed: () {
                        final val = _coverageInputCtrl.text.trim();
                        if (val.isNotEmpty && !_selectedLocations.contains(val)) {
                          setState(() {
                            _selectedLocations.add(val);
                            _coverageInputCtrl.clear();
                          });
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                      child: const Text('إضافة', style: TextStyle(fontFamily: 'Cairo')),
                    ),
                  ],
                ),
                if (_selectedLocations.isNotEmpty) ...[
                  AppSpacing.v12,
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _selectedLocations.map((loc) {
                      return Chip(
                        label: Text(
                          loc,
                          style: const TextStyle(fontFamily: 'Cairo', fontSize: 11),
                        ),
                        deleteIcon: const Icon(Icons.close, size: 14),
                        onDeleted: () {
                          setState(() {
                            _selectedLocations.remove(loc);
                          });
                        },
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: const BorderSide(color: AppColors.border),
                        ),
                        backgroundColor: AppColors.surface,
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Step 3 UI: Skippable details banner
  Widget _buildStep3Details() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildStepHeader(Icons.storefront_rounded, 'تفاصيل خاصة بنوع النشاط التجاري'),
          AppSpacing.v24,
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              border: Border.all(color: const Color(0xFFE2E8F0)),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.info_outline_rounded,
                  color: AppColors.accent,
                  size: 20,
                ),
                AppSpacing.h12,
                Expanded(
                  child: Text(
                    'يمكنك تخطي هذه الخطوة، سيتم توفير جميع الميزات لحسابك.',
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 13,
                      height: 1.5,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Step 4 UI: Legal Documents (aligning with Screenshot 1)
  Widget _buildStep4Verification() {
    return Form(
      key: _formKey4,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildStepHeader(Icons.text_snippet_outlined, 'الوثائق القانونية'),
            AppSpacing.v16,
            CustomTextField(
              controller: _crNumberCtrl,
              labelText: '* رقم السجل التجاري',
              hintText: '1234567890',
              keyboardType: TextInputType.number,
              validator: (v) {
                final err = AppValidators.validateRequired(v, 'رقم السجل التجاري');
                if (err != null) return err;
                if (v!.length < 10) return 'يجب أن يتكون السجل التجاري من 10 أرقام';
                return null;
              },
            ),
            AppSpacing.v16,
            CustomTextField(
              controller: _vatNumberCtrl,
              labelText: '* رقم شهادة ضريبة القيمة المضافة',
              hintText: '300012345678900',
              keyboardType: TextInputType.number,
              validator: (v) {
                final err = AppValidators.validateRequired(v, 'الرقم الضريبي');
                if (err != null) return err;
                if (v!.length < 15) return 'يجب أن يتكون الرقم الضريبي من 15 خانة';
                return null;
              },
            ),
            AppSpacing.v16,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'رفع شعار المتجر (اختياري)',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    fontFamily: 'Cairo',
                  ),
                ),
                AppSpacing.v8,
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text('Choose File', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                      AppSpacing.h12,
                      Expanded(
                        child: Text(
                          _logoFileName ?? 'No file chosen',
                          style: const TextStyle(fontSize: 12, color: Colors.black54),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (_logoFileName == null)
                        TextButton(
                          onPressed: () {
                            setState(() {
                              _logoFileName = 'logo_sahalat.png';
                            });
                          },
                          child: const Text('إرفاق شعار', style: TextStyle(fontFamily: 'Cairo', fontSize: 11)),
                        ),
                    ],
                  ),
                ),
                AppSpacing.v4,
                Text(
                  'حجم الصورة الموصى به: 512×512 بكسل، بصيغة JPG أو PNG',
                  style: TextStyle(fontSize: 11, color: Colors.grey[500], fontFamily: 'Cairo'),
                ),
              ],
            ),
            AppSpacing.v24,
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFFE2E8F0)),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.info_outline_rounded,
                    color: AppColors.accent,
                    size: 18,
                  ),
                  AppSpacing.h12,
                  Expanded(
                    child: Text(
                      'سيتم مراجعة الوثائق القانونية من قبل فريق سهالات قبل تفعيل حسابك.',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                        height: 1.5,
                        fontFamily: 'Cairo',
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

  // Step 5 UI: Working Hours weekly scheduler (aligning with Screenshot 2)
  Widget _buildStep5WorkingHours() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildStepHeader(Icons.access_time_rounded, 'ساعات العمل الأسبوعية'),
          AppSpacing.v16,
          ...List.generate(_workingHours.length, (index) {
            final dayData = _workingHours[index];
            final isOpen = dayData['open'] as bool;
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      dayData['day'] as String,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        color: isOpen ? AppColors.textPrimary : Colors.grey[400],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: Opacity(
                      opacity: isOpen ? 1.0 : 0.5,
                      child: Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () => _selectTime(context, index, true),
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: const Color(0xFFE2E8F0)),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Icon(Icons.access_time, size: 14, color: AppColors.textSecondary),
                                    Text(
                                      dayData['start'] as String,
                                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold), // Bumped from 12
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 6),
                            child: Text('إلى', style: TextStyle(fontFamily: 'Cairo', fontSize: 13)), // Bumped from 11
                          ),
                          Expanded(
                            child: InkWell(
                              onTap: () => _selectTime(context, index, false),
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: const Color(0xFFE2E8F0)),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Icon(Icons.access_time, size: 14, color: AppColors.textSecondary),
                                    Text(
                                      dayData['end'] as String,
                                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold), // Bumped from 12
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        isOpen ? 'مفتوح' : 'مغلق',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 13, // Bumped from 11
                          fontWeight: FontWeight.bold,
                          color: isOpen ? AppColors.textPrimary : Colors.grey[400],
                        ),
                      ),
                      const SizedBox(width: 4),
                      Switch(
                        value: isOpen,
                        activeThumbColor: Colors.black,
                        activeTrackColor: Colors.black12,
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: Colors.grey[200],
                        onChanged: (val) {
                          setState(() {
                            _workingHours[index]['open'] = val;
                            if (!val) {
                              _workingHours[index]['start'] = '12:00 AM';
                              _workingHours[index]['end'] = '12:00 AM';
                            } else {
                              _workingHours[index]['start'] = '09:00 AM';
                              _workingHours[index]['end'] = '06:00 PM';
                            }
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // Step 6 UI: Account Info inputs & agreement checklist (aligning with Screenshot 3)
  Widget _buildStep6AccountInfo() {
    return Form(
      key: _formKey6,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildStepHeader(Icons.person_outline_rounded, 'معلومات الحساب'),
            AppSpacing.v16,
            CustomTextField(
              controller: _usernameCtrl,
              labelText: '* اسم المستخدم (المدير العام)',
              hintText: 'أحمد محمد',
              validator: (v) => AppValidators.validateRequired(v, 'اسم المستخدم'),
            ),
            AppSpacing.v16,
            CustomTextField(
              controller: _passwordCtrl,
              labelText: '* كلمة المرور',
              hintText: '••••••••',
              obscureText: true,
              validator: (v) {
                final err = AppValidators.validateRequired(v, 'كلمة المرور');
                if (err != null) return err;
                if (v!.length < 8) return 'يجب أن تتكون كلمة المرور من 8 أحرف على الأقل';
                return null;
              },
            ),
            AppSpacing.v4,
            Text(
              'يجب أن تكون 8 أحرف على الأقل',
              style: TextStyle(fontSize: 13, color: Colors.grey[500], fontFamily: 'Cairo'), // Bumped from 11
            ),
            AppSpacing.v16,
            CustomTextField(
              controller: _confirmPasswordCtrl,
              labelText: '* تأكيد كلمة المرور',
              hintText: '••••••••',
              obscureText: true,
              validator: (v) => AppValidators.validateRequired(v, 'تأكيد كلمة المرور'),
            ),
            AppSpacing.v24,
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFFE2E8F0)),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 20,
                  ),
                  AppSpacing.h12,
                  Expanded(
                    child: Text(
                      'بإنشاء الحساب، أنت توافق على شروط وأحكام منصة سهالات.',
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 14, // Bumped from 12
                        fontFamily: 'Cairo',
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
