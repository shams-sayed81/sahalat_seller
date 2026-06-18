import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/widgets/static_app_bar.dart';
import 'package:sahalat/core/utils/feature_helper.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_state.dart';

import 'package:sahalat/features/mobile_clinic/presentation/cubit/clinic_appointment_cubit.dart';
import 'package:sahalat/features/mobile_clinic/presentation/cubit/clinic_appointment_state.dart';
import 'package:sahalat/features/mobile_clinic/presentation/cubit/clinic_service_cubit.dart';

import 'package:sahalat/features/mobile_clinic/domain/entities/mobile_clinic_appointment.dart';

import 'package:sahalat/features/mobile_clinic/presentation/widgets/clinic_appointment_view.dart';
import 'package:sahalat/features/mobile_clinic/presentation/widgets/clinic_locations_view.dart';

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

class MobileClinicDashboard extends StatefulWidget {
  const MobileClinicDashboard({super.key});

  @override
  State<MobileClinicDashboard> createState() => _MobileClinicDashboardState();
}

class _MobileClinicDashboardState extends State<MobileClinicDashboard> {
  String _selectedMenu = 'hub';

  static const Color brandPrimary = Color(0xFF0D9488);

  final List<DrawerMenuItem> _menuItems = const [
    DrawerMenuItem(id: 'hub', title: 'لوحة التحكم', icon: Icons.dashboard_outlined, selectedIcon: Icons.dashboard_rounded),
    DrawerMenuItem(id: 'schedule', title: 'الجدول الزمني', icon: Icons.calendar_today_outlined, selectedIcon: Icons.calendar_today),
    DrawerMenuItem(id: 'locations', title: 'المواقع والمسارات', icon: Icons.map_outlined, selectedIcon: Icons.map),
    DrawerMenuItem(id: 'financial', title: 'التقارير المالية', icon: Icons.assessment_outlined, selectedIcon: Icons.assessment_rounded),
    DrawerMenuItem(id: 'employees', title: 'الموظفون', icon: Icons.people_alt_outlined, selectedIcon: Icons.people_alt_rounded),
    DrawerMenuItem(id: 'settings', title: 'الإعدادات', icon: Icons.settings_outlined, selectedIcon: Icons.settings_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthCubit>().state;
    final user = authState is Authenticated ? authState.user : null;

    return MultiBlocProvider(
      providers: [
        BlocProvider<ClinicAppointmentCubit>(create: (_) => ClinicAppointmentCubit()),
        BlocProvider<ClinicServiceCubit>(create: (_) => ClinicServiceCubit()),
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
            SharedProductPerformance(rank: 1, productName: 'زيارة ميدانية طبية بيطرية', unitsSold: 8, revenue: 1600.00),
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
              name: 'مساعد بيطري',
              icon: Icons.health_and_safety_outlined,
              color: Color(0xFF0284C7),
              permissions: ['مساعدة الأطباء', 'إعداد الأدوات', 'متابعة المرضى'],
            ),
            SharedEmployeeRole(
              id: 'driver',
              name: 'سائق',
              icon: Icons.local_shipping_outlined,
              color: Color(0xFF059669),
              permissions: ['قيادة المركبات الثقيلة واللوجستية'],
            ),
          ],
          initialEmployees: [
            SharedEmployee(
              id: 'EMP-201',
              name: 'د. فهد العتيبي',
              roleId: 'veterinaryDoctor',
              email: 'f.otaibi@sahalat.com',
              phone: '+966 50 123 4567',
              addedDate: DateTime(2023, 5, 10),
              isActive: true,
            ),
            SharedEmployee(
              id: 'EMP-202',
              name: 'د. ياسر القحطاني',
              roleId: 'veterinaryDoctor',
              email: 'y.qahtani@sahalat.com',
              phone: '+966 54 987 6543',
              addedDate: DateTime(2024, 2, 15),
              isActive: true,
            ),
            SharedEmployee(
              id: 'EMP-203',
              name: 'عبد الرحمن السالم',
              roleId: 'clinicAssistant',
              email: 'a.salem@sahalat.com',
              phone: '+966 56 555 4321',
              addedDate: DateTime(2024, 6, 20),
              isActive: true,
            ),
            SharedEmployee(
              id: 'EMP-204',
              name: 'خالد الحربي',
              roleId: 'driver',
              email: 'k.harbi@sahalat.com',
              phone: '+966 55 222 3333',
              addedDate: DateTime(2025, 1, 5),
              isActive: true,
            ),
          ],
        )),
        BlocProvider<SharedSettingsCubit>(create: (context) => SharedSettingsCubit(
          initialSettings: const StoreSettings(
            storeName: 'العيادة المتنقلة للرعاية البيطرية',
            businessType: 'العيادات البيطرية المتنقلة',
            email: 'info@mobile-vet.com',
            phone: '+966509999999',
            address: 'الرياض، الملز، مقر الخدمات المشتركة',
            city: 'الرياض',
            district: 'الملز',
            sfdaLicense: 'VET-MC-2024-874',
            pharmacistName: '',
            pharmacistLicense: '',
            commercialRegNo: '',
            vatNumber: '',
            workingHours: [
              WorkingHours(day: 'الأحد', openTime: '08:00 AM', closeTime: '06:00 PM', isOpen: true),
              WorkingHours(day: 'الاثنين', openTime: '08:00 AM', closeTime: '06:00 PM', isOpen: true),
              WorkingHours(day: 'الثلاثاء', openTime: '08:00 AM', closeTime: '06:00 PM', isOpen: true),
              WorkingHours(day: 'الأربعاء', openTime: '08:00 AM', closeTime: '06:00 PM', isOpen: true),
              WorkingHours(day: 'الخميس', openTime: '08:00 AM', closeTime: '06:00 PM', isOpen: true),
              WorkingHours(day: 'الجمعة', openTime: '08:00 AM', closeTime: '06:00 PM', isOpen: false),
              WorkingHours(day: 'السبت', openTime: '08:00 AM', closeTime: '06:00 PM', isOpen: true),
            ],
            coverageAreas: ['الملز', 'الخرج', 'ضرما', 'المزاحمية'],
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
          final isMobileClinicEnabled = FeatureHelper.isModuleEnabled(context, "mobile_clinic");

          if (!isMobileClinicEnabled) {
            return Scaffold(
              appBar: StaticAppBar(
                user: user,
                onLogout: () => context.read<AuthCubit>().logout(),
                isDesktop: isDesktop,
              ),
              body: FeatureHelper.buildDisabledPlaceholder('العيادة المتنقلة'),
            );
          }

          final filteredItems = _menuItems.where((item) {
            if (item.id == 'hub') return true;
            return FeatureHelper.isSubmoduleEnabled(context, "mobile_clinic", item.id);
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
                onLogout: () => context.read<AuthCubit>().logout(),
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
            return _buildHubContent(context);
          case 'schedule':
            return const ClinicAppointmentManagementView();
          case 'locations':
            return const ClinicLocationsView();
          case 'financial':
            return const SharedFinancialReportsView();
          case 'employees':
            return const SharedEmployeeManagementView();
          case 'settings':
            return const SharedSettingsView(
              hasPharmacistFields: false,
              licenseLabel: 'رخصة العيادة المتنقلة',
            );
          default:
            return _buildHubContent(context);
        }
      }(),
    );
  }

  // ──────────────────────────────────────────
  //  Hub View (لوحة التحكم)
  // ──────────────────────────────────────────
  Widget _buildHubContent(BuildContext context) {
    return BlocBuilder<ClinicAppointmentCubit, ClinicAppointmentState>(
      builder: (context, state) {
        final todayVisits = state.appointments.where((a) => a.status != 'مكتمل').toList();
        final screenWidth = MediaQuery.of(context).size.width;
        final bool isWide = screenWidth > 800;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top Welcome/Title row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'لوحة التحكم والمتابعة الميدانية',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'متابعة حركة الأطباء، مسافات العيادات المتنقلة، وحالات المرضى اليوم بالمنطقة الوسطى',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    Icon(Icons.flash_on_rounded, color: Colors.amber.shade700, size: 28),
                  ],
                ),
                const SizedBox(height: 24),

                // ── KPI ROW: إحصائيات الشهر، المسافات والوقود، الحيوانات المفحوصة ──
                Flex(
                  direction: isWide ? Axis.horizontal : Axis.vertical,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Card 1: إحصائيات الشهر
                    Expanded(
                      child: _buildKpiBox(
                        title: 'إحصائيات الشهر',
                        items: [
                          {'label': 'إجمالي الزيارات:', 'value': '8 زيارات'},
                          {'label': 'الزيارات المكتملة:', 'value': '1 زيارة'},
                          {'label': 'معدل الإتمام:', 'value': '13%'},
                        ],
                        color: Colors.teal,
                      ),
                    ),
                    if (isWide) const SizedBox(width: 16),
                    if (!isWide) const SizedBox(height: 16),
                    // Card 2: المسافات والوقود
                    Expanded(
                      child: _buildKpiBox(
                        title: 'المسافات والوقود',
                        items: [
                          {'label': 'المسافة الكلية:', 'value': '22 كم'},
                          {'label': 'متوسط المسافة:', 'value': '22 كم'},
                          {'label': 'تقدير الوقود:', 'value': '3 لتر ديزل'},
                        ],
                        color: Colors.orange,
                      ),
                    ),
                    if (isWide) const SizedBox(width: 16),
                    if (!isWide) const SizedBox(height: 16),
                    // Card 3: الحيوانات المفحوصة
                    Expanded(
                      child: _buildKpiBox(
                        title: 'الحيوانات المفحوصة',
                        items: [
                          {'label': 'العدد الكلي:', 'value': '45 رأس'},
                          {'label': 'متوسط كل زيارة:', 'value': '45 رأس'},
                          {'label': 'الإيرادات:', 'value': '1600.00 ريال'},
                        ],
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),

                // ── TODAY'S VISITS LIST ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.schedule_rounded, color: Color(0xFF0F172A), size: 20),
                        SizedBox(width: 8),
                        Text(
                          'جدول زيارات اليوم للعيادة المتنقلة',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ],
                    ),
                    TextButton(
                      onPressed: () => setState(() => _selectedMenu = 'schedule'),
                      child: const Text(
                        'عرض جميع المواعيد',
                        style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: brandPrimary, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                if (todayVisits.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 40.0),
                      child: Text(
                        'جميع الزيارات اليوم مكتملة أو لا توجد زيارات مجدولة.',
                        style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.grey),
                      ),
                    ),
                  )
                else
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: todayVisits.length,
                    itemBuilder: (context, index) {
                      final appt = todayVisits[index];
                      return _buildHubVisitCard(context, appt);
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

    Widget _buildKpiBox({
      required String title,
      required List<Map<String, String>> items,
      required Color color,
    }) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.01),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top title with left-colored line indicator
            Row(
              children: [
                Container(
                  width: 4,
                  height: 16,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Item rows
            ...items.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item['label'] ?? '',
                      style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.black54),
                    ),
                    Text(
                      item['value'] ?? '',
                      style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0F172A)),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      );
    }

    Widget _buildHubVisitCard(BuildContext context, MobileClinicAppointment appt) {
      Color priorityColor = Colors.grey;
      if (appt.priority == 'عاجل') priorityColor = Colors.red;
      if (appt.priority == 'عادي') priorityColor = Colors.blue;
      if (appt.priority == 'روتيني') priorityColor = Colors.green;

      Color statusColor = Colors.blue;
      if (appt.status == 'في الطريق') statusColor = Colors.orange;
      if (appt.status == 'مؤكد') statusColor = Colors.teal;
      if (appt.status == 'مجدول') statusColor = Colors.blueGrey;

      return Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: appt.status == 'في الطريق' ? Colors.red.withValues(alpha: 0.2) : const Color(0xFFE2E8F0),
            width: appt.status == 'في الطريق' ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Time Column
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        appt.time,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${appt.durationMinutes} دقيقة',
                        style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(width: 24),
                  // Details Column
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${appt.farmName} - ${appt.clientName}',
                                style: const TextStyle(fontFamily: 'Cairo', fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: priorityColor.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                appt.priority,
                                style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.bold, color: priorityColor),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: statusColor.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                appt.status,
                                style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.bold, color: statusColor),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          appt.id,
                          style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey),
                        ),
                        const SizedBox(height: 12),
                        // Param line — Wrap prevents overflow on small screens
                        Wrap(
                          spacing: 16,
                          runSpacing: 4,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.location_on_outlined, size: 14, color: Colors.grey),
                                const SizedBox(width: 4),
                                Text(appt.locationArea, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.black54)),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.directions_car_outlined, size: 14, color: Colors.grey),
                                const SizedBox(width: 4),
                                Text('${appt.distanceKm} كم', style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.black54)),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.pets_outlined, size: 14, color: Colors.grey),
                                const SizedBox(width: 4),
                                Text('${appt.animalCount} حيوان', style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.black54)),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.payments_outlined, size: 14, color: Colors.grey),
                                const SizedBox(width: 4),
                                Text('${appt.price} ريال', style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.black54)),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Camel icon
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.pets_rounded, color: Color(0xFF0D9488), size: 22),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: Color(0xFFE2E8F0)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.pin_drop_outlined, size: 16, color: Colors.grey),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          appt.locationAddress,
                          style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.black87),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.medical_services_outlined, size: 16, color: Colors.grey),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'الخدمات: ${appt.services.join('، ')}',
                          style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.black87, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  if (appt.notes.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.notes_rounded, size: 16, color: Colors.grey),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'ملاحظات: ${appt.notes}',
                            style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.redAccent),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const Divider(height: 1, color: Color(0xFFE2E8F0)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('جاري فتح الخريطة لموقع ${appt.farmName}...'),
                          backgroundColor: const Color(0xFF0D9488),
                        ),
                      );
                    },
                    icon: const Icon(Icons.map_outlined, size: 16, color: Color(0xFF0D9488)),
                    label: const Text(
                      'فتح الموقع',
                      style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Color(0xFF0D9488), fontWeight: FontWeight.bold),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF0D9488)),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  if (appt.status == 'مجدول')
                    ElevatedButton.icon(
                      onPressed: () {
                        context.read<ClinicAppointmentCubit>().confirmVisit(appt.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('تم تأكيد موعد الزيارة بنجاح!'), backgroundColor: Colors.teal),
                        );
                      },
                      icon: const Icon(Icons.check, size: 16, color: Colors.white),
                      label: const Text(
                        'تأكيد الزيارة',
                        style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      ),
                    ),
                  if (appt.status == 'مؤكد')
                    ElevatedButton.icon(
                      onPressed: () {
                        context.read<ClinicAppointmentCubit>().startRouting(appt.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('بدأ التوجه نحو المزرعة الآن، بالتوفيق للطاقم!'), backgroundColor: Colors.black87),
                        );
                      },
                      icon: const Icon(Icons.navigation_rounded, size: 16, color: Colors.white),
                      label: const Text(
                        'بدء التوجه',
                        style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0F172A),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      ),
                    ),
                  if (appt.status == 'في الطريق')
                    ElevatedButton.icon(
                      onPressed: () {
                        context.read<ClinicAppointmentCubit>().startExam(appt.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('تم إنهاء الفحص الطبي وتسجيل الحالة كمكتملة!'), backgroundColor: Colors.purple),
                        );
                      },
                      icon: const Icon(Icons.medical_services, size: 16, color: Colors.white),
                      label: const Text(
                        'بدء الفحص',
                        style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      );
    }
}
