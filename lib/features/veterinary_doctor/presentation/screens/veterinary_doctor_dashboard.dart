import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/widgets/static_app_bar.dart';
import 'package:sahalat/core/utils/feature_helper.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_state.dart';

import 'package:sahalat/features/veterinary_doctor/presentation/cubit/doctor_reports_cubit.dart';
import 'package:sahalat/features/veterinary_doctor/presentation/cubit/doctor_appointments_cubit.dart';
import 'package:sahalat/features/veterinary_doctor/presentation/cubit/doctor_patients_cubit.dart';

import 'package:sahalat/features/veterinary_doctor/presentation/widgets/doctor_reports_view.dart';
import 'package:sahalat/features/veterinary_doctor/presentation/widgets/doctor_appointments_view.dart';
import 'package:sahalat/features/veterinary_doctor/presentation/widgets/doctor_patients_view.dart';

// Shared modules
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/widgets/custom_drawer.dart';
import 'package:sahalat/core/settings/models/settings_models.dart';
import 'package:sahalat/features/shared/domain/entities/shared_employee.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_employee_cubit.dart';
import 'package:sahalat/features/shared/presentation/widgets/shared_employee_management_view.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_settings_cubit.dart';
import 'package:sahalat/features/shared/presentation/widgets/shared_settings_view.dart';
import 'package:sahalat/features/shared/domain/entities/shared_financial.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_financial_cubit.dart';
import 'package:sahalat/features/shared/presentation/widgets/shared_financial_reports_view.dart';

class VeterinaryDoctorDashboard extends StatefulWidget {
  const VeterinaryDoctorDashboard({super.key});

  @override
  State<VeterinaryDoctorDashboard> createState() => _VeterinaryDoctorDashboardState();
}

class _VeterinaryDoctorDashboardState extends State<VeterinaryDoctorDashboard> {
  String _selectedMenu = 'hub';
  static const Color brandPrimary = Color(0xFF0D9488);

  final List<DrawerMenuItem> _menuItems = const [
    DrawerMenuItem(id: 'hub', title: 'لوحة التحكم', icon: Icons.dashboard_outlined, selectedIcon: Icons.dashboard_rounded),
    DrawerMenuItem(id: 'appointments', title: 'المواعيد', icon: Icons.calendar_month_outlined, selectedIcon: Icons.calendar_month_rounded),
    DrawerMenuItem(id: 'patients', title: 'المرضى', icon: Icons.pets_outlined, selectedIcon: Icons.pets_rounded),
    DrawerMenuItem(id: 'financial_reports', title: 'التقارير المالية', icon: Icons.assessment_outlined, selectedIcon: Icons.assessment_rounded),
    DrawerMenuItem(id: 'employees', title: 'الموظفين', icon: Icons.people_alt_outlined, selectedIcon: Icons.people_alt_rounded),
    DrawerMenuItem(id: 'settings', title: 'الإعدادات', icon: Icons.settings_outlined, selectedIcon: Icons.settings_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthCubit>().state;
    final user = authState is Authenticated ? authState.user : null;

    return MultiBlocProvider(
      providers: [
        BlocProvider<DoctorReportsCubit>(create: (context) => DoctorReportsCubit()),
        BlocProvider<DoctorAppointmentsCubit>(create: (context) => DoctorAppointmentsCubit()),
        BlocProvider<DoctorPatientsCubit>(create: (context) => DoctorPatientsCubit()),
        BlocProvider<SharedFinancialCubit>(create: (context) => SharedFinancialCubit(
          initialDailyRevenues: const [
            SharedDailyRevenue(date: '2024-10-27', grossAmount: 1240, netAmount: 1054, ordersCount: 0),
            SharedDailyRevenue(date: '2024-10-28', grossAmount: 4200, netAmount: 3570, ordersCount: 32),
            SharedDailyRevenue(date: '2024-10-29', grossAmount: 4900, netAmount: 4165, ordersCount: 38),
            SharedDailyRevenue(date: '2024-10-30', grossAmount: 4400, netAmount: 3740, ordersCount: 35),
            SharedDailyRevenue(date: '2024-10-31', grossAmount: 6150, netAmount: 5227.50, ordersCount: 42),
            SharedDailyRevenue(date: '2024-11-01', grossAmount: 7320, netAmount: 6222, ordersCount: 51),
            SharedDailyRevenue(date: '2024-11-02', grossAmount: 5890, netAmount: 5006.50, ordersCount: 41),
          ],
          initialProducts: const [
            SharedProductPerformance(rank: 1, productName: 'فحص عام وتشخيص بيطري', unitsSold: 156, revenue: 11700),
            SharedProductPerformance(rank: 2, productName: 'تطعيمات الكلاب والقطط الشاملة', unitsSold: 142, revenue: 17040),
            SharedProductPerformance(rank: 3, productName: 'عمليات جراحية وتوليد عاجل', unitsSold: 98, revenue: 18130),
            SharedProductPerformance(rank: 4, productName: 'فحوصات الدم والتحاليل المخبرية', unitsSold: 87, revenue: 7395),
            SharedProductPerformance(rank: 5, productName: 'تنظيف وعلاج الأسنان واللثة', unitsSold: 542, revenue: 1355),
          ],
          initialPaymentMethods: const [
            SharedPaymentMethodStat(methodName: 'مدى', percentage: 20, orderCount: 1, color: Color(0xFF3B82F6)),
            SharedPaymentMethodStat(methodName: 'فيزا', percentage: 20, orderCount: 1, color: Color(0xFF10B981)),
            SharedPaymentMethodStat(methodName: 'ماستركارد', percentage: 20, orderCount: 1, color: Color(0xFFF59E0B)),
            SharedPaymentMethodStat(methodName: 'Apple Pay', percentage: 20, orderCount: 1, color: Color(0xFF8B5CF6)),
            SharedPaymentMethodStat(methodName: 'STC Pay', percentage: 20, orderCount: 1, color: Color(0xFFEC4899)),
          ],
        )),
        BlocProvider<SharedEmployeeCubit>(create: (context) => SharedEmployeeCubit(
          availableRoles: const [
            SharedEmployeeRole(
              id: 'veterinaryDoctor',
              name: 'طبيب بيطري',
              icon: Icons.medical_services_outlined,
              color: Color(0xFF6366F1),
              permissions: ['فحص الحيوانات', 'وصف العلاجات', 'إجراء العمليات'],
            ),
            SharedEmployeeRole(
              id: 'clinicAssistant',
              name: 'مساعد عيادة',
              icon: Icons.health_and_safety_outlined,
              color: Color(0xFF0284C7),
              permissions: ['مساعدة الأطباء', 'إعداد الأدوات', 'متابعة المرضى'],
            ),
            SharedEmployeeRole(
              id: 'receptionist',
              name: 'موظف استقبال',
              icon: Icons.contact_phone_outlined,
              color: Color(0xFF059669),
              permissions: ['إدارة المواعيد', 'استقبال العملاء', 'إدارة الملفات'],
            ),
            SharedEmployeeRole(
              id: 'accountant',
              name: 'محاسب',
              icon: Icons.receipt_long_outlined,
              color: Color(0xFFD97706),
              permissions: ['عرض التقارير المالية', 'طباعة الفواتير', 'متابعة المدفوعات'],
            ),
          ],
          initialEmployees: [
            SharedEmployee(
              id: 'EMP-001',
              name: 'د. خالد الغامدي',
              roleId: 'veterinaryDoctor',
              email: 'khaled.g@sahalat.com',
              phone: '+966509111222',
              addedDate: DateTime(2023, 5, 10),
              lastLogin: DateTime.now().subtract(const Duration(minutes: 5)),
              isActive: true,
            ),
            SharedEmployee(
              id: 'EMP-002',
              name: 'د. سارة العتيبي',
              roleId: 'veterinaryDoctor',
              email: 'sara.a@sahalat.com',
              phone: '+966509333444',
              addedDate: DateTime(2024, 2, 15),
              lastLogin: DateTime.now().subtract(const Duration(hours: 1)),
              isActive: true,
            ),
          ],
        )),
        BlocProvider<SharedSettingsCubit>(create: (context) => SharedSettingsCubit(
          initialSettings: const StoreSettings(
            storeName: 'د. خالد الغامدي - عيادة استشارية بيطرية',
            businessType: 'طبيب بيطري مستقل',
            email: 'khaled.g@sahalat.com',
            phone: '+966509111222',
            address: 'شارع التخصصي، الرياض، المملكة العربية السعودية',
            city: 'الرياض',
            district: 'المحلات',
            sfdaLicense: 'LIC-VET-DOC-2026-88',
            pharmacistName: '',
            pharmacistLicense: '',
            commercialRegNo: '',
            vatNumber: '',
            workingHours: [
              WorkingHours(day: 'الأحد', openTime: '09:00 AM', closeTime: '05:00 PM', isOpen: true),
              WorkingHours(day: 'الاثنين', openTime: '09:00 AM', closeTime: '05:00 PM', isOpen: true),
              WorkingHours(day: 'الثلاثاء', openTime: '09:00 AM', closeTime: '05:00 PM', isOpen: true),
              WorkingHours(day: 'الأربعاء', openTime: '09:00 AM', closeTime: '05:00 PM', isOpen: true),
              WorkingHours(day: 'الخميس', openTime: '09:00 AM', closeTime: '03:00 PM', isOpen: true),
              WorkingHours(day: 'الجمعة', openTime: '09:00 AM', closeTime: '05:00 PM', isOpen: false),
              WorkingHours(day: 'السبت', openTime: '09:00 AM', closeTime: '05:00 PM', isOpen: true),
            ],
            coverageAreas: [],
            paymentMethods: [
              PaymentMethod(id: 'mada', name: 'مدى', description: 'بطاقات مدى المصرفية', iconPath: '💳', isEnabled: true),
              PaymentMethod(id: 'apple_pay', name: 'Apple Pay', description: 'الدفع الآمن من آبل', iconPath: '🍎', isEnabled: true),
            ],
            hyperPayEntityId: '',
            hyperPayToken: '',
          ),
        )),
      ],
      child: Builder(
        builder: (context) {
          final bool isDesktop = MediaQuery.of(context).size.width > 900;
          final isDoctorEnabled = FeatureHelper.isModuleEnabled(context, "veterinary_doctor");

          if (!isDoctorEnabled) {
            return Scaffold(
              appBar: StaticAppBar(
                user: user,
                onLogout: () {
                  context.read<AuthCubit>().logout();
                },
                isDesktop: isDesktop,
              ),
              body: FeatureHelper.buildDisabledPlaceholder('الطبيب البيطري'),
            );
          }

          final filteredItems = _menuItems.where((item) {
            if (item.id == 'hub') return true;
            return FeatureHelper.isSubmoduleEnabled(context, "veterinary_doctor", item.id);
          }).toList();

          final activeMenu = (filteredItems.any((item) => item.id == _selectedMenu))
              ? _selectedMenu
              : 'hub';

          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              backgroundColor: const Color(0xFFF8FAFC),
              appBar: StaticAppBar(
                user: user,
                onLogout: () {
                  context.read<AuthCubit>().logout();
                },
                isDesktop: isDesktop,
              ),
              drawer: isDesktop
                  ? null
                  : CustomDrawer(
                      items: filteredItems,
                      selectedItemId: activeMenu,
                      onItemSelect: (id) {
                        setState(() {
                          _selectedMenu = id;
                        });
                      },
                      onLogout: () {
                        context.read<AuthCubit>().logout();
                      },
                    ),
              body: Row(
                children: [
                  if (isDesktop)
                    Container(
                      width: 250,
                      decoration: const BoxDecoration(
                        border: Border(left: BorderSide(color: AppColors.border, width: 1)),
                      ),
                      child: CustomDrawer(
                        items: filteredItems,
                        selectedItemId: activeMenu,
                        onItemSelect: (id) {
                          setState(() {
                            _selectedMenu = id;
                          });
                        },
                        isDesktop: true,
                        onLogout: () {
                          context.read<AuthCubit>().logout();
                        },
                      ),
                    ),
                  Expanded(
                    child: SafeArea(
                      child: _buildMainWorkspace(context, activeMenu),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMainWorkspace(BuildContext context, String activeMenu) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: () {
        switch (activeMenu) {
          case 'hub':
            return _buildHubPortalContent(context);
          case 'appointments':
            return const DoctorAppointmentsView();
          case 'patients':
            return const DoctorPatientsView();
          case 'reports':
            return const DoctorReportsView();
          case 'financial_reports':
            return const SharedFinancialReportsView();
          case 'employees':
            return const SharedEmployeeManagementView();
          case 'settings':
            return const SharedSettingsView(
              hasPharmacistFields: false,
              licenseLabel: 'رقم الترخيص المهني البيطري',
            );
          default:
            return _buildHubPortalContent(context);
        }
      }(),
    );
  }

  Widget _buildHubPortalContent(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildEmergencyBanner(),
          const SizedBox(height: 24),
          _buildRow2(),
          const SizedBox(height: 24),
          _buildRow3(),
        ],
      ),
    );
  }

  Widget _buildEmergencyBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF), // Soft light-blue background
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFBFDBFE), width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left side (Status button/badge)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: const Text(
              'محجوز',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Color(0xFF475569),
              ),
            ),
          ),
          // Right side (Patient and Time details)
          Row(
            children: [
              const Icon(Icons.access_time_rounded, color: Color(0xFF3B82F6), size: 16),
              const SizedBox(width: 6),
              const Text(
                '15:30',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E3A8A),
                ),
              ),
              const SizedBox(width: 20),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEE2E2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'طوارئ',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFEF4444),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              const Text(
                'ماكس',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E3A8A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRow2() {
    final isWide = MediaQuery.of(context).size.width > 1000;
    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 6, child: _buildRecentTreatmentsCard()),
          const SizedBox(width: 16),
          Expanded(flex: 4, child: _buildUpcomingFollowUpsCard()),
        ],
      );
    }
    return Column(
      children: [
        _buildRecentTreatmentsCard(),
        const SizedBox(height: 16),
        _buildUpcomingFollowUpsCard(),
      ],
    );
  }

  Widget _buildRecentTreatmentsCard() {
    final treatments = [
      {
        'name': 'ميلو',
        'species': 'قط',
        'owner': 'أحمد الشمري',
        'date': '2024-11-03',
        'diagnosis': 'التهاب في الأذن',
        'treatment': 'قطرة أذن + مضاد حيوي',
      },
      {
        'name': 'لوكي',
        'species': 'كلب',
        'owner': 'فاطمة العتيبي',
        'date': '2024-11-03',
        'diagnosis': 'تطعيم سنوي',
        'treatment': 'تطعيم ثنائي + داء الكلب',
      },
      {
        'name': 'فلافي',
        'species': 'أرنب',
        'owner': 'سارة القحطاني',
        'date': '2024-11-02',
        'diagnosis': 'مشاكل هضمية',
        'treatment': 'نظام غذائي خاص + بروبايوتك',
      },
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Icon(Icons.assignment_outlined, color: brandPrimary, size: 18),
                  SizedBox(width: 8),
                  Text(
                    'العلاجات الأخيرة',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
              TextButton(
                onPressed: () => setState(() => _selectedMenu = 'reports'),
                child: const Text(
                  'عرض الكل',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 12,
                    color: brandPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: treatments.length,
            separatorBuilder: (context, index) => const Divider(color: Color(0xFFF1F5F9), height: 16),
            itemBuilder: (context, index) {
              final t = treatments[index];
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Info Column (appears on the right in RTL)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                t['name']!,
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '${t['species']!} - ${t['owner']!}',
                                  style: const TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 11,
                                    color: Color(0xFF64748B),
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                t['date']!,
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 10,
                                  color: Color(0xFF94A3B8),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'التشخيص: ${t['diagnosis']!}',
                            style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 12,
                              color: Color(0xFF334155),
                            ),
                          ),
                          Text(
                            'العلاج: ${t['treatment']!}',
                            style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 11,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Print Button (appears on the left in RTL)
                    OutlinedButton(
                      onPressed: () {
                        // Print action
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        side: const BorderSide(color: Color(0xFFE2E8F0)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      ),
                      child: const Text(
                        'طباعة',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingFollowUpsCard() {
    final followups = [
      {
        'name': 'تايجر',
        'species': 'قط',
        'owner': 'محمد الزهراني',
        'date': '2024-11-05',
        'details': 'متابعة ما بعد الجراحة',
      },
      {
        'name': 'روكي',
        'species': 'كلب',
        'owner': 'عبدالرحمن الغامدي',
        'date': '2024-11-06',
        'details': 'فحص دوري للكلى',
      },
      {
        'name': 'تويتي',
        'species': 'طائر',
        'owner': 'ريم الحربي',
        'date': '2024-11-07',
        'details': 'تطعيم',
      },
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.notifications_none_rounded, color: Color(0xFFD97706), size: 18),
              SizedBox(width: 8),
              Text(
                'المتابعات القادمة',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: followups.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final f = followups[index];
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEFCE8), // Light yellow background
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFFEF08A)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          f['name']!,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: Color(0xFF854D0E),
                          ),
                        ),
                        Text(
                          f['date']!,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 10,
                            color: Color(0xFFCA8A04),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${f['species']!} - ${f['owner']!}',
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 11,
                        color: Color(0xFF71717A),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      f['details']!,
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF854D0E),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRow3() {
    final isWide = MediaQuery.of(context).size.width > 1000;
    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 6, child: _buildCommonDiagnosesCard()),
          const SizedBox(width: 16),
          Expanded(flex: 4, child: _buildMonthlyStatsCard()),
        ],
      );
    }
    return Column(
      children: [
        _buildCommonDiagnosesCard(),
        const SizedBox(height: 16),
        _buildMonthlyStatsCard(),
      ],
    );
  }

  Widget _buildCommonDiagnosesCard() {
    final diagnoses = [
      {'name': 'التهابات الأذن والعيون', 'count': 45, 'percentage': 29},
      {'name': 'طفيليات خارجية وداخلية', 'count': 38, 'percentage': 24},
      {'name': 'تطعيمات وقائية شاملة', 'count': 32, 'percentage': 21},
      {'name': 'اضطرابات الجهاز الهضمي', 'count': 25, 'percentage': 16},
      {'name': 'مشاكل العظام والمفاصل', 'count': 16, 'percentage': 10},
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.analytics_outlined, color: brandPrimary, size: 18),
              SizedBox(width: 8),
              Text(
                'التشخيصات الأكثر شيوعاً',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: diagnoses.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final d = diagnoses[index];
              final percentageVal = (d['percentage'] as int) / 100.0;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        d['name']!.toString(),
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      Text(
                        '${d['count']} حالة (${d['percentage']}%)',
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 11,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: percentageVal,
                      minHeight: 6,
                      backgroundColor: const Color(0xFFF1F5F9),
                      valueColor: const AlwaysStoppedAnimation<Color>(brandPrimary),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMonthlyStatsCard() {
    final stats = [
      {
        'month': 'أغسطس',
        'patients': '52 مريض',
        'revenue': '43,800 ر.س',
      },
      {
        'month': 'سبتمبر',
        'patients': '45 مريض',
        'revenue': '39,200 ر.س',
      },
      {
        'month': 'أكتوبر',
        'patients': '56 مريض',
        'revenue': '45,600 ر.س',
      },
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.trending_up_rounded, color: brandPrimary, size: 18),
              SizedBox(width: 8),
              Text(
                'الإحصائيات الشهرية',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: stats.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final s = stats[index];
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s['month']!,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          s['patients']!,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 11,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          s['revenue']!,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'إيرادات',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 11,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                // View full report action
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                side: const BorderSide(color: Color(0xFFE2E8F0)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text(
                'عرض التقرير الكامل',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: Color(0xFF0F172A),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
