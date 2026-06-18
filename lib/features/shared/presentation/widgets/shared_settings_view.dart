import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/settings/models/settings_models.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_state.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_settings_cubit.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_settings_state.dart';

class SharedSettingsView extends StatefulWidget {
  final String title;
  final String subtitle;
  final List<String> allowedTabs;
  final String storeNameLabel;
  final String businessTypeLabel;
  final String licenseLabel;
  final bool hasPharmacistFields;

  const SharedSettingsView({
    super.key,
    this.title = 'إعدادات المتجر',
    this.subtitle = 'إدارة معلومات وإعدادات متجرك',
    this.allowedTabs = const ['profile', 'activity', 'hours', 'coverage', 'payment', 'notifications', 'account'],
    this.storeNameLabel = 'اسم المتجر / المنشأة',
    this.businessTypeLabel = 'نوع النشاط التجاري',
    this.licenseLabel = 'رقم ترخيص المنشأة',
    this.hasPharmacistFields = false,
  });

  @override
  State<SharedSettingsView> createState() => _SharedSettingsViewState();
}

class _SharedSettingsViewState extends State<SharedSettingsView> {
  final _storeNameCtrl = TextEditingController();
  final _businessTypeCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _districtCtrl = TextEditingController();

  final _sfdaCtrl = TextEditingController();
  final _pharmacistNameCtrl = TextEditingController();
  final _pharmacistLicCtrl = TextEditingController();
  final _commercialRegCtrl = TextEditingController();
  final _vatCtrl = TextEditingController();
  final _newAreaCtrl = TextEditingController();

  final _oldPasswordCtrl = TextEditingController(text: '********');
  final _newPasswordCtrl = TextEditingController(text: '********');
  final _confirmPasswordCtrl = TextEditingController(text: '********');

  bool _notifyNewOrders = true;
  bool _autoAcceptOrders = false;
  bool _notifyLowStock = true;
  bool _notifyWeeklyReports = true;
  bool _notifyExpiry = true;
  bool _twoFactorEnabled = false;

  @override
  void dispose() {
    final controllers = [
      _storeNameCtrl,
      _businessTypeCtrl,
      _emailCtrl,
      _phoneCtrl,
      _addressCtrl,
      _cityCtrl,
      _districtCtrl,
      _sfdaCtrl,
      _pharmacistNameCtrl,
      _pharmacistLicCtrl,
      _commercialRegCtrl,
      _vatCtrl,
      _newAreaCtrl,
      _oldPasswordCtrl,
      _newPasswordCtrl,
      _confirmPasswordCtrl,
    ];
    for (final controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _initFields(StoreSettings settings) {
    if (_storeNameCtrl.text.isEmpty) {
      _storeNameCtrl.text = settings.storeName;
      _businessTypeCtrl.text = settings.businessType;
      _emailCtrl.text = settings.email;
      _phoneCtrl.text = settings.phone;
      _addressCtrl.text = settings.address;
      _cityCtrl.text = settings.city;
      _districtCtrl.text = settings.district;
      _sfdaCtrl.text = settings.sfdaLicense;
      _pharmacistNameCtrl.text = settings.pharmacistName;
      _pharmacistLicCtrl.text = settings.pharmacistLicense;
      _commercialRegCtrl.text = settings.commercialRegNo;
      _vatCtrl.text = settings.vatNumber;
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthCubit>().state;
    final userRole = authState is Authenticated ? authState.user.role : 'user';
    final isManager = userRole == 'admin' || userRole == 'seller';

    return BlocBuilder<SharedSettingsCubit, SharedSettingsState>(
      builder: (context, state) {
        _initFields(state.settings);

        return Directionality(
          textDirection: TextDirection.rtl,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 22),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.subtitle,
                  style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.grey[600]),
                ),
                const SizedBox(height: 20),
                _buildTabsBar(context, state.activeTab),
                const SizedBox(height: 20),
                if (!isManager)
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF3C7),
                      border: Border.all(color: const Color(0xFFF59E0B)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.info_outline_rounded, color: Color(0xFFF59E0B), size: 20),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'وضع عرض فقط - لا تملك صلاحيات تعديل الإعدادات',
                            style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Color(0xFF92400E), fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                if (state.savedSuccess)
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFECFDF5),
                      border: Border.all(color: const Color(0xFF10B981)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.check_circle_rounded, color: Color(0xFF10B981), size: 20),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'تم حفظ التغييرات بنجاح!',
                            style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Color(0xFF065F46), fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: _buildActiveTabContent(context, state, isManager),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTabsBar(BuildContext context, String activeTab) {
    final allTabs = [
      {'id': 'profile', 'label': 'الملف الشخصي'},
      {'id': 'activity', 'label': 'معلومات النشاط'},
      {'id': 'hours', 'label': 'ساعات العمل'},
      {'id': 'coverage', 'label': 'نطاق التغطية'},
      {'id': 'payment', 'label': 'طرق الدفع'},
      {'id': 'notifications', 'label': 'الإشعارات'},
      {'id': 'account', 'label': 'الحساب'},
    ];

    final filteredTabs = allTabs.where((t) => widget.allowedTabs.contains(t['id'])).toList();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.all(4),
        child: Row(
          children: filteredTabs.map((tab) {
            final isSelected = activeTab == tab['id'];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: InkWell(
                onTap: () => context.read<SharedSettingsCubit>().setTab(tab['id']!),
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: isSelected
                        ? [const BoxShadow(color: Color(0x0D000000), blurRadius: 4, offset: Offset(0, 2))]
                        : null,
                  ),
                  child: Text(
                    tab['label']!,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 13,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? Colors.black : Colors.black54,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildActiveTabContent(BuildContext context, SharedSettingsState state, bool isManager) {
    switch (state.activeTab) {
      case 'profile':
        return _buildProfileTab(context, state, isManager);
      case 'activity':
        return _buildActivityTab(context, state, isManager);
      case 'hours':
        return _buildHoursTab(context, state, isManager);
      case 'coverage':
        return _buildCoverageTab(context, state, isManager);
      case 'payment':
        return _buildPaymentTab(context, state, isManager);
      case 'notifications':
        return _buildNotificationsTab(context, state, isManager);
      case 'account':
        return _buildAccountTab(context, state, isManager);
      default:
        return const SizedBox.shrink();
    }
  }

  // 1. Profile Tab
  Widget _buildProfileTab(BuildContext context, SharedSettingsState state, bool isManager) {
    return Container(
      key: const ValueKey('profile_tab'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.store_rounded, color: Colors.black87),
              SizedBox(width: 8),
              Text(
                'البيانات الأساسية للمنشأة',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _field(widget.storeNameLabel, _storeNameCtrl, enabled: isManager),
          const SizedBox(height: 12),
          _field(widget.businessTypeLabel, _businessTypeCtrl, enabled: false),
          const SizedBox(height: 12),
          _field('البريد الإلكتروني', _emailCtrl, keyboardType: TextInputType.emailAddress, enabled: isManager),
          const SizedBox(height: 12),
          _field('رقم الهاتف', _phoneCtrl, keyboardType: TextInputType.phone, enabled: isManager),
          const SizedBox(height: 12),
          _field('العنوان', _addressCtrl, enabled: isManager),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _field('المدينة', _cityCtrl, enabled: isManager)),
              const SizedBox(width: 12),
              Expanded(child: _field('الحي', _districtCtrl, enabled: isManager)),
            ],
          ),
          const SizedBox(height: 20),
          if (isManager)
            _saveButton(context, state.isSaving, () {
              context.read<SharedSettingsCubit>().updateProfile(
                    storeName: _storeNameCtrl.text,
                    email: _emailCtrl.text,
                    phone: _phoneCtrl.text,
                    address: _addressCtrl.text,
                    city: _cityCtrl.text,
                    district: _districtCtrl.text,
                  );
              context.read<SharedSettingsCubit>().saveChanges();
            }),
        ],
      ),
    );
  }

  // 2. Activity Tab
  Widget _buildActivityTab(BuildContext context, SharedSettingsState state, bool isManager) {
    return Container(
      key: const ValueKey('activity_tab'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.description_rounded, color: Colors.black87),
              SizedBox(width: 8),
              Text(
                'التراخيص والمستندات الرسمية',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _field(widget.licenseLabel, _sfdaCtrl, enabled: isManager),
          if (widget.hasPharmacistFields) ...[
            const SizedBox(height: 12),
            _field('اسم الصيدلي المسؤول', _pharmacistNameCtrl, enabled: isManager),
            const SizedBox(height: 12),
            _field('رقم ترخيص ممارسة الصيدلي', _pharmacistLicCtrl, enabled: isManager),
          ],
          const SizedBox(height: 12),
          _field('رقم السجل التجاري', _commercialRegCtrl, enabled: isManager),
          const SizedBox(height: 12),
          _field('رقم شهادة ضريبة القيمة المضافة', _vatCtrl, enabled: isManager),
          const SizedBox(height: 20),
          if (isManager)
            _saveButton(context, state.isSaving, () {
              context.read<SharedSettingsCubit>().updateBusinessInfo(
                    sfdaLicense: _sfdaCtrl.text,
                    pharmacistName: _pharmacistNameCtrl.text,
                    pharmacistLicense: _pharmacistLicCtrl.text,
                    commercialRegNo: _commercialRegCtrl.text,
                    vatNumber: _vatCtrl.text,
                  );
              context.read<SharedSettingsCubit>().saveChanges();
            }),
        ],
      ),
    );
  }

  // 3. Hours Tab
  Widget _buildHoursTab(BuildContext context, SharedSettingsState state, bool isManager) {
    return Container(
      key: const ValueKey('hours_tab'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.access_time_filled_rounded, color: Colors.black87),
              SizedBox(width: 8),
              Text(
                'ساعات العمل الأسبوعية',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.settings.workingHours.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, idx) {
              final h = state.settings.workingHours[idx];
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 80,
                      child: Text(
                        h.day,
                        style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(child: _timeSelector(context, h.openTime, isManager && h.isOpen, (t) {
                            context.read<SharedSettingsCubit>().updateWorkingHours(idx, h.copyWith(openTime: t));
                          })),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text('إلى', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.black54)),
                          ),
                          Expanded(child: _timeSelector(context, h.closeTime, isManager && h.isOpen, (t) {
                            context.read<SharedSettingsCubit>().updateWorkingHours(idx, h.copyWith(closeTime: t));
                          })),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Row(
                      children: [
                        Switch.adaptive(
                          value: h.isOpen,
                          activeThumbColor: Colors.black,
                          onChanged: isManager ? (val) {
                            context.read<SharedSettingsCubit>().updateWorkingHours(idx, h.copyWith(isOpen: val));
                          } : null,
                        ),
                        Text(
                          h.isOpen ? 'مفتوح' : 'مغلق',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: h.isOpen ? const Color(0xFF10B981) : Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          if (isManager)
            _saveButton(context, state.isSaving, () {
              context.read<SharedSettingsCubit>().saveChanges();
            }),
        ],
      ),
    );
  }

  Widget _timeSelector(BuildContext context, String value, bool enabled, void Function(String) onPicked) {
    return InkWell(
      onTap: enabled ? () async {
        final initialTime = _parseTimeString(value);
        final picked = await showTimePicker(
          context: context,
          initialTime: initialTime,
        );
        if (picked != null) {
          onPicked(_formatTimeOfDay(picked));
        }
      } : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(value, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12)),
            const Icon(Icons.access_time_rounded, size: 14, color: Colors.black45),
          ],
        ),
      ),
    );
  }

  TimeOfDay _parseTimeString(String timeStr) {
    try {
      final parts = timeStr.split(' ');
      final hm = parts[0].split(':');
      int hour = int.parse(hm[0]);
      int minute = int.parse(hm[1]);
      final period = parts[1].toUpperCase();

      if (period == 'PM' && hour != 12) hour += 12;
      if (period == 'AM' && hour == 12) hour = 0;

      return TimeOfDay(hour: hour, minute: minute);
    } catch (_) {
      return const TimeOfDay(hour: 8, minute: 0);
    }
  }

  String _formatTimeOfDay(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    final minuteStr = time.minute.toString().padLeft(2, '0');
    return '${hour.toString().padLeft(2, '0')}:$minuteStr $period';
  }

  // 4. Coverage Tab
  Widget _buildCoverageTab(BuildContext context, SharedSettingsState state, bool isManager) {
    return Container(
      key: const ValueKey('coverage_tab'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.map_rounded, color: Colors.black87),
              SizedBox(width: 8),
              Text(
                'مناطق التوصيل والتغطية',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: state.settings.coverageAreas.map((area) => Chip(
                  label: Text(area, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                  backgroundColor: const Color(0xFFF1F5F9),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  deleteIcon: const Icon(Icons.close, size: 14),
                  onDeleted: isManager ? () {
                    context.read<SharedSettingsCubit>().removeCoverageArea(area);
                  } : null,
                )).toList(),
          ),
          const SizedBox(height: 16),
          if (isManager) ...[
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _newAreaCtrl,
                    style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'أضف منطقة جديدة',
                      hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13, fontFamily: 'Cairo'),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Colors.black)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {
                    final text = _newAreaCtrl.text.trim();
                    if (text.isNotEmpty) {
                      context.read<SharedSettingsCubit>().addCoverageArea(text);
                      _newAreaCtrl.clear();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('إضافة', style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
          if (isManager)
            _saveButton(context, state.isSaving, () {
              context.read<SharedSettingsCubit>().saveChanges();
            }),
        ],
      ),
    );
  }

  // 5. Payment Tab
  Widget _buildPaymentTab(BuildContext context, SharedSettingsState state, bool isManager) {
    return Column(
      key: const ValueKey('payment_tab'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.payment_rounded, color: Colors.black87),
                  SizedBox(width: 8),
                  Text(
                    'بوابة الدفع الإلكتروني',
                    style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'المدفوعات الإلكترونية عبر بوابة الدفع الآمنة',
                style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2.2,
          ),
          itemCount: state.settings.paymentMethods.length,
          itemBuilder: (context, idx) {
            final m = state.settings.paymentMethods[idx];
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(m.iconPath, style: const TextStyle(fontSize: 18)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(m.name, style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12)),
                        Text(m.description, style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey[500])),
                      ],
                    ),
                  ),
                  Switch.adaptive(
                    value: m.isEnabled,
                    activeThumbColor: Colors.black,
                    onChanged: isManager ? (val) {
                      context.read<SharedSettingsCubit>().togglePaymentMethod(m.id);
                    } : null,
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 20),
        if (isManager)
          _saveButton(context, state.isSaving, () {
            context.read<SharedSettingsCubit>().saveChanges();
          }),
      ],
    );
  }

  // 6. Notifications Tab
  Widget _buildNotificationsTab(BuildContext context, SharedSettingsState state, bool isManager) {
    return Container(
      key: const ValueKey('notifications_tab'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.notifications_active_rounded, color: Colors.black87),
              SizedBox(width: 8),
              Text(
                'تفضيلات الإشعارات والتنبيهات',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SwitchListTile.adaptive(
            value: _notifyNewOrders,
            activeThumbColor: Colors.black,
            onChanged: isManager ? (v) => setState(() => _notifyNewOrders = v) : null,
            title: const Text('إشعارات العمليات والطلبات الجديدة', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
            subtitle: const Text('تنبيه فوري عند استلام طلب أو عملية جديدة.', style: TextStyle(fontFamily: 'Cairo', fontSize: 11)),
            contentPadding: EdgeInsets.zero,
          ),
          const Divider(),
          SwitchListTile.adaptive(
            value: _autoAcceptOrders,
            activeThumbColor: Colors.black,
            onChanged: isManager ? (v) => setState(() => _autoAcceptOrders = v) : null,
            title: const Text('قبول العمليات تلقائياً', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
            subtitle: const Text('قبول العمليات فوراً دون الحاجة لتأكيد يدوي.', style: TextStyle(fontFamily: 'Cairo', fontSize: 11)),
            contentPadding: EdgeInsets.zero,
          ),
          const Divider(),
          SwitchListTile.adaptive(
            value: _notifyLowStock,
            activeThumbColor: Colors.black,
            onChanged: isManager ? (v) => setState(() => _notifyLowStock = v) : null,
            title: const Text('تنبيهات المخزون المنخفض', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
            subtitle: const Text('تنبيه عند اقتراب كمية منتج من الحد الأدنى.', style: TextStyle(fontFamily: 'Cairo', fontSize: 11)),
            contentPadding: EdgeInsets.zero,
          ),
          const Divider(),
          SwitchListTile.adaptive(
            value: _notifyWeeklyReports,
            activeThumbColor: Colors.black,
            onChanged: isManager ? (v) => setState(() => _notifyWeeklyReports = v) : null,
            title: const Text('التقارير الدورية والأسبوعية', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
            subtitle: const Text('استلام تقرير ملخص للأداء أسبوعياً.', style: TextStyle(fontFamily: 'Cairo', fontSize: 11)),
            contentPadding: EdgeInsets.zero,
          ),
          const Divider(),
          SwitchListTile.adaptive(
            value: _notifyExpiry,
            activeThumbColor: Colors.black,
            onChanged: isManager ? (v) => setState(() => _notifyExpiry = v) : null,
            title: const Text('تنبيهات الصلاحية والانتهاء', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
            subtitle: const Text('تنبيه عند اقتراب انتهاء صلاحية دفعة معينة.', style: TextStyle(fontFamily: 'Cairo', fontSize: 11)),
            contentPadding: EdgeInsets.zero,
          ),
          const SizedBox(height: 20),
          if (isManager)
            _saveButton(context, state.isSaving, () {
              context.read<SharedSettingsCubit>().saveChanges();
            }),
        ],
      ),
    );
  }

  // 7. Account Tab
  Widget _buildAccountTab(BuildContext context, SharedSettingsState state, bool isManager) {
    return Container(
      key: const ValueKey('account_tab'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.lock_rounded, color: Colors.black87),
              SizedBox(width: 8),
              Text(
                'أمان الحساب وكلمة المرور',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _field('كلمة المرور الحالية', _oldPasswordCtrl, obscureText: true, enabled: isManager),
          const SizedBox(height: 12),
          _field('كلمة المرور الجديدة', _newPasswordCtrl, obscureText: true, enabled: isManager),
          const SizedBox(height: 12),
          _field('تأكيد كلمة المرور الجديدة', _confirmPasswordCtrl, obscureText: true, enabled: isManager),
          const SizedBox(height: 16),
          const Divider(),
          SwitchListTile.adaptive(
            value: _twoFactorEnabled,
            activeThumbColor: Colors.black,
            onChanged: isManager ? (v) => setState(() => _twoFactorEnabled = v) : null,
            title: const Text('التحقق بخطوتين (2FA)', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
            subtitle: const Text('زيادة أمان الحساب عن طريق طلب رمز سري مؤقت.', style: TextStyle(fontFamily: 'Cairo', fontSize: 11)),
            contentPadding: EdgeInsets.zero,
          ),
          const SizedBox(height: 20),
          if (isManager)
            _saveButton(context, state.isSaving, () {
              context.read<SharedSettingsCubit>().saveChanges();
            }),
        ],
      ),
    );
  }

  Widget _field(String label, TextEditingController controller, {bool obscureText = false, TextInputType? keyboardType, bool enabled = true}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          enabled: enabled,
          style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.border),
            ),
          ),
        ),
      ],
    );
  }

  Widget _saveButton(BuildContext context, bool isSaving, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isSaving ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: isSaving
            ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
            : const Text(
                'حفظ التغييرات',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
              ),
      ),
    );
  }
}
