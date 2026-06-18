import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/feature_helper.dart';
import 'package:sahalat/core/widgets/custom_drawer.dart';
import 'package:sahalat/core/widgets/static_app_bar.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_state.dart';

import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_tools_cubit.dart';
import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_orders_cubit.dart';
import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_delivery_cubit.dart';
import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_promotion_cubit.dart';

import 'package:sahalat/features/agricultural_tools/presentation/widgets/agri_tools_view.dart';
import 'package:sahalat/features/agricultural_tools/presentation/widgets/agri_orders_view.dart';
import 'package:sahalat/features/agricultural_tools/presentation/widgets/agri_delivery_orders_view.dart';
import 'package:sahalat/features/agricultural_tools/presentation/widgets/agri_promotions_view.dart';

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

class AgriculturalToolsDashboard extends StatefulWidget {
  const AgriculturalToolsDashboard({super.key});

  @override
  State<AgriculturalToolsDashboard> createState() => _AgriculturalToolsDashboardState();
}

class _AgriculturalToolsDashboardState extends State<AgriculturalToolsDashboard> {
  String _selectedMenu = 'hub'; // Default is the Console Hub / Dashboard

  // Distinct branding colors for Agricultural Tools
  static const Color brandPrimary = Color(0xFF2563EB); // Blue
  static const Color brandLight = Color(0xFFEFF6FF);

  final List<DrawerMenuItem> _menuItems = const [
    DrawerMenuItem(id: 'hub', title: 'لوحة التحكم', icon: Icons.dashboard_outlined, selectedIcon: Icons.dashboard_rounded),
    DrawerMenuItem(id: 'tools', title: 'الأدوات الزراعية', icon: Icons.agriculture_outlined, selectedIcon: Icons.agriculture_rounded),
    DrawerMenuItem(id: 'orders', title: 'الطلبات', icon: Icons.shopping_cart_outlined, selectedIcon: Icons.shopping_cart_rounded),
    DrawerMenuItem(id: 'delivery', title: 'المندوبين', icon: Icons.local_shipping_outlined, selectedIcon: Icons.local_shipping_rounded),
    DrawerMenuItem(id: 'finance', title: 'التقارير المالية', icon: Icons.analytics_outlined, selectedIcon: Icons.analytics_rounded),
    DrawerMenuItem(id: 'employees', title: 'الموظفين', icon: Icons.people_alt_outlined, selectedIcon: Icons.people_alt_rounded),
    DrawerMenuItem(id: 'promotions', title: 'التسويق والعروض', icon: Icons.local_offer_outlined, selectedIcon: Icons.local_offer_rounded),
    DrawerMenuItem(id: 'settings', title: 'الإعدادات', icon: Icons.settings_outlined, selectedIcon: Icons.settings_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthCubit>().state;
    final user = authState is Authenticated ? authState.user : null;
  //  final screenWidth = MediaQuery.of(context).size.width;

    return MultiBlocProvider(
      providers: [
        BlocProvider<AgriToolsCubit>(create: (context) => AgriToolsCubit()),
        BlocProvider<AgriOrdersCubit>(create: (context) => AgriOrdersCubit()),
        BlocProvider<AgriDeliveryCubit>(create: (context) => AgriDeliveryCubit()),
        BlocProvider<AgriPromotionCubit>(create: (context) => AgriPromotionCubit()),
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
            SharedProductPerformance(rank: 1, productName: 'فأس تقليم أشجار - رأس مزدوج', unitsSold: 156, revenue: 10140),
            SharedProductPerformance(rank: 2, productName: 'خرطوم ري قابل للتمدد - 30 متر', unitsSold: 98, revenue: 11760),
            SharedProductPerformance(rank: 3, productName: 'معول حفر - مقبض خشبي', unitsSold: 145, revenue: 5075),
            SharedProductPerformance(rank: 4, productName: 'رشاش ري دوار - تغطية 360 درجة', unitsSold: 78, revenue: 6630),
            SharedProductPerformance(rank: 5, productName: 'منجل حصاد قمح - شفرة فولاذية', unitsSold: 234, revenue: 10530),
          ],
          initialPaymentMethods: const [
            SharedPaymentMethodStat(methodName: 'مدى', percentage: 40, orderCount: 2, color: Color(0xFF3B82F6)),
            SharedPaymentMethodStat(methodName: 'Apple Pay', percentage: 20, orderCount: 1, color: Color(0xFF8B5CF6)),
            SharedPaymentMethodStat(methodName: 'STC Pay', percentage: 20, orderCount: 1, color: Color(0xFF10B981)),
            SharedPaymentMethodStat(methodName: 'ماستركارد', percentage: 20, orderCount: 1, color: Color(0xFFF59E0B)),
          ],
        )),
        BlocProvider<SharedEmployeeCubit>(create: (context) => SharedEmployeeCubit(
          availableRoles: const [
            SharedEmployeeRole(
              id: 'systemAdmin',
              name: 'مدير النظام',
              icon: Icons.admin_panel_settings_outlined,
              color: Color(0xFF7C3AED),
              permissions: ['جميع الصلاحيات'],
            ),
            SharedEmployeeRole(
              id: 'warehouseManager',
              name: 'مدير المخزون',
              icon: Icons.inventory_2_outlined,
              color: Color(0xFF0284C7),
              permissions: ['إدارة المنتجات والمخزون', 'إضافة وتعديل المنتجات'],
            ),
            SharedEmployeeRole(
              id: 'ordersOfficer',
              name: 'موظف الطلبات',
              icon: Icons.shopping_cart_outlined,
              color: Color(0xFF059669),
              permissions: ['معالجة الطلبات', 'التواصل مع العملاء'],
            ),
            SharedEmployeeRole(
              id: 'accountant',
              name: 'محاسب',
              icon: Icons.receipt_long_outlined,
              color: Color(0xFFD97706),
              permissions: ['عرض التقارير المالية', 'طباعة الفواتير'],
            ),
          ],
          initialEmployees: [
            SharedEmployee(
              id: '1',
              name: 'عبدالرحمن أحمد',
              roleId: 'systemAdmin',
              email: 'admin@sahalat-agri.com',
              phone: '+966501234567',
              addedDate: DateTime(2024, 2, 15),
              lastLogin: DateTime.now().subtract(const Duration(hours: 2)),
              isActive: true,
            ),
            SharedEmployee(
              id: '2',
              name: 'فاطمة علي',
              roleId: 'ordersOfficer',
              email: 'orders@sahalat-agri.com',
              phone: '+966503456789',
              addedDate: DateTime(2024, 2, 15),
              lastLogin: DateTime.now().subtract(const Duration(minutes: 5)),
              isActive: true,
            ),
            SharedEmployee(
              id: '3',
              name: 'يوسف خالد',
              roleId: 'accountant',
              email: 'accounting@sahalat-agri.com',
              phone: '+966504567890',
              addedDate: DateTime(2024, 3, 8),
              lastLogin: DateTime.now().subtract(const Duration(hours: 3)),
              isActive: true,
            ),
          ],
        )),
        BlocProvider<SharedSettingsCubit>(create: (context) => SharedSettingsCubit(
          initialSettings: const StoreSettings(
            storeName: 'مركز الأدوات الزراعية والمعدات الحديثة',
            businessType: 'مؤسسة معدات زراعية',
            email: 'agri@sahalat.com',
            phone: '+966503333333',
            address: 'طريق التخصصي حي النرجس',
            city: 'الرياض',
            district: 'النرجس',
            sfdaLicense: '',
            pharmacistName: '',
            pharmacistLicense: '',
            commercialRegNo: '1010333333',
            vatNumber: 'VAT-333333',
            workingHours: [
              WorkingHours(day: 'الأحد', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الاثنين', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الثلاثاء', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الأربعاء', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الخميس', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الجمعة', openTime: '04:00 PM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'السبت', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
            ],
            coverageAreas: ['النرجس', 'الملقا', 'الياسمين', 'العارض'],
            paymentMethods: [
              PaymentMethod(id: 'mada', name: 'مدى', description: 'بطاقات مدى السعودية', iconPath: '💳', isEnabled: true),
              PaymentMethod(id: 'visa', name: 'فيزا', description: 'بطاقات فيزا العالمية', iconPath: '💳', isEnabled: true),
              PaymentMethod(id: 'mastercard', name: 'ماستركارد', description: 'بطاقات ماستركارد العالمية', iconPath: '💳', isEnabled: true),
              PaymentMethod(id: 'applepay', name: 'Apple Pay', description: 'الدفع عبر أجهزة Apple', iconPath: '🍎', isEnabled: true),
              PaymentMethod(id: 'stcpay', name: 'STC Pay', description: 'المنصة الرقمية STC', iconPath: '📱', isEnabled: true),
            ],
            hyperPayEntityId: '8ac7e4ca...',
            hyperPayToken: '0GF9DE8Y2E...',
          ),
        )),
      ],
      child: Builder(
        builder: (context) {
          final bool isDesktop = MediaQuery.of(context).size.width > 900;
          final isAgriEnabled = FeatureHelper.isModuleEnabled(context, "agricultural_tools");

          if (!isAgriEnabled) {
            return Scaffold(
              appBar: StaticAppBar(
                user: user,
                onLogout: () => context.read<AuthCubit>().logout(),
                isDesktop: isDesktop,
              ),
              body: FeatureHelper.buildDisabledPlaceholder('الأدوات الزراعية'),
            );
          }

          final filteredItems = _menuItems.where((item) {
            if (item.id == 'hub') return true;
            return FeatureHelper.isSubmoduleEnabled(context, "agricultural_tools", item.id);
          }).toList();

          final activeMenu = (filteredItems.any((item) => item.id == _selectedMenu))
              ? _selectedMenu
              : 'hub';

          return Scaffold(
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
            body: Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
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
      child: activeMenu == 'hub'
          ? _buildHubPortalContent(context)
          : _buildSpokeDetailContent(context, activeMenu),
    );
  }

  Widget _buildHubPortalContent(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'لوحة التحكم - الأدوات الزراعية',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'نظرة شاملة على مبيعات الأدوات الزراعية والطلبات والمخزون',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildStatsGrid(),
          const SizedBox(height: 24),
          _buildRow2(),
          const SizedBox(height: 24),
          _buildRow3(),
          const SizedBox(height: 24),
          _buildDailySalesChartCard(),
        ],
      ),
    );
  }

  Widget _buildSpokeDetailContent(BuildContext context, String activeMenu) {
    String title = '';
    Widget child = const SizedBox.shrink();

    switch (activeMenu) {
      case 'tools':
        title = 'إدارة المعدات والمنتجات';
        child = const AgriToolsView();
        break;
      case 'orders':
        title = 'معالجة طلبات العملاء';
        child = const AgriOrdersView();
        break;
      case 'delivery':
        title = 'الشحن والمندوبين';
        child = const AgriDeliveryOrdersView();
        break;
      case 'finance':
        title = 'التقارير المالية والأرباح';
        child = const SharedFinancialReportsView();
        break;
      case 'employees':
        title = 'سجلات الكوادر والموظفين';
        child = const SharedEmployeeManagementView();
        break;
      case 'promotions':
        title = 'العروض والحملات التسويقية';
        child = const AgriPromotionsView();
        break;
      case 'settings':
        title = 'إعدادات المنشأة التجارية';
        child = const SharedSettingsView(
          hasPharmacistFields: false,
          licenseLabel: 'السجل التجاري',
        );
        break;
    }

    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFFF1F5F9),
              border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0), width: 1)),
            ),
            child: Row(
              children: [
                ActionChip(
                  avatar: const Icon(Icons.arrow_back_rounded, size: 16, color: brandPrimary),
                  label: const Text('العودة للوحة التحكم', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold, color: brandPrimary)),
                  onPressed: () => setState(() => _selectedMenu = 'hub'),
                  backgroundColor: brandLight,
                  side: BorderSide.none,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                const SizedBox(width: 12),
                const Icon(Icons.chevron_left_rounded, color: Colors.grey, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          Expanded(child: child),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return GridView.count(
      crossAxisCount: MediaQuery.of(context).size.width > 1200 ? 4 : 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.6,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: [
        _buildStatCard(
          title: 'إجمالي المبيعات الشهرية',
          value: '156,800 ر.س',
          subtext: '+18% من الشهر الماضي',
          icon: Icons.language_rounded,
          iconColor: brandPrimary,
          iconBgColor: brandLight,
          subtextColor: const Color(0xFF10B981),
        ),
        _buildStatCard(
          title: 'الطلبات النشطة',
          value: '23 طلب',
          subtext: 'منها 3 طلبات عاجلة',
          icon: Icons.shopping_cart_outlined,
          iconColor: brandPrimary,
          iconBgColor: brandLight,
          subtextColor: Colors.grey,
        ),
        _buildStatCard(
          title: 'نسبة المبيعات الموسمية',
          value: '65%',
          subtext: 'صيف: 45,000 * شتاء: 38,000',
          icon: Icons.calendar_today_outlined,
          iconColor: brandPrimary,
          iconBgColor: brandLight,
          subtextColor: Colors.grey,
        ),
        _buildStatCard(
          title: 'العملاء النشطين',
          value: '87 عميل',
          subtext: 'مزارعون ومشاريع زراعية',
          icon: Icons.people_outline_rounded,
          iconColor: brandPrimary,
          iconBgColor: brandLight,
          subtextColor: Colors.grey,
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String subtext,
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required Color subtextColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.01),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF64748B),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(icon, color: iconColor, size: 16),
              ),
            ],
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtext,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: subtextColor,
            ),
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
          Expanded(flex: 4, child: _buildSeasonalToolsCard()),
          const SizedBox(width: 16),
          Expanded(flex: 6, child: _buildUrgentOrdersCard()),
        ],
      );
    }
    return Column(
      children: [
        _buildSeasonalToolsCard(),
        const SizedBox(height: 16),
        _buildUrgentOrdersCard(),
      ],
    );
  }

  Widget _buildSeasonalToolsCard() {
    return Container(
      height: 380,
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
              Icon(Icons.bar_chart_rounded, color: brandPrimary, size: 18),
              SizedBox(width: 8),
              Text(
                'الأدوات الأكثر طلباً حسب الموسم',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSeasonalToolItem(
                  rank: '1#',
                  name: 'مقس تقليم احترافي',
                  price: '8,580 ر.س',
                  quantity: '156 قطعة',
                  progress: 0.85,
                  seasonIcon: Icons.ac_unit_rounded,
                  seasonColor: const Color(0xFF3B82F6),
                ),
                _buildSeasonalToolItem(
                  rank: '2#',
                  name: 'خرطوم ري قابل للتمدد',
                  price: '11,760 ر.س',
                  quantity: '98 قطعة',
                  progress: 0.55,
                  seasonIcon: Icons.wb_sunny_rounded,
                  seasonColor: const Color(0xFFF97316),
                ),
                _buildSeasonalToolItem(
                  rank: '3#',
                  name: 'معول حفر',
                  price: '5,075 ر.س',
                  quantity: '145 قطعة',
                  progress: 0.45,
                  seasonIcon: null,
                  seasonColor: Colors.transparent,
                ),
                _buildSeasonalToolItem(
                  rank: '4#',
                  name: 'رشاش ري دوار',
                  price: '6,630 ر.س',
                  quantity: '78 قطعة',
                  progress: 0.35,
                  seasonIcon: Icons.wb_sunny_rounded,
                  seasonColor: const Color(0xFFF97316),
                ),
                _buildSeasonalToolItem(
                  rank: '5#',
                  name: 'قفازات زراعية',
                  price: '5,850 ر.س',
                  quantity: '234 قطعة',
                  progress: 0.95,
                  seasonIcon: null,
                  seasonColor: Colors.transparent,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeasonalToolItem({
    required String rank,
    required String name,
    required String price,
    required String quantity,
    required double progress,
    required IconData? seasonIcon,
    required Color seasonColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(
                  rank,
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey),
                ),
                const SizedBox(width: 6),
                Text(
                  name,
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                ),
                if (seasonIcon != null) ...[
                  const SizedBox(width: 6),
                  Icon(seasonIcon, color: seasonColor, size: 13),
                ],
              ],
            ),
            Row(
              children: [
                Text(
                  price,
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                ),
                const SizedBox(width: 8),
                Text(
                  quantity,
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 5,
            backgroundColor: const Color(0xFFF1F5F9),
            valueColor: const AlwaysStoppedAnimation(Color(0xFF0F172A)),
          ),
        ),
      ],
    );
  }

  Widget _buildUrgentOrdersCard() {
    return Container(
      height: 380,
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
              Icon(Icons.warning_amber_rounded, color: Color(0xFFEF4444), size: 18),
              SizedBox(width: 8),
              Text(
                'الطلبات العاجلة للمواسم الزراعية',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildUrgentOrderItem(
                  title: 'مشروع الزراعة الحديثة',
                  badgeText: 'عاجل',
                  badgeColor: const Color(0xFFDC2626),
                  desc: 'معدات ري كاملة + أدوات حراثة',
                  deliveryDate: 'موعد التسليم: 2025/11/5',
                  seasonIcon: Icons.wb_sunny_rounded,
                  seasonColor: const Color(0xFFF97316),
                  seasonBgColor: const Color(0xFFFFF7ED),
                ),
                _buildUrgentOrderItem(
                  title: 'جمعية المزارعين التعاونية',
                  badgeText: 'عاجل',
                  badgeColor: const Color(0xFFDC2626),
                  desc: 'طلب جملة - أدوات متنوعة',
                  deliveryDate: 'موعد التسليم: 2025/11/6',
                  seasonIcon: Icons.calendar_today_rounded,
                  seasonColor: const Color(0xFF10B981),
                  seasonBgColor: const Color(0xFFECFDF5),
                ),
                _buildUrgentOrderItem(
                  title: 'مزرعة العضوية - محمد القحطاني',
                  badgeText: 'متوسط',
                  badgeColor: const Color(0xFF64748B),
                  desc: 'معدات تقليم + أدوات وقاية',
                  deliveryDate: 'موعد التسليم: 2025/11/7',
                  seasonIcon: Icons.ac_unit_rounded,
                  seasonColor: const Color(0xFF3B82F6),
                  seasonBgColor: const Color(0xFFEFF6FF),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUrgentOrderItem({
    required String title,
    required String badgeText,
    required Color badgeColor,
    required String desc,
    required String deliveryDate,
    required IconData seasonIcon,
    required Color seasonColor,
    required Color seasonBgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: seasonBgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(seasonIcon, color: seasonColor, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0F172A)),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: badgeColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        badgeText,
                        style: TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.bold, color: badgeColor),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Color(0xFF64748B)),
                ),
                const SizedBox(height: 2),
                Text(
                  deliveryDate,
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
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
          Expanded(flex: 4, child: _buildSeasonalAnalysisCard()),
          const SizedBox(width: 16),
          Expanded(flex: 6, child: _buildStockWarningsCard()),
        ],
      );
    }
    return Column(
      children: [
        _buildSeasonalAnalysisCard(),
        const SizedBox(height: 16),
        _buildStockWarningsCard(),
      ],
    );
  }

  Widget _buildSeasonalAnalysisCard() {
    return Container(
      height: 380,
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
              Icon(Icons.calendar_month_rounded, color: Color(0xFF10B981), size: 18),
              SizedBox(width: 8),
              Text(
                'التحليل الموسمي للمبيعات',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSeasonalAnalysisBlock(
                  seasonName: 'موسم الصيف',
                  seasonIcon: Icons.wb_sunny_rounded,
                  seasonColor: const Color(0xFFF97316),
                  seasonBgColor: const Color(0xFFFFF7ED),
                  percentage: '45%',
                  category: 'الفئة الأكثر طلباً: أدوات الري',
                  tags: ['خرطوم ري', 'رشاش ري دوار', 'مضخة ري'],
                ),
                _buildSeasonalAnalysisBlock(
                  seasonName: 'موسم الشتاء',
                  seasonIcon: Icons.ac_unit_rounded,
                  seasonColor: const Color(0xFF3B82F6),
                  seasonBgColor: const Color(0xFFEFF6FF),
                  percentage: '38%',
                  category: 'الفئة الأكثر طلباً: معدات التقليم',
                  tags: ['مقس تقليم', 'فأس تقليم', 'منشار تقليم'],
                ),
                _buildSeasonalAnalysisBlock(
                  seasonName: 'موسم الربيع',
                  seasonIcon: Icons.grass_rounded,
                  seasonColor: const Color(0xFF10B981),
                  seasonBgColor: const Color(0xFFECFDF5),
                  percentage: '52%',
                  category: 'الفئة الأكثر طلباً: أدوات الحراثة',
                  tags: ['معول', 'مجرفة', 'شوكة حراثة'],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeasonalAnalysisBlock({
    required String seasonName,
    required IconData seasonIcon,
    required Color seasonColor,
    required Color seasonBgColor,
    required String percentage,
    required String category,
    required List<String> tags,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: seasonBgColor.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: seasonBgColor, width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: seasonColor.withValues(alpha: 0.3)),
            ),
            child: Text(
              '$percentage+',
              style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold, color: seasonColor),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(seasonIcon, color: seasonColor, size: 14),
                    const SizedBox(width: 6),
                    Text(
                      seasonName,
                      style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF0F172A)),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  category,
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Color(0xFF64748B)),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: tags.map((t) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Text(
                      t,
                      style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, color: Color(0xFF0F172A)),
                    ),
                  )).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStockWarningsCard() {
    return Container(
      height: 380,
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
              Icon(Icons.warning_amber_rounded, color: Color(0xFFEF4444), size: 18),
              SizedBox(width: 8),
              Text(
                'تنبيهات نفاد المخزون للأدوات الأساسية',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStockWarningItem(
                  category: 'آلات زراعية',
                  name: 'محرك رش زراعي - بنزين 2 حصان',
                  stockDesc: 'المخزون الحالي: 20 | الحد الأدنى: 25',
                  recommendation: 'يُنصح بطلب: 30 قطعة',
                ),
                _buildStockWarningItem(
                  category: 'آلات زراعية',
                  name: 'مضخة غاطسة للآبار - 3 حصان',
                  stockDesc: 'المخزون الحالي: 15 | الحد الأدنى: 20',
                  recommendation: 'يُنصح بطلب: 25 قطعة',
                ),
                _buildStockWarningItem(
                  category: 'مجموعات',
                  name: 'مجموعة أدوات تقليم احترافية',
                  stockDesc: 'المخزون الحالي: 30 | الحد الأدنى: 40',
                  recommendation: 'يُنصح بطلب: 50 قطعة',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStockWarningItem({
    required String category,
    required String name,
    required String stockDesc,
    required String recommendation,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF7ED),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: const Color(0xFFFFEDD5)),
            ),
            child: Text(
              category,
              style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, fontWeight: FontWeight.bold, color: Color(0xFFEA580C)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF0F172A)),
                ),
                const SizedBox(height: 4),
                Text(
                  stockDesc,
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Color(0xFF64748B)),
                ),
                const SizedBox(height: 2),
                Text(
                  recommendation,
                  style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold, color: brandPrimary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailySalesChartCard() {
    final List<double> dailySales = [4200, 5800, 3900, 6200, 8100, 5200, 7000];
    final List<String> weekDays = ['السبت', 'الأحد', 'الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة'];

    return Container(
      height: 320,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'حركة المبيعات اليومية للأدوات',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: CustomPaint(
              size: Size.infinite,
              painter: CurvedSalesChartPainter(dailySales, weekDays),
            ),
          ),
        ],
      ),
    );
  }
}

class CurvedSalesChartPainter extends CustomPainter {
  final List<double> values;
  final List<String> labels;

  CurvedSalesChartPainter(this.values, this.labels);

  @override
  void paint(Canvas canvas, Size size) {
    final double leftPadding = 40.0;
    final double bottomPadding = 25.0;
    final double chartWidth = size.width - leftPadding;
    final double chartHeight = size.height - bottomPadding;

    final gridPaint = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final linePaint = Paint()
      ..color = const Color(0xFF2563EB)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final dotPaint = Paint()
      ..color = const Color(0xFF2563EB)
      ..style = PaintingStyle.fill;

    final whitePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final fillPaint = Paint()
      ..style = PaintingStyle.fill;

    final double maxVal = 10000.0;
    final int gridSteps = 4;

    for (int i = 0; i <= gridSteps; i++) {
      final val = (maxVal / gridSteps) * i;
      final y = chartHeight - (val / maxVal) * chartHeight;
      
      canvas.drawLine(Offset(leftPadding, y), Offset(size.width, y), gridPaint);

      final tp = TextPainter(
        text: TextSpan(
          text: '${val.toInt()}',
          style: const TextStyle(fontSize: 10, color: Color(0xFF64748B), fontFamily: 'Cairo'),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(leftPadding - tp.width - 8, y - tp.height / 2));
    }

    final double segmentWidth = chartWidth / (labels.length - 1);
    final List<Offset> points = [];

    for (int i = 0; i < labels.length; i++) {
      final x = leftPadding + i * segmentWidth;
      final y = chartHeight - (values[i] / maxVal) * chartHeight;
      points.add(Offset(x, y));

      final tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: const TextStyle(fontSize: 10, color: Color(0xFF64748B), fontFamily: 'Cairo'),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(x - tp.width / 2, chartHeight + 6));
    }

    final path = Path();
    path.moveTo(points[0].dx, points[0].dy);
    for (int i = 0; i < points.length - 1; i++) {
      final p1 = points[i];
      final p2 = points[i + 1];
      final cp1 = Offset(p1.dx + (p2.dx - p1.dx) / 2, p1.dy);
      final cp2 = Offset(p1.dx + (p2.dx - p1.dx) / 2, p2.dy);
      path.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, p2.dx, p2.dy);
    }

    final fillPath = Path.from(path);
    fillPath.lineTo(points.last.dx, chartHeight);
    fillPath.lineTo(points.first.dx, chartHeight);
    fillPath.close();

    final gradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        const Color(0xFF2563EB).withValues(alpha: 0.15),
        const Color(0xFF2563EB).withValues(alpha: 0.0),
      ],
    );
    fillPaint.shader = gradient.createShader(Rect.fromLTRB(leftPadding, 0, size.width, chartHeight));
    canvas.drawPath(fillPath, fillPaint);

    canvas.drawPath(path, linePaint);

    for (int i = 0; i < points.length; i++) {
      canvas.drawCircle(points[i], 5.0, dotPaint);
      canvas.drawCircle(points[i], 3.0, whitePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
