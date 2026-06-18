import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/widgets/static_app_bar.dart';
import 'package:sahalat/core/utils/feature_helper.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_state.dart';

import 'package:sahalat/features/equipment_company/presentation/cubit/equipment_cubit.dart';
import 'package:sahalat/features/equipment_company/presentation/cubit/equipment_state.dart';
import 'package:sahalat/features/equipment_company/presentation/cubit/maintenance_cubit.dart';
import 'package:sahalat/features/equipment_company/presentation/cubit/maintenance_state.dart';
import 'package:sahalat/features/equipment_company/domain/entities/maintenance_model.dart';

import 'package:sahalat/features/equipment_company/presentation/widgets/equipment_catalog_view.dart';
import 'package:sahalat/features/equipment_company/presentation/widgets/maintenance_view.dart';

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

class EquipmentCompanyDashboard extends StatefulWidget {
  const EquipmentCompanyDashboard({super.key});

  @override
  State<EquipmentCompanyDashboard> createState() =>
      _EquipmentCompanyDashboardState();
}

class _EquipmentCompanyDashboardState
    extends State<EquipmentCompanyDashboard> {
  String _selectedMenu = 'hub';

  final List<DrawerMenuItem> _menuItems = const [
    DrawerMenuItem(id: 'hub', title: 'لوحة التحكم', icon: Icons.dashboard_outlined, selectedIcon: Icons.dashboard_rounded),
    DrawerMenuItem(id: 'catalog', title: 'كتالوج المعدات', icon: Icons.precision_manufacturing_outlined, selectedIcon: Icons.precision_manufacturing_rounded),
    DrawerMenuItem(id: 'maintenance', title: 'الصيانة والدعم', icon: Icons.build_outlined, selectedIcon: Icons.build_rounded),
    DrawerMenuItem(id: 'financial', title: 'التقارير المالية', icon: Icons.assessment_outlined, selectedIcon: Icons.assessment_rounded),
    DrawerMenuItem(id: 'employees', title: 'الموظفين', icon: Icons.people_alt_outlined, selectedIcon: Icons.people_alt_rounded),
    DrawerMenuItem(id: 'settings', title: 'الإعدادات', icon: Icons.settings_outlined, selectedIcon: Icons.settings_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthCubit>().state;
    final user = authState is Authenticated ? authState.user : null;

    return MultiBlocProvider(
      providers: [
        BlocProvider<EquipmentCubit>(create: (_) => EquipmentCubit()),
        BlocProvider<MaintenanceCubit>(create: (_) => MaintenanceCubit()),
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
            SharedProductPerformance(rank: 1, productName: 'جهاز الموجات فوق الصوتية البيطري', unitsSold: 12, revenue: 624000.00),
            SharedProductPerformance(rank: 2, productName: 'جهاز التخدير البيطري', unitsSold: 8, revenue: 600000.00),
            SharedProductPerformance(rank: 3, productName: 'مجهر بيطري ثنائي العينين', unitsSold: 15, revenue: 127500.00),
            SharedProductPerformance(rank: 4, productName: 'جهاز تحليل كيمياء الدم', unitsSold: 4, revenue: 172000.00),
            SharedProductPerformance(rank: 5, productName: 'طاولة جراحة بيطرية كهربائية', unitsSold: 6, revenue: 108000.00),
          ],
          initialPaymentMethods: const [
            SharedPaymentMethodStat(methodName: 'مدى', percentage: 55, orderCount: 131, color: Color(0xFF3B82F6)),
            SharedPaymentMethodStat(methodName: 'فيزا', percentage: 20, orderCount: 48, color: Color(0xFF10B981)),
            SharedPaymentMethodStat(methodName: 'ماستركارد', percentage: 10, orderCount: 24, color: Color(0xFFF59E0B)),
            SharedPaymentMethodStat(methodName: 'Apple Pay', percentage: 10, orderCount: 24, color: Color(0xFF8B5CF6)),
            SharedPaymentMethodStat(methodName: 'STC Pay', percentage: 5, orderCount: 12, color: Color(0xFFEC4899)),
          ],
        )),
        BlocProvider<SharedEmployeeCubit>(create: (context) => SharedEmployeeCubit(
          availableRoles: const [
            SharedEmployeeRole(
              id: 'serviceEngineer',
              name: 'مهندس صيانة',
              icon: Icons.build_outlined,
              color: Color(0xFF6366F1),
              permissions: ['إدارة التذاكر', 'تحديث الحالة', 'معاينة العقود'],
            ),
            SharedEmployeeRole(
              id: 'serviceTechnician',
              name: 'فني صيانة',
              icon: Icons.settings_applications_outlined,
              color: Color(0xFF0284C7),
              permissions: ['تحديث الحالة'],
            ),
            SharedEmployeeRole(
              id: 'accountant',
              name: 'محاسب',
              icon: Icons.receipt_long_outlined,
              color: Color(0xFFD97706),
              permissions: ['التقارير المالية', 'الفواتير والتسويات'],
            ),
          ],
          initialEmployees: [
            SharedEmployee(
              id: 'EMP-301',
              name: 'م. أحمد السالم',
              roleId: 'serviceEngineer',
              phone: '0512345678',
              email: 'ahmed.salem@sahalat.com',
              isActive: true,
              addedDate: DateTime(2023, 5, 10),
            ),
            SharedEmployee(
              id: 'EMP-302',
              name: 'م. خالد المطيري',
              roleId: 'serviceEngineer',
              phone: '0523456789',
              email: 'khaled.mutairi@sahalat.com',
              isActive: true,
              addedDate: DateTime(2024, 2, 15),
            ),
            SharedEmployee(
              id: 'EMP-303',
              name: 'م. عبد الرحمن الحربي',
              roleId: 'serviceTechnician',
              phone: '0534567890',
              email: 'abdulrahman.harbi@sahalat.com',
              isActive: true,
              addedDate: DateTime(2024, 6, 20),
            ),
            SharedEmployee(
              id: 'EMP-304',
              name: 'سارة القحطاني',
              roleId: 'accountant',
              phone: '0545678901',
              email: 'sara.qahtani@sahalat.com',
              isActive: true,
              addedDate: DateTime(2025, 1, 5),
            ),
          ],
        )),
        BlocProvider<SharedSettingsCubit>(create: (context) => SharedSettingsCubit(
          initialSettings: const StoreSettings(
            storeName: 'شركة المعدات البيطرية المتقدمة',
            businessType: 'بيع وصيانة وتأجير الأجهزة والمعدات الطبية البيطرية',
            email: 'sales@vet-equip.com',
            phone: '+966505050505',
            address: 'الرياض، حي السلي، طريق المدينة المنورة',
            city: 'الرياض',
            district: 'السلي',
            sfdaLicense: 'LIC-EQ-88902-B',
            pharmacistName: '',
            pharmacistLicense: '',
            commercialRegNo: 'CR-EQ-88902',
            vatNumber: '300056123400004',
            workingHours: [
              WorkingHours(day: 'الأحد', openTime: '08:00 AM', closeTime: '06:00 PM', isOpen: true),
              WorkingHours(day: 'الاثنين', openTime: '08:00 AM', closeTime: '06:00 PM', isOpen: true),
              WorkingHours(day: 'الثلاثاء', openTime: '08:00 AM', closeTime: '06:00 PM', isOpen: true),
              WorkingHours(day: 'الأربعاء', openTime: '08:00 AM', closeTime: '06:00 PM', isOpen: true),
              WorkingHours(day: 'الخميس', openTime: '08:00 AM', closeTime: '06:00 PM', isOpen: true),
              WorkingHours(day: 'الجمعة', openTime: '08:00 AM', closeTime: '06:00 PM', isOpen: false),
              WorkingHours(day: 'السبت', openTime: '09:00 AM', closeTime: '04:00 PM', isOpen: true),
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
          final isEquipmentEnabled = FeatureHelper.isModuleEnabled(context, "equipment_company");

          if (!isEquipmentEnabled) {
            return Scaffold(
              appBar: StaticAppBar(
                user: user,
                onLogout: () => context.read<AuthCubit>().logout(),
                isDesktop: isDesktop,
              ),
              body: FeatureHelper.buildDisabledPlaceholder('شركة المعدات'),
            );
          }

          final filteredItems = _menuItems.where((item) {
            if (item.id == 'hub') return true;
            return FeatureHelper.isSubmoduleEnabled(context, "equipment_company", item.id);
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
          case 'catalog':
            return const EquipmentCatalogView();
          case 'maintenance':
            return const MaintenanceView();
          case 'financial':
            return const SharedFinancialReportsView();
          case 'employees':
            return const SharedEmployeeManagementView();
          case 'settings':
            return const SharedSettingsView(
              hasPharmacistFields: false,
              licenseLabel: 'رقم رخصة التشغيل',
            );
          default:
            return _buildHubContent(context);
        }
      }(),
    );
  }

  // ──────────────────────────────────────────
  //  Hub / Dashboard portal
  // ──────────────────────────────────────────
  Widget _buildHubContent(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'لوحة التحكم',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'نظرة شاملة على حركة المعدات والصيانة',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildKpiRow(context),
          const SizedBox(height: 24),
          _buildUpcomingSection(context),
          const SizedBox(height: 24),
          _buildRecentSrCard(context),
          const SizedBox(height: 24),
          _buildStatusDistribution(context),
        ],
      ),
    );
  }

  // ── KPI row ──
  Widget _buildKpiRow(BuildContext context) {
    return BlocBuilder<EquipmentCubit, EquipmentState>(
      builder: (context, eqState) {
        return BlocBuilder<MaintenanceCubit, MaintenanceState>(
          builder: (context, maintState) {
            final totalEquipment = eqState.allEquipment.fold<int>(0, (sum, e) => sum + e.totalQuantity);
            final availableEquipment = eqState.allEquipment.where((e) => e.status == 'متاح').fold<int>(0, (sum, e) => sum + e.availableQuantity);
            final rentedEquipment = eqState.allEquipment.where((e) => e.status == 'مؤجر').fold<int>(0, (sum, e) => sum + e.totalQuantity);

            final totalContracts = maintState.contracts.length;
            final totalContractValue = maintState.contracts.fold<double>(0, (sum, c) => sum + c.contractValue);
            final monthlyRevenue = totalContractValue / 12;

            final totalTickets = maintState.allTickets.length;
            final urgentTickets = maintState.allTickets.where((t) => t.priority == 'عاجل').length;
            final newTickets = maintState.allTickets.where((t) => t.status == 'جديد').length;

            return LayoutBuilder(builder: (context, constraints) {
              final crossCount = constraints.maxWidth > 1000 ? 4 : (constraints.maxWidth > 600 ? 2 : 1);
              return GridView.count(
                crossAxisCount: crossCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: constraints.maxWidth > 1000 ? 1.4 : 1.6,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  // Card 1: إجمالي المعدات
                  _buildPremiumKpiCard(
                    title: 'إجمالي المعدات',
                    value: '$totalEquipment',
                    icon: Icons.inventory_2_outlined,
                    middleWidget: Text(
                      'متاح: $availableEquipment | مؤجر: $rentedEquipment',
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 11,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    bottomWidget: ClipRRect(
                      borderRadius: BorderRadius.circular(2),
                      child: LinearProgressIndicator(
                        value: totalEquipment > 0 ? rentedEquipment / totalEquipment : 0.0,
                        backgroundColor: const Color(0xFFE2E8F0),
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF0F172A)),
                        minHeight: 4,
                      ),
                    ),
                  ),

                  // Card 2: عقود الصيانة النشطة
                  _buildPremiumKpiCard(
                    title: 'عقود الصيانة النشطة',
                    value: '$totalContracts',
                    icon: Icons.build_outlined,
                    middleWidget: Text(
                      'إجمالي القيمة: ${totalContractValue.toStringAsFixed(2)} ريال',
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 11,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    bottomWidget: Row(
                      children: [
                        const Icon(Icons.check_circle_outline_rounded, color: Color(0xFF10B981), size: 12),
                        const SizedBox(width: 4),
                        Text(
                          'من أصل $totalContracts عقد',
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 10,
                            color: Color(0xFF10B981),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Card 3: طلبات الصيانة
                  _buildPremiumKpiCard(
                    title: 'طلبات الصيانة',
                    value: '$totalTickets',
                    icon: Icons.warning_amber_rounded,
                    middleWidget: const SizedBox(height: 14),
                    bottomWidget: Row(
                      children: [
                        if (urgentTickets > 0)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEF4444),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '$urgentTickets عاجل',
                              style: const TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 9,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        if (urgentTickets > 0 && newTickets > 0) const SizedBox(width: 6),
                        if (newTickets > 0)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              border: Border.all(color: const Color(0xFFE2E8F0)),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '$newTickets جديد',
                              style: const TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 9,
                                color: Color(0xFF475569),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  // Card 4: الإيرادات الشهرية
                  _buildPremiumKpiCard(
                    title: 'الإيرادات الشهرية',
                    value: '${monthlyRevenue.toStringAsFixed(2)} ريال',
                    icon: Icons.eco_outlined,
                    middleWidget: const Text(
                      'متوسط من عقود الصيانة',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 11,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    bottomWidget: Row(
                      children: const [
                        Icon(Icons.trending_up_rounded, color: Color(0xFF10B981), size: 12),
                        SizedBox(width: 4),
                        Text(
                          '+12% عن الشهر الماضي',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 10,
                            color: Color(0xFF10B981),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            });
          },
        );
      },
    );
  }

  Widget _buildPremiumKpiCard({
    required String title,
    required String value,
    required IconData icon,
    required Widget middleWidget,
    required Widget bottomWidget,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: const Color(0xFF64748B), size: 18),
              ),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF64748B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 4),
          middleWidget,
          const Spacer(),
          bottomWidget,
        ],
      ),
    );
  }

  Widget _buildUpcomingSection(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    
    Widget buildCard(String title, IconData topIcon, Color iconColor, IconData centerIcon, String centerText) {
      return Container(
        height: 160,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(topIcon, color: iconColor, size: 16),
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(centerIcon, size: 36, color: const Color(0xFF94A3B8)),
                  const SizedBox(height: 8),
                  Text(
                    centerText,
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 11,
                      color: Color(0xFF64748B),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    if (isWide) {
      return Row(
        children: [
          Expanded(
            child: buildCard(
              'صيانة دورية قادمة (30 يوم)',
              Icons.calendar_today_outlined,
              const Color(0xFFF97316),
              Icons.date_range_outlined,
              'لا توجد صيانة مجدولة خلال الشهر القادم',
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: buildCard(
              'ضمانات تنتهي قريباً (60 يوم)',
              Icons.shield_outlined,
              const Color(0xFFEF4444),
              Icons.security_rounded,
              'جميع الضمانات سارية',
            ),
          ),
        ],
      );
    }

    return Column(
      children: [
        buildCard(
          'صيانة دورية قادمة (30 يوم)',
          Icons.calendar_today_outlined,
          const Color(0xFFF97316),
          Icons.date_range_outlined,
          'لا توجد صيانة مجدولة خلال الشهر القادم',
        ),
        const SizedBox(height: 16),
        buildCard(
          'ضمانات تنتهي قريباً (60 يوم)',
          Icons.shield_outlined,
          const Color(0xFFEF4444),
          Icons.security_rounded,
          'جميع الضمانات سارية',
        ),
      ],
    );
  }

  // ── Recent service requests ──
  Widget _buildRecentSrCard(BuildContext context) {
    return BlocBuilder<MaintenanceCubit, MaintenanceState>(
      builder: (context, state) {
        final tickets = state.filteredTickets.take(3).toList();

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.history_toggle_off_outlined,
                          color: Color(0xFF64748B), size: 18),
                      SizedBox(width: 8),
                      Text(
                        'طلبات الدعم الفني الأخيرة',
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
                    onPressed: () =>
                        setState(() => _selectedMenu = 'maintenance'),
                    child: const Text(
                      'عرض الكل',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 12,
                        color: Color(0xFF4F46E5),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (tickets.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'لا توجد طلبات صيانة',
                      style: TextStyle(fontFamily: 'Cairo', color: Colors.black45),
                    ),
                  ),
                )
              else
                Column(
                  children: tickets.map((t) => _buildTicketCard(t)).toList(),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTicketCard(MaintenanceTicket t) {
    final priorityColor = t.priority == 'عاجل'
        ? const Color(0xFFEF4444)
        : t.priority == 'عالي'
            ? const Color(0xFFF97316)
            : const Color(0xFF64748B);
            
    final priorityBg = t.priority == 'عاجل'
        ? const Color(0xFFFEE2E2)
        : t.priority == 'عالي'
            ? const Color(0xFFFFEDD5)
            : const Color(0xFFF1F5F9);

    final statusColor = t.status == 'مكتمل'
        ? const Color(0xFF10B981)
        : t.status == 'قيد التنفيذ'
            ? const Color(0xFF4F46E5)
            : t.status == 'معين'
                ? const Color(0xFFD97706)
                : const Color(0xFF2563EB); // جديد

    final statusBg = t.status == 'مكتمل'
        ? const Color(0xFFECFDF5)
        : t.status == 'قيد التنفيذ'
            ? const Color(0xFFEEF2FF)
            : t.status == 'معين'
                ? const Color(0xFFFEF3C7)
                : const Color(0xFFEFF6FF); // جديد

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      t.id,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: priorityColor,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: priorityBg,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        t.priority,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 9,
                          color: priorityColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  t.equipmentName,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  t.clientName,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 11,
                    color: Color(0xFF64748B),
                  ),
                ),
                if (t.assignedTech.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    'الفني: ${t.assignedTech}',
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 11,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusBg,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              t.status,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: statusColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusDistribution(BuildContext context) {
    return BlocBuilder<EquipmentCubit, EquipmentState>(
      builder: (context, state) {
        final available = state.allEquipment.where((e) => e.status == 'متاح').fold<int>(0, (sum, e) => sum + e.availableQuantity);
        final rented = state.allEquipment.where((e) => e.status == 'مؤجر').fold<int>(0, (sum, e) => sum + e.totalQuantity);
        final maintenance = state.allEquipment.where((e) => e.status == 'تحت الصيانة').fold<int>(0, (sum, e) => sum + e.totalQuantity - e.availableQuantity);
        const sold = 0;

        Widget buildDistCard(String label, String value, Color color, Color bg, Color border) {
          return Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: border, width: 1),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 11,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          );
        }

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'توزيع حالة المعدات',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 600;
                  final itemW = isWide ? (constraints.maxWidth - 36) / 4 : double.infinity;

                  final items = [
                    MapEntry('متاح', buildDistCard('متاح', '$available', const Color(0xFF10B981), const Color(0xFFECFDF5), const Color(0xFFD1FAE5))),
                    MapEntry('مؤجر', buildDistCard('مؤجر', '$rented', const Color(0xFF2563EB), const Color(0xFFEFF6FF), const Color(0xFFDBEAFE))),
                    MapEntry('تحت الصيانة', buildDistCard('تحت الصيانة', '$maintenance', const Color(0xFFD97706), const Color(0xFFFEF3C7), const Color(0xFFFDE68A))),
                    MapEntry('مباع', buildDistCard('مباع', '$sold', const Color(0xFF64748B), const Color(0xFFF8FAFC), const Color(0xFFE2E8F0))),
                  ];

                  if (isWide) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: items.map((e) => SizedBox(width: itemW, child: e.value)).toList(),
                    );
                  }

                  return Column(
                    children: items.map((e) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: SizedBox(width: double.infinity, child: e.value),
                    )).toList(),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
