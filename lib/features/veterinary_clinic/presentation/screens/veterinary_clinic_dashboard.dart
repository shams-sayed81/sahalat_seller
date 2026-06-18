import 'dart:math' show max;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/core/utils/feature_helper.dart';
import 'package:sahalat/core/widgets/custom_drawer.dart';
import 'package:sahalat/core/widgets/static_app_bar.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_state.dart';

import 'package:sahalat/features/veterinary_clinic/presentation/cubit/vet_appointments_cubit.dart';
import 'package:sahalat/features/veterinary_clinic/presentation/cubit/vet_patients_cubit.dart';
import 'package:sahalat/features/veterinary_clinic/presentation/widgets/vet_appointments_view.dart';
import 'package:sahalat/features/veterinary_clinic/presentation/widgets/vet_patients_view.dart';
import 'package:sahalat/features/veterinary_clinic/presentation/widgets/vet_appointment_card.dart';

// Shared modules
import 'package:sahalat/core/settings/models/settings_models.dart';
import 'package:sahalat/features/shared/domain/entities/shared_employee.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_employee_cubit.dart';
import 'package:sahalat/features/shared/presentation/widgets/shared_employee_management_view.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_settings_cubit.dart';
import 'package:sahalat/features/shared/presentation/widgets/shared_settings_view.dart';
import 'package:sahalat/features/shared/domain/entities/shared_financial.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_financial_cubit.dart';
import 'package:sahalat/features/shared/presentation/widgets/shared_financial_reports_view.dart';

class VeterinaryClinicDashboard extends StatefulWidget {
  const VeterinaryClinicDashboard({super.key});

  @override
  State<VeterinaryClinicDashboard> createState() => _VeterinaryClinicDashboardState();
}

class _VeterinaryClinicDashboardState extends State<VeterinaryClinicDashboard> {
  String _selectedMenu = 'لوحة التحكم';

  final List<DrawerMenuItem> _menuItems = const [
    DrawerMenuItem(id: 'لوحة التحكم', title: 'لوحة التحكم', icon: Icons.dashboard_outlined, selectedIcon: Icons.dashboard_rounded),
    DrawerMenuItem(id: 'المواعيد', title: 'المواعيد', icon: Icons.calendar_month_outlined, selectedIcon: Icons.calendar_month_rounded),
    DrawerMenuItem(id: 'المرضى', title: 'المرضى', icon: Icons.pets_outlined, selectedIcon: Icons.pets_rounded),
    DrawerMenuItem(id: 'التقارير المالية', title: 'التقارير المالية', icon: Icons.analytics_outlined, selectedIcon: Icons.analytics_rounded),
    DrawerMenuItem(id: 'الموظفين', title: 'الموظفين', icon: Icons.people_alt_outlined, selectedIcon: Icons.people_alt_rounded),
    DrawerMenuItem(id: 'الإعدادات', title: 'الإعدادات', icon: Icons.settings_outlined, selectedIcon: Icons.settings_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthCubit>().state;
    final user = authState is Authenticated ? authState.user : null;

    return MultiBlocProvider(
      providers: [
        BlocProvider<VetAppointmentsCubit>(create: (context) => VetAppointmentsCubit()),
        BlocProvider<VetPatientsCubit>(create: (context) => VetPatientsCubit()),
        BlocProvider<SharedFinancialCubit>(create: (context) => SharedFinancialCubit(
          initialDailyRevenues: const [
            SharedDailyRevenue(date: '06-01', grossAmount: 200.0, netAmount: 170.0, ordersCount: 1),
            SharedDailyRevenue(date: '06-02', grossAmount: 150.0, netAmount: 127.5, ordersCount: 1),
            SharedDailyRevenue(date: '06-03', grossAmount: 300.0, netAmount: 255.0, ordersCount: 2),
            SharedDailyRevenue(date: '06-04', grossAmount: 180.0, netAmount: 153.0, ordersCount: 1),
            SharedDailyRevenue(date: '06-05', grossAmount: 250.0, netAmount: 212.5, ordersCount: 1),
            SharedDailyRevenue(date: '06-06', grossAmount: 150.0, netAmount: 127.5, ordersCount: 1),
            SharedDailyRevenue(date: '06-07', grossAmount: 200.0, netAmount: 170.0, ordersCount: 1),
          ],
          initialProducts: const [
            SharedProductPerformance(rank: 1, productName: 'فحص طوارئ عاجل', unitsSold: 2, revenue: 600.0),
            SharedProductPerformance(rank: 2, productName: 'تطعيمات دورية', unitsSold: 3, revenue: 450.0),
            SharedProductPerformance(rank: 3, productName: 'فحص عيادة عام', unitsSold: 3, revenue: 380.0),
          ],
          initialPaymentMethods: const [
            SharedPaymentMethodStat(methodName: 'مدى', percentage: 60, orderCount: 6, color: Color(0xFF6366F1)),
            SharedPaymentMethodStat(methodName: 'Apple Pay', percentage: 20, orderCount: 2, color: Color(0xFF3B82F6)),
            SharedPaymentMethodStat(methodName: 'STC Pay', percentage: 10, orderCount: 1, color: Color(0xFF10B981)),
            SharedPaymentMethodStat(methodName: 'نقدًا', percentage: 10, orderCount: 1, color: Color(0xFFF59E0B)),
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
            SharedEmployee(
              id: 'EMP-003',
              name: 'عبدالله الغامدي',
              roleId: 'clinicAssistant',
              email: 'abdullah@sahalat.com',
              phone: '+966509555666',
              addedDate: DateTime(2024, 6, 20),
              lastLogin: DateTime.now().subtract(const Duration(minutes: 30)),
              isActive: true,
            ),
            SharedEmployee(
              id: 'EMP-004',
              name: 'محمد السالم',
              roleId: 'receptionist',
              email: 'mohammed@sahalat.com',
              phone: '+966509777888',
              addedDate: DateTime(2025, 1, 5),
              lastLogin: DateTime.now().subtract(const Duration(days: 2)),
              isActive: true,
            ),
          ],
        )),
        BlocProvider<SharedSettingsCubit>(create: (context) => SharedSettingsCubit(
          initialSettings: const StoreSettings(
            storeName: 'عيادة الرحمة البيطرية',
            businessType: 'عيادة بيطرية متكاملة',
            email: 'info@rahmah-clinic.com',
            phone: '+966509999999',
            address: 'شارع الأمير محمد بن عبدالعزيز، السليمانية، الرياض',
            city: 'الرياض',
            district: 'السليمانية',
            sfdaLicense: 'LIC-VET-2026-99',
            pharmacistName: '',
            pharmacistLicense: '',
            commercialRegNo: 'CR-VET-2023-001',
            vatNumber: '300056123400003',
            workingHours: [
              WorkingHours(day: 'الأحد', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الاثنين', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الثلاثاء', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الأربعاء', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الخميس', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الجمعة', openTime: '04:00 PM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'السبت', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
            ],
            coverageAreas: ['السليمانية', 'العليا', 'الملز', 'النزهة'],
            paymentMethods: [
              PaymentMethod(id: 'mada', name: 'مدى', description: 'بطاقات مدى المصرفية', iconPath: '💳', isEnabled: true),
              PaymentMethod(id: 'apple_pay', name: 'Apple Pay', description: 'الدفع الآمن من آبل', iconPath: '🍎', isEnabled: true),
              PaymentMethod(id: 'stc_pay', name: 'STC Pay', description: 'محفظة STC الرقمية', iconPath: '📱', isEnabled: true),
              PaymentMethod(id: 'cash', name: 'نقدًا', description: 'الدفع النقدي في مكتب الاستقبال', iconPath: '💵', isEnabled: true),
            ],
            hyperPayEntityId: '',
            hyperPayToken: '',
          ),
        )),
      ],
      child: Builder(
        builder: (context) {
          final bool isDesktop = MediaQuery.of(context).size.width > 900;
          final isVetClinicEnabled = FeatureHelper.isModuleEnabled(context, "veterinary_clinic");

          if (!isVetClinicEnabled) {
            return Scaffold(
              appBar: StaticAppBar(
                user: user,
                onLogout: () {
                  context.read<AuthCubit>().logout();
                },
                isDesktop: isDesktop,
              ),
              body: FeatureHelper.buildDisabledPlaceholder('العيادة البيطرية'),
            );
          }

          final filteredItems = _menuItems.where((item) {
            if (item.id == 'لوحة التحكم') return true;
            return FeatureHelper.isSubmoduleEnabled(context, "veterinary_clinic", item.id);
          }).toList();

          final activeMenu = (filteredItems.any((item) => item.id == _selectedMenu))
              ? _selectedMenu
              : 'لوحة التحكم';

          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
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
                  // Sidebar for Desktop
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
                  // Main Content
                  Expanded(
                    child: SafeArea(
                      child: _buildMainContent(context, activeMenu),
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

  Widget _buildMainContent(BuildContext context, String activeMenu) {
    switch (activeMenu) {
      case 'لوحة التحكم':
        return _buildDashboardContent(context);
      case 'المواعيد':
        return const VetAppointmentsView();
      case 'المرضى':
        return const VetPatientsView();
      case 'التقارير المالية':
        return const SharedFinancialReportsView();
      case 'الموظفين':
        return const SharedEmployeeManagementView();
      case 'الإعدادات':
        return const SharedSettingsView(
          hasPharmacistFields: false,
          licenseLabel: 'رقم الترخيص الطبي البيطري',
        );
      default:
        return const Center(child: Text('تحت الإنشاء'));
    }
  }

  Widget _buildDashboardContent(BuildContext context) {
    final appointmentsState = context.watch<VetAppointmentsCubit>().state;
    final patientsState = context.watch<VetPatientsCubit>().state;
    final financialState = context.watch<SharedFinancialCubit>().state;

    // Filter today's appointments
    final todayAppts = appointmentsState.allAppointments.where((apt) =>
        apt.date.year == 2026 && apt.date.month == 6 && apt.date.day == 7).toList();

    // Find any emergency appointment today that is NOT completed
    final emergencyAppt = todayAppts.isEmpty
        ? null
        : todayAppts.firstWhere(
            (apt) => apt.isEmergency && apt.status != 'مكتمل',
            orElse: () => todayAppts.firstWhere(
                (apt) => apt.appointmentType == 'طوارئ' && apt.status != 'مكتمل',
                orElse: () => todayAppts.first,
            ),
          );

    final bool hasEmergency = todayAppts.any((apt) => (apt.isEmergency || apt.appointmentType == 'طوارئ') && apt.status != 'مكتمل');

    final double totalRevenue = financialState.dailyRevenues.fold(0, (sum, r) => sum + r.grossAmount);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header Row
          _buildWelcomeHeader(),
          AppSpacing.v24,
          // Emergency Alerts Row (if any)
          if (hasEmergency && emergencyAppt != null) ...[
            _buildEmergencyAlertBanner(emergencyAppt),
            AppSpacing.v24,
          ],
          // 4 Stats Grid
          _buildStatsGrid(patientsState.allPatients.length, totalRevenue, todayAppts),
          AppSpacing.v24,
          // Custom Charts Section
          _buildChartsSection(),
          AppSpacing.v24,
          // Today's schedule list header
          const Text(
            'جدول المواعيد اليوم',
            style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 16),
          ),
          AppSpacing.v16,
          // Today's appointments list
          _buildTodayAppointmentsList(context, todayAppts),
        ],
      ),
    );
  }

  Widget _buildWelcomeHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'لوحة تحكم العيادة البيطرية',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, fontFamily: 'Cairo'),
        ),
        AppSpacing.v4,
        Text(
          'عيادة الرحمة البيطرية - المواعيد والحالات اليومية والتحليلات',
          style: TextStyle(color: Colors.grey[600], fontSize: 14, fontFamily: 'Cairo'),
        ),
      ],
    );
  }

  Widget _buildEmergencyAlertBanner(dynamic appointment) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        border: Border.all(color: const Color(0xFFFCA5A5)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.error_outline_rounded, color: Color(0xFFDC2626), size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'حالات طارئة',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFFDC2626), fontFamily: 'Cairo'),
                ),
                AppSpacing.v4,
                Text(
                  '1 حالة طوارئ تحتاج حالة فورية\n${appointment.patientName} - ${appointment.time} - ${appointment.notes}',
                  style: const TextStyle(fontSize: 13, color: Color(0xFFB91C1C), fontFamily: 'Cairo'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(int totalPatients, double totalRevenue, List<dynamic> todayAppts) {
    final int completedCount = todayAppts.where((a) => a.status == 'مكتمل').length;
    final int activeCount = todayAppts.where((a) => a.status == 'جاري الفحص').length;
    final int upcomingCount = todayAppts.length - completedCount - activeCount;

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool useVertical = constraints.maxWidth < 750;

        final cards = [
          _buildStatCard('إجمالي المرضى', '$totalPatients مسجلين', 'مسجلين في النظام', Icons.pets_rounded, const Color(0xFF6366F1)),
          _buildStatCard('الإيرادات الأسبوعية', '${totalRevenue.toStringAsFixed(2)} ريال', '+12% من الشهر الماضي', Icons.monetization_on_rounded, Colors.green),
          _buildStatCard('الحالات الطارئة', '1 حالة نشطة', 'تحتاج عناية فورية', Icons.warning_amber_rounded, Colors.red),
          _buildStatCard('مواعيد اليوم', '${todayAppts.length}', '$completedCount مكتمل، $activeCount جاري، $upcomingCount قادم', Icons.calendar_month_rounded, Colors.blue),
        ];

        if (useVertical) {
          return GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.35,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: cards,
          );
        }

        return Row(
          children: [
            Expanded(child: cards[0]),
            AppSpacing.h16,
            Expanded(child: cards[1]),
            AppSpacing.h16,
            Expanded(child: cards[2]),
            AppSpacing.h16,
            Expanded(child: cards[3]),
          ],
        );
      },
    );
  }

  Widget _buildStatCard(String label, String value, String sub, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.1),
            radius: 18,
            child: Icon(icon, color: color, size: 18),
          ),
          AppSpacing.h12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Colors.black54, fontSize: 11, fontFamily: 'Cairo')),
                AppSpacing.v4,
                Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, fontFamily: 'Cairo')),
                AppSpacing.v4,
                Text(
                  sub,
                  style: TextStyle(
                    color: color == Colors.red || sub.contains('عاجل') ? Colors.red : Colors.black45,
                    fontSize: 10,
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartsSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = (constraints.maxWidth - 16) / 2;
        final bool useVertical = constraints.maxWidth < 800;

        final items = [
          _buildAppointmentsBarChartCard(),
          _buildRevenueLineChartCard(),
        ];

        if (useVertical) {
          return Column(
            children: [
              items[0],
              AppSpacing.v24,
              items[1],
            ],
          );
        }

        return Row(
          children: [
            SizedBox(width: width, child: items[0]),
            AppSpacing.h16,
            SizedBox(width: width, child: items[1]),
          ],
        );
      },
    );
  }

  Widget _buildAppointmentsBarChartCard() {
    final List<double> weeklyAppts = [10, 14, 9, 12, 11, 15, 4];
    final List<String> weekDays = ['السبت', 'الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة'];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('المواعيد الأسبوعية', style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Cairo', fontSize: 14)),
          AppSpacing.v24,
          SizedBox(
            height: 150,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(weeklyAppts.length, (index) {
                final val = weeklyAppts[index];
                const maxVal = 16.0;
                final barHeight = (val / maxVal) * 120;
                return Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(val.toInt().toString(), style: const TextStyle(fontSize: 10, color: Colors.grey)),
                    AppSpacing.v4,
                    Container(
                      width: 24,
                      height: barHeight,
                      decoration: const BoxDecoration(
                        color: Color(0xFF8B5CF6),
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(4), topRight: Radius.circular(4)),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(weekDays[index], style: const TextStyle(fontSize: 10, fontFamily: 'Cairo', color: Colors.black54)),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRevenueLineChartCard() {
    final List<double> weeklySales = [2500, 3800, 2700, 3500, 3100, 3900, 800];
    final List<String> weekDays = ['السبت', 'الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة'];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('الإيرادات الأسبوعية', style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Cairo', fontSize: 14)),
          AppSpacing.v24,
          SizedBox(
            height: 150,
            child: Column(
              children: [
                Expanded(
                  child: CustomPaint(
                    size: Size.infinite,
                    painter: VetLineChartPainter(weeklySales),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: weekDays.map((day) => Text(day, style: const TextStyle(fontSize: 10, fontFamily: 'Cairo', color: Colors.black54))).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTodayAppointmentsList(BuildContext context, List<dynamic> todayAppts) {
    if (todayAppts.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Center(
          child: Text(
            'لا يوجد مواعيد مقررة لليوم.',
            style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.grey),
          ),
        ),
      );
    }

    return Column(
      children: todayAppts.map((apt) {
        return VetAppointmentCard(
          appointment: apt,
          onConfirm: () => context.read<VetAppointmentsCubit>().confirmAppointment(apt.id),
          onStart: () => context.read<VetAppointmentsCubit>().startAppointment(apt.id),
          onEnd: () => context.read<VetAppointmentsCubit>().endAppointment(apt.id),
        );
      }).toList(),
    );
  }
}

class VetLineChartPainter extends CustomPainter {
  final List<double> values;
  VetLineChartPainter(this.values);

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;

    final maxVal = values.reduce(max) * 1.15;
    final gridPaint = Paint()
      ..color = Colors.grey[100]!
      ..strokeWidth = 1;

    final linePaint = Paint()
      ..color = const Color(0xFF10B981)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFF10B981).withValues(alpha: 0.25),
          const Color(0xFF10B981).withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final chartHeight = size.height - 20;
    final segW = size.width / (values.length - 1);

    for (int i = 0; i <= 3; i++) {
      final y = chartHeight - (i / 3) * chartHeight;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final path = Path();
    final fillPath = Path();

    for (int i = 0; i < values.length; i++) {
      final x = i * segW;
      final y = chartHeight - (values[i] / maxVal) * chartHeight;

      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, chartHeight);
        fillPath.lineTo(x, y);
      } else {
        path.lineTo(x, y);
        fillPath.lineTo(x, y);
      }

      if (i == values.length - 1) {
        fillPath.lineTo(x, chartHeight);
        fillPath.close();
      }
    }

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
