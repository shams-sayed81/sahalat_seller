import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/settings/models/settings_models.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/core/utils/feature_helper.dart';
import 'package:sahalat/core/widgets/custom_drawer.dart';
import 'package:sahalat/core/widgets/static_app_bar.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_state.dart';

import 'package:sahalat/features/feed_company/domain/entities/feed_product.dart';

import 'package:sahalat/features/feed_company/presentation/cubit/feed_company_cubit.dart';
import 'package:sahalat/features/feed_company/presentation/cubit/feed_company_state.dart';
import 'package:sahalat/features/feed_company/presentation/cubit/feed_orders_cubit.dart';
import 'package:sahalat/features/feed_company/presentation/cubit/feed_orders_state.dart';
import 'package:sahalat/features/feed_company/presentation/cubit/feed_delivery_cubit.dart';
import 'package:sahalat/features/feed_company/presentation/cubit/feed_delivery_state.dart';
import 'package:sahalat/features/feed_company/presentation/cubit/feed_promotion_cubit.dart';

import 'package:sahalat/features/feed_company/presentation/widgets/feed_product_card.dart';
import 'package:sahalat/features/feed_company/presentation/widgets/feed_product_form_dialog.dart';
import 'package:sahalat/features/feed_company/presentation/widgets/feed_order_card.dart';
import 'package:sahalat/features/feed_company/presentation/widgets/feed_invoice_dialog.dart';
import 'package:sahalat/features/feed_company/presentation/widgets/feed_live_tracking_view.dart';
import 'package:sahalat/features/feed_company/presentation/widgets/feed_delivery_orders_view.dart';
import 'package:sahalat/features/feed_company/presentation/widgets/feed_promotions_view.dart';

import 'package:sahalat/features/shared/domain/entities/shared_employee.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_employee_cubit.dart';
import 'package:sahalat/features/shared/presentation/widgets/shared_employee_management_view.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_settings_cubit.dart';
import 'package:sahalat/features/shared/presentation/widgets/shared_settings_view.dart';
import 'package:sahalat/features/shared/domain/entities/shared_financial.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_financial_cubit.dart';
import 'package:sahalat/features/shared/presentation/widgets/shared_financial_reports_view.dart';


class FeedCompanyDashboard extends StatefulWidget {
  const FeedCompanyDashboard({super.key});

  @override
  State<FeedCompanyDashboard> createState() => _FeedCompanyDashboardState();
}

class _FeedCompanyDashboardState extends State<FeedCompanyDashboard> {
  String _selectedMenu = 'لوحة التحكم';

  // Warm amber branding for feed company
  static const Color brandPrimary = Color(0xFFD97706); // Amber
  static const Color brandLight = Color(0xFFFEF3C7);   // Warm Yellow

  final List<DrawerMenuItem> _menuItems = const [
    DrawerMenuItem(
      id: 'لوحة التحكم',
      title: 'لوحة التحكم',
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard_rounded,
    ),
    DrawerMenuItem(
      id: 'المخزون والمنتجات',
      title: 'المخزون والمنتجات',
      icon: Icons.inventory_2_outlined,
      selectedIcon: Icons.inventory_2_rounded,
    ),
    DrawerMenuItem(
      id: 'الطلبات',
      title: 'الطلبات',
      icon: Icons.shopping_cart_outlined,
      selectedIcon: Icons.shopping_cart_rounded,
    ),
    DrawerMenuItem(
      id: 'المندوبين',
      title: 'المندوبين',
      icon: Icons.local_shipping_outlined,
      selectedIcon: Icons.local_shipping_rounded,
    ),
    DrawerMenuItem(
      id: 'التقارير المالية',
      title: 'التقارير المالية',
      icon: Icons.analytics_outlined,
      selectedIcon: Icons.analytics_rounded,
    ),
    DrawerMenuItem(
      id: 'الموظفين',
      title: 'الموظفين',
      icon: Icons.people_alt_outlined,
      selectedIcon: Icons.people_alt_rounded,
    ),
    DrawerMenuItem(
      id: 'التسويق والعروض',
      title: 'التسويق والعروض',
      icon: Icons.local_offer_outlined,
      selectedIcon: Icons.local_offer_rounded,
    ),
    DrawerMenuItem(
      id: 'الإعدادات',
      title: 'الإعدادات',
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthCubit>().state;
    final user = authState is Authenticated ? authState.user : null;

    return MultiBlocProvider(
      providers: [
        BlocProvider<FeedCompanyCubit>(create: (context) => FeedCompanyCubit()),
        BlocProvider<FeedOrdersCubit>(create: (context) => FeedOrdersCubit()),
        BlocProvider<FeedDeliveryCubit>(create: (context) => FeedDeliveryCubit()),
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
            SharedProductPerformance(rank: 1, productName: 'أعلاف مركزة للأبقار - 50 كجم', unitsSold: 98, revenue: 18130),
            SharedProductPerformance(rank: 2, productName: 'فيتامينات متعددة للماشية', unitsSold: 142, revenue: 17040),
            SharedProductPerformance(rank: 3, productName: 'أموكسيسيلين 500 مجم', unitsSold: 156, revenue: 11700),
            SharedProductPerformance(rank: 4, productName: 'علاج الطفيليات الخارجية', unitsSold: 87, revenue: 7395),
            SharedProductPerformance(rank: 5, productName: 'محقنة بيطرية 5 مل', unitsSold: 542, revenue: 1355),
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
              email: 'admin@feedcompany.sa',
              phone: '+966501234567',
              addedDate: DateTime(2024, 2, 15),
              lastLogin: DateTime.now().subtract(const Duration(hours: 2)),
              isActive: false,
            ),
            SharedEmployee(
              id: '2',
              name: 'فاطمة علي',
              roleId: 'ordersOfficer',
              email: 'orders@feedcompany.sa',
              phone: '+966503456789',
              addedDate: DateTime(2024, 2, 15),
              lastLogin: DateTime.now().subtract(const Duration(minutes: 5)),
              isActive: true,
            ),
            SharedEmployee(
              id: '3',
              name: 'يوسف خالد',
              roleId: 'accountant',
              email: 'accounting@feedcompany.sa',
              phone: '+966504567890',
              addedDate: DateTime(2024, 3, 8),
              lastLogin: DateTime.now().subtract(const Duration(hours: 3)),
              isActive: true,
            ),
          ],
        )),
        BlocProvider<FeedPromotionCubit>(create: (context) => FeedPromotionCubit()),
        BlocProvider<SharedSettingsCubit>(create: (context) => SharedSettingsCubit(
          initialSettings: const StoreSettings(
            storeName: 'شركة الأعلاف المتميزة',
            businessType: 'شركة أعلاف',
            email: 'feed@sahalat.com',
            phone: '+966502222222',
            address: 'شارع الملك عبدالعزيز حي الملز',
            city: 'الرياض',
            district: 'الملز',
            sfdaLicense: '',
            pharmacistName: '',
            pharmacistLicense: '',
            commercialRegNo: '1010222222',
            vatNumber: 'VAT-222222',
            workingHours: [
              WorkingHours(day: 'الأحد', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الاثنين', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الثلاثاء', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الأربعاء', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الخميس', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الجمعة', openTime: '03:00 PM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'السبت', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
            ],
            coverageAreas: ['الملز', 'النسيم', 'السلي'],
            paymentMethods: [
              PaymentMethod(id: 'mada', name: 'مدى', description: 'بطاقات مدى السعودية', iconPath: '💳', isEnabled: true),
              PaymentMethod(id: 'visa', name: 'فيزا', description: 'بطاقات فيزا العالمية', iconPath: '💳', isEnabled: true),
              PaymentMethod(id: 'mastercard', name: 'ماستركارد', description: 'بطاقات ماستركارد العالمية', iconPath: '💳', isEnabled: true),
              PaymentMethod(id: 'amex', name: 'أمريكان إكسبرس', description: 'AMEX', iconPath: '💳', isEnabled: true),
              PaymentMethod(id: 'applepay', name: 'Apple Pay', description: 'الدفع عبر أجهزة Apple', iconPath: '🍎', isEnabled: true),
              PaymentMethod(id: 'stcpay', name: 'STC Pay', description: 'المنصة الرقمية STC', iconPath: '📱', isEnabled: true),
              PaymentMethod(id: 'urpay', name: 'URPay', description: 'محفظة URPay الرقمية', iconPath: '💰', isEnabled: true),
              PaymentMethod(id: 'tabby', name: 'Tabby', description: 'اشتر الآن وادفع لاحقاً', iconPath: '🛍️', isEnabled: true),
              PaymentMethod(id: 'tamara', name: 'Tamara', description: 'الدفع بالتقسيط', iconPath: '💸', isEnabled: true),
            ],
            hyperPayEntityId: '8ac7e4ca...',
            hyperPayToken: '0GF9DE8Y2E...',
          ),
        )),
      ],
      child: Builder(
        builder: (context) {
          final bool isDesktop = MediaQuery.of(context).size.width > 900;
          final isFeedEnabled = FeatureHelper.isModuleEnabled(context, "feed_company");

          if (!isFeedEnabled) {
            return Scaffold(
              appBar: StaticAppBar(
                user: user,
                onLogout: () => context.read<AuthCubit>().logout(),
                isDesktop: isDesktop,
              ),
              body: FeatureHelper.buildDisabledPlaceholder('شركة الأعلاف'),
            );
          }

          final filteredItems = _menuItems.where((item) {
            if (item.id == 'لوحة التحكم') return true;
            return FeatureHelper.isSubmoduleEnabled(context, "feed_company", item.id);
          }).toList();

          final activeMenu = (filteredItems.any((item) => item.id == _selectedMenu))
              ? _selectedMenu
              : 'لوحة التحكم';

          // Build the shared sidebar widget for desktop inline use
          final sidebarWidget = CustomDrawer(
            items: filteredItems,
            selectedItemId: activeMenu,
            onItemSelect: (id) => setState(() => _selectedMenu = id),
            isDesktop: isDesktop,
            header: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: brandLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.grass_rounded, color: brandPrimary, size: 28),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'شركة الأعلاف',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: brandPrimary,
                          ),
                        ),
                        Text(
                          'المتميزة',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 11,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            onLogout: () => context.read<AuthCubit>().logout(),
          );

          return Scaffold(
            backgroundColor: const Color(0xFFFFFDF9),
            appBar: StaticAppBar(
              user: user,
              onLogout: () => context.read<AuthCubit>().logout(),
              isDesktop: isDesktop,
            ),
            drawer: isDesktop
                ? null
                : sidebarWidget,
            body: Directionality(
              textDirection: TextDirection.rtl,
              child: isDesktop
                  ? Row(
                      children: [
                        Container(
                          width: 250,
                          decoration: const BoxDecoration(
                            border: Border(
                              left: BorderSide(color: AppColors.border, width: 1),
                            ),
                          ),
                          child: sidebarWidget,
                        ),
                        Expanded(
                          child: _buildWorkspaceContent(context, activeMenu),
                        ),
                      ],
                    )
                  : _buildWorkspaceContent(context, activeMenu),
            ),
          );
        },
      ),
    );
  }

  Widget _buildWorkspaceContent(BuildContext context, String activeMenu) {
    return activeMenu == 'لوحة التحكم'
        ? _buildDashboardContent()
        : (activeMenu == 'المخزون والمنتجات'
            ? _buildInventoryContent(context)
            : (activeMenu == 'الطلبات'
                ? _buildOrdersContent(context)
                : (activeMenu == 'المندوبين'
                    ? _buildDeliveryContent(context)
                    : (activeMenu == 'التقارير المالية'
                        ? const SharedFinancialReportsView()
                        : (activeMenu == 'الموظفين'
                            ? const SharedEmployeeManagementView()
                            : (activeMenu == 'التسويق والعروض'
                                ? const FeedPromotionsView()
                                : (activeMenu == 'الإعدادات'
                                    ? const SharedSettingsView(
                                        hasPharmacistFields: false,
                                        licenseLabel: 'السجل التجاري ورقم ضريبة القيمة المضافة',
                                      )
                                    : _buildUnderConstructionContent())))))));
  }

  Widget _buildDashboardContent() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildStatsGrid(),
          const SizedBox(height: 24),
          _buildChartsSection(),
          const SizedBox(height: 24),
          _buildLatestOrdersCard(),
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
          title: 'إيرادات اليوم',
          value: '5890.00 ريال',
          subtext: '+12% عن الأمس',
          icon: Icons.grass_rounded,
          iconColor: const Color(0xFF10B981),
          iconBgColor: const Color(0xFFECFDF5),
          subtextColor: const Color(0xFF10B981),
        ),
        _buildStatCard(
          title: 'الطلبات النشطة',
          value: '4',
          subtext: 'طلب قيد المعالجة',
          icon: Icons.shopping_cart_outlined,
          iconColor: const Color(0xFF3B82F6),
          iconBgColor: const Color(0xFFEFF6FF),
          subtextColor: const Color(0xFF64748B),
        ),
        _buildStatCard(
          title: 'الإيراد الشهري',
          value: '34100.00 ريال',
          subtext: '-8% عن الشهر الماضي',
          icon: Icons.trending_up_rounded,
          iconColor: const Color(0xFF8B5CF6),
          iconBgColor: const Color(0xFFF5F3FF),
          subtextColor: const Color(0xFF8B5CF6),
        ),
        _buildStatCard(
          title: 'تنبيهات المخزون',
          value: '0',
          subtext: 'منتج يحتاج إعادة طلب',
          icon: Icons.warning_amber_rounded,
          iconColor: const Color(0xFFF97316),
          iconBgColor: const Color(0xFFFFF7ED),
          subtextColor: const Color(0xFFEA580C),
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
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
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
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF64748B),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: iconColor, size: 18),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtext,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: subtextColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartsSection() {
    final isWide = MediaQuery.of(context).size.width > 1000;
    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _buildBarChartCard()),
          const SizedBox(width: 16),
          Expanded(child: _buildLineChartCard()),
        ],
      );
    }
    return Column(
      children: [
        _buildLineChartCard(),
        const SizedBox(height: 16),
        _buildBarChartCard(),
      ],
    );
  }

  Widget _buildBarChartCard() {
    final List<double> weeklyOrders = [31.0, 38.0, 35.0, 42.0, 52.0, 41.0];
    final List<String> weekDays = ['2024-10-28', '2024-10-29', '2024-10-30', '2024-10-31', '2024-11-01', '2024-11-02'];

    return Container(
      height: 300,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'عدد الطلبات اليومية',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: CustomPaint(
              size: Size.infinite,
              painter: BarChartPainter(weeklyOrders, weekDays),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLineChartCard() {
    final List<double> blueSales = [4500, 5200, 4800, 6000, 7200, 5800];
    final List<double> greenSales = [3800, 4400, 4100, 5000, 6200, 4900];
    final List<String> weekDays = ['2024-10-28', '2024-10-29', '2024-10-30', '2024-10-31', '2024-11-01', '2024-11-02'];

    return Container(
      height: 300,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'مبيعات آخر 6 أيام',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: CustomPaint(
              size: Size.infinite,
              painter: DualLineChartPainter(blueSales, greenSales, weekDays),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLatestOrdersCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'أحدث الطلبات',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 16),
          _buildLatestOrderItem(
            orderCode: 'ORD-2024-001',
            customerName: 'أحمد محمد العتيبي',
            price: '283.50 ريال',
            itemCount: '2 منتج',
          ),
          const SizedBox(height: 12),
          _buildLatestOrderItem(
            orderCode: 'ORD-2024-002',
            customerName: 'فاطمة سعيد القحطاني',
            price: '267.75 ريال',
            itemCount: '1 منتج',
          ),
        ],
      ),
    );
  }

  Widget _buildLatestOrderItem({
    required String orderCode,
    required String customerName,
    required String price,
    required String itemCount,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: Color(0xFFEFF6FF),
                radius: 20,
                child: Icon(Icons.shopping_cart_outlined, color: Color(0xFF3B82F6), size: 20),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    orderCode,
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  Text(
                    customerName,
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 12,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                price,
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Color(0xFF0F172A),
                ),
              ),
              Text(
                itemCount,
                style: const TextStyle(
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
  }

  Widget _buildInventoryContent(BuildContext context) {
    return BlocBuilder<FeedCompanyCubit, FeedCompanyState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: AppLoader());
        }

        final allCount = state.allProducts.length;
        final vetCount = state.allProducts.where((p) => p.classification == 'أدوية' || p.classification == 'مكملات غذائية').length;
        final feedCount = state.allProducts.where((p) => p.classification == 'أعلاف' || p.classification == 'أدوات طبية').length;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildInventoryHeader(context),
              AppSpacing.v24,
              _buildInventorySearchBar(context, state.searchQuery),
              AppSpacing.v24,
              _buildInventoryFilterTabs(context, state.activeTab, allCount, vetCount, feedCount),
              AppSpacing.v24,
              state.filteredProducts.isEmpty
                  ? _buildEmptySearchState(context)
                  : _buildProductGrid(context, state.filteredProducts),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInventoryHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'إدارة المخزون والأعلاف',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, fontFamily: 'Cairo'),
            ),
            AppSpacing.v4,
            Text(
              'إدارة الأعلاف والمنتجات البيطرية',
              style: TextStyle(color: Colors.grey[600], fontSize: 14, fontFamily: 'Cairo'),
            ),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {
            showDialog(
              context: context,
              builder: (dialogCtx) => FeedProductFormDialog(
                onSave: (newProduct) {
                  context.read<FeedCompanyCubit>().addProduct(newProduct);
                },
              ),
            );
          },
          icon: const Icon(Icons.add_rounded, size: 18),
          label: const Text('إضافة منتج جديد'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            textStyle: const TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInventorySearchBar(BuildContext context, String currentQuery) {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextFormField(
              initialValue: currentQuery,
              onChanged: (val) {
                context.read<FeedCompanyCubit>().setSearchQuery(val);
              },
              style: const TextStyle(fontFamily: 'Cairo', fontSize: 14),
              decoration: const InputDecoration(
                hintText: 'ابحث بالاسم التجاري، الاسم العلمي، المادة الفعالة أو رقم SKU..',
                prefixIcon: Icon(Icons.search_rounded, color: Colors.grey),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
          ),
        ),
        AppSpacing.h16,
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.tune_rounded, size: 18),
          label: const Text('تصفية متقدمة'),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            side: const BorderSide(color: AppColors.border),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            foregroundColor: AppColors.textPrimary,
            textStyle: const TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInventoryFilterTabs(
    BuildContext context,
    String activeTab,
    int allCount,
    int vetCount,
    int feedCount,
  ) {
    final List<Map<String, dynamic>> tabs = [
      {
        'key': 'الكل',
        'title': 'الكل ($allCount)',
        'icon': Icons.widgets_outlined,
      },
      {
        'key': 'أدوية',
        'title': 'أدوية ($vetCount)',
        'icon': Icons.pets_outlined,
      },
      {
        'key': 'أعلاف',
        'title': 'أعلاف ($feedCount)',
        'icon': Icons.agriculture_outlined,
      },
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: tabs.map((tab) {
          final bool isSelected = activeTab == tab['key'];
          return Padding(
            padding: const EdgeInsets.only(left: 12.0),
            child: InkWell(
              onTap: () {
                context.read<FeedCompanyCubit>().setActiveTab(tab['key'] as String);
              },
              borderRadius: BorderRadius.circular(30),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : const Color(0xFFF1F5F9),
                  border: isSelected ? Border.all(color: AppColors.border) : null,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          )
                        ]
                      : null,
                ),
                child: Row(
                  children: [
                    Icon(
                      tab['icon'] as IconData,
                      size: 16,
                      color: isSelected ? AppColors.accent : Colors.black54,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      tab['title'] as String,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected ? Colors.black87 : Colors.black54,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildEmptySearchState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 48.0),
        child: Column(
          children: [
            const Icon(Icons.search_off_rounded, size: 64, color: Colors.grey),
            AppSpacing.v16,
            const Text(
              'لم يتم العثور على أي منتج يطابق بحثك.',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
            AppSpacing.v16,
            ElevatedButton(
              onPressed: () {
                context.read<FeedCompanyCubit>().setSearchQuery('');
                context.read<FeedCompanyCubit>().setActiveTab('الكل');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: const Text(
                'إعادة تعيين البحث',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductGrid(BuildContext context, List<FeedProduct> products) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final int crossAxisCount = width > 1200 ? 3 : (width > 750 ? 2 : 1);

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.15,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return FeedProductCard(
              product: product,
              onEdit: () {
                showDialog(
                  context: context,
                  builder: (dialogCtx) => FeedProductFormDialog(
                    product: product,
                    onSave: (updatedProduct) {
                      context.read<FeedCompanyCubit>().updateProduct(updatedProduct);
                    },
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildUnderConstructionContent() {
    return AppEmptyStateWidget(
      message: 'القسم "$_selectedMenu" قيد التطوير والإنشاء حالياً ضمن باقة سهالات المتكاملة.',
      buttonText: 'العودة للرئيسية',
      onAction: () {
        setState(() {
          _selectedMenu = 'لوحة التحكم';
        });
      },
    );
  }

  Widget _buildOrdersContent(BuildContext context) {
    return BlocBuilder<FeedOrdersCubit, FeedOrdersState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: AppLoader());
        }

        final allOrders = state.allOrders;
        final allCount = allOrders.length;
        final urgentCount = allOrders.where((o) => o.priority == 'عاجل').length;
        final normalCount = allOrders.where((o) => o.priority == 'عادي').length;

        // Status counts
        final newCount = allOrders.where((o) => o.status == 'جديد').length;
        final acceptedCount = allOrders.where((o) => o.status == 'مقبول').length;
        final preparingCount = allOrders.where((o) => o.status == 'قيد التحضير').length;
        final readyCount = allOrders.where((o) => o.status == 'جاهز').length;
        final completedCount = allOrders.where((o) => o.status == 'مكتمل').length;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'إدارة الطلبات',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, fontFamily: 'Cairo'),
                  ),
                  AppSpacing.v4,
                  Text(
                    'متابعة ومعالجة طلبات العملاء',
                    style: TextStyle(color: Colors.grey[600], fontSize: 14, fontFamily: 'Cairo'),
                  ),
                ],
              ),
              AppSpacing.v24,

              // Priority filter bar
              _buildPriorityFilterRow(context, state.activePriorityFilter, allCount, urgentCount, normalCount),
              AppSpacing.v16,

              // Status filter row
              _buildStatusFilterRow(
                context,
                state.activeStatusFilter,
                allCount,
                newCount,
                acceptedCount,
                preparingCount,
                readyCount,
                completedCount,
              ),
              AppSpacing.v24,

              // List of Orders
              state.filteredOrders.isEmpty
                  ? _buildEmptyOrdersState(context)
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.filteredOrders.length,
                      itemBuilder: (context, index) {
                        final order = state.filteredOrders[index];
                        return FeedOrderCard(
                          order: order,
                          onAccept: () => context.read<FeedOrdersCubit>().acceptOrder(order.id),
                          onReject: () => context.read<FeedOrdersCubit>().rejectOrder(order.id),
                          onPrepare: () => context.read<FeedOrdersCubit>().prepareOrder(order.id),
                          onReady: () => context.read<FeedOrdersCubit>().markAsReady(order.id),
                          onDeliver: () => context.read<FeedOrdersCubit>().markAsDelivered(order.id),
                          onViewInvoice: () {
                            showDialog(
                              context: context,
                              builder: (dialogCtx) => FeedInvoiceDialog(
                                order: order,
                              ),
                            );
                          },
                        );
                      },
                    ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPriorityFilterRow(
    BuildContext context,
    String activeFilter,
    int allCount,
    int urgentCount,
    int normalCount,
  ) {
    final List<Map<String, dynamic>> filters = [
      {'key': 'الكل', 'label': 'الكل ($allCount)', 'icon': Icons.tune_rounded},
      {'key': 'عاجل', 'label': 'عاجل ($urgentCount)', 'icon': Icons.error_outline_rounded},
      {'key': 'عادي', 'label': 'عادي ($normalCount)', 'icon': Icons.star_border_rounded},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: [
            const Text(
              'تصنيف حسب الأولوية:',
              style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87),
            ),
            const SizedBox(width: 16),
            Row(
              children: filters.map((f) {
                final bool isSelected = activeFilter == f['key'];
                return Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: InkWell(
                    onTap: () => context.read<FeedOrdersCubit>().setPriorityFilter(f['key'] as String),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.black : Colors.transparent,
                        border: Border.all(color: isSelected ? Colors.black : AppColors.border),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            f['icon'] as IconData,
                            size: 14,
                            color: isSelected ? Colors.white : (f['key'] == 'عاجل' ? AppColors.error : Colors.black54),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            f['label'] as String,
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: isSelected ? Colors.white : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusFilterRow(
    BuildContext context,
    String activeFilter,
    int allCount,
    int newCount,
    int acceptedCount,
    int preparingCount,
    int readyCount,
    int completedCount,
  ) {
    final List<Map<String, dynamic>> tabs = [
      {'key': 'الكل', 'title': 'الكل ($allCount)', 'icon': Icons.widgets_outlined},
      {'key': 'جديد', 'title': 'جديد ($newCount)', 'icon': Icons.fiber_new_outlined},
      {'key': 'مقبول', 'title': 'مقبول ($acceptedCount)', 'icon': Icons.check_circle_outline_rounded},
      {'key': 'قيد التحضير', 'title': 'قيد التحضير ($preparingCount)', 'icon': Icons.hourglass_top_rounded},
      {'key': 'جاهز', 'title': 'جاهز ($readyCount)', 'icon': Icons.local_shipping_outlined},
      {'key': 'مكتمل', 'title': 'مكتمل ($completedCount)', 'icon': Icons.done_all_rounded},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: tabs.map((tab) {
          final bool isSelected = activeFilter == tab['key'];
          return Padding(
            padding: const EdgeInsets.only(left: 12.0),
            child: InkWell(
              onTap: () {
                context.read<FeedOrdersCubit>().setStatusFilter(tab['key'] as String);
              },
              borderRadius: BorderRadius.circular(30),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : const Color(0xFFF1F5F9),
                  border: isSelected ? Border.all(color: AppColors.border) : null,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          )
                        ]
                      : null,
                ),
                child: Row(
                  children: [
                    Icon(
                      tab['icon'] as IconData,
                      size: 16,
                      color: isSelected ? AppColors.accent : Colors.black54,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      tab['title'] as String,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected ? Colors.black87 : Colors.black54,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildEmptyOrdersState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 64.0),
        child: Column(
          children: [
            const Icon(Icons.receipt_long_outlined, size: 64, color: Colors.grey),
            AppSpacing.v16,
            const Text(
              'لا يوجد أي طلبات تطابق التصنيف المختار.',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
            AppSpacing.v16,
            ElevatedButton(
              onPressed: () {
                context.read<FeedOrdersCubit>().setPriorityFilter('الكل');
                context.read<FeedOrdersCubit>().setStatusFilter('الكل');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: const Text(
                'إعادة تعيين التصفية',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeliveryContent(BuildContext context) {
    return BlocBuilder<FeedDeliveryCubit, FeedDeliveryState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: AppLoader());
        }

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'التكامل مع مندوبي التوصيل',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, fontFamily: 'Cairo'),
                  ),
                  AppSpacing.v4,
                  Text(
                    'تنسيق ومتابعة عمليات التوصيل مع المندوبين',
                    style: TextStyle(color: Colors.grey[600], fontSize: 14, fontFamily: 'Cairo'),
                  ),
                ],
              ),
              AppSpacing.v24,

              // Delivery Stats Row
              _buildDeliveryStatsRow(),
              AppSpacing.v24,

              // Segmented Tab Bar
              _buildDeliveryTabs(context, state.activeTab),
              AppSpacing.v24,

              // View switcher
              state.activeTab == 'live_tracking'
                  ? FeedLiveTrackingView(agents: state.agents)
                  : FeedDeliveryOrdersView(orders: state.orders),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDeliveryStatsRow() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double itemWidth = (constraints.maxWidth - 32) / 3;
        final bool useVertical = constraints.maxWidth < 650;

        final cards = [
          _buildDeliveryStatCard('طلبات قيد التوصيل', '3', null, Icons.local_shipping_outlined, AppColors.accent),
          _buildDeliveryStatCard('طلبات مسلمة اليوم', '25', null, Icons.task_alt_rounded, AppColors.accent),
          _buildDeliveryStatCard('متوسط التقييم', '4.8', Icons.star_rounded, Icons.star_rounded, const Color(0xFFF59E0B)),
        ];

        if (useVertical) {
          return Column(
            children: [
              cards[0],
              AppSpacing.v12,
              cards[1],
              AppSpacing.v12,
              cards[2],
            ],
          );
        }

        return Row(
          children: [
            SizedBox(width: itemWidth, child: cards[0]),
            AppSpacing.h16,
            SizedBox(width: itemWidth, child: cards[1]),
            AppSpacing.h16,
            SizedBox(width: itemWidth, child: cards[2]),
          ],
        );
      },
    );
  }

  Widget _buildDeliveryStatCard(String label, String value, IconData? suffixIcon, IconData icon, Color color) {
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
                Text(
                  label,
                  style: TextStyle(color: Colors.grey[600], fontSize: 11, fontFamily: 'Cairo', fontWeight: FontWeight.bold),
                ),
                AppSpacing.v4,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (suffixIcon != null) ...[
                      Icon(suffixIcon, color: color, size: 18),
                      const SizedBox(width: 4),
                    ],
                    Text(
                      value,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: label == 'طلبات مسلمة اليوم' ? AppColors.accent : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryTabs(BuildContext context, String activeTab) {
    final List<Map<String, dynamic>> tabs = [
      {'key': 'live_tracking', 'title': 'التتبع المباشر', 'icon': Icons.near_me_rounded},
      {'key': 'delivery_orders', 'title': 'طلبات التوصيل', 'icon': Icons.local_shipping_rounded},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: tabs.map((tab) {
          final bool isSelected = activeTab == tab['key'];
          return Padding(
            padding: const EdgeInsets.only(left: 12.0),
            child: InkWell(
              onTap: () {
                context.read<FeedDeliveryCubit>().setTab(tab['key'] as String);
              },
              borderRadius: BorderRadius.circular(30),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.black : const Color(0xFFF1F5F9),
                  border: isSelected ? Border.all(color: Colors.black) : null,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          )
                        ]
                      : null,
                ),
                child: Row(
                  children: [
                    Icon(
                      tab['icon'] as IconData,
                      size: 16,
                      color: isSelected ? Colors.white : Colors.black54,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      tab['title'] as String,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected ? Colors.white : Colors.black54,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class LineChartPainter extends CustomPainter {
  final List<double> values;

  LineChartPainter(this.values);

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;

    final paintLine = Paint()
      ..color = const Color(0xFF3B82F6) // Blue line color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final paintPoint = Paint()
      ..color = const Color(0xFF3B82F6)
      ..style = PaintingStyle.fill;

    final paintGrid = Paint()
      ..color = Colors.grey[200]!
      ..strokeWidth = 1.0;

    final double maxVal = 3600;
    final double segmentWidth = size.width / (values.length - 1);

    // Draw grid horizontal lines
    for (int i = 0; i <= 4; i++) {
      final double y = size.height - (i * (size.height / 4));
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paintGrid);
    }

    // Draw lines and points
    final List<Offset> points = [];
    for (int i = 0; i < values.length; i++) {
      final double x = i * segmentWidth;
      final double y = size.height - ((values[i] / maxVal) * size.height);
      points.add(Offset(x, y));
    }

    for (int i = 0; i < points.length - 1; i++) {
      canvas.drawLine(points[i], points[i + 1], paintLine);
    }

    for (final pt in points) {
      canvas.drawCircle(pt, 3.5, paintPoint);
      canvas.drawCircle(pt, 2.0, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class BarChartPainter extends CustomPainter {
  final List<double> values;
  final List<String> labels;

  BarChartPainter(this.values, this.labels);

  @override
  void paint(Canvas canvas, Size size) {
    final double leftPadding = 35.0;
    final double bottomPadding = 25.0;
    final double chartWidth = size.width - leftPadding;
    final double chartHeight = size.height - bottomPadding;

    final gridPaint = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final barPaint = Paint()
      ..color = const Color(0xFF8B5CF6)
      ..style = PaintingStyle.fill;

    final double maxVal = 60.0;
    final int gridSteps = 4;

    for (int i = 0; i <= gridSteps; i++) {
      final val = (maxVal / gridSteps) * i;
      final y = chartHeight - (val / maxVal) * chartHeight;
      canvas.drawLine(Offset(leftPadding, y), Offset(size.width, y), gridPaint);

      final tp = TextPainter(
        text: TextSpan(
          text: val.toInt().toString(),
          style: const TextStyle(fontSize: 10, color: Color(0xFF64748B), fontFamily: 'Cairo'),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(leftPadding - tp.width - 6, y - tp.height / 2));
    }

    final double barWidth = 32.0;
    final double gap = (chartWidth - (barWidth * values.length)) / (values.length + 1);

    for (int i = 0; i < values.length; i++) {
      final val = values[i];
      final double x = leftPadding + gap + i * (barWidth + gap);
      final double barHeight = (val / maxVal) * chartHeight;
      final double y = chartHeight - barHeight;

      final rect = RRect.fromRectAndCorners(
        Rect.fromLTWH(x, y, barWidth, barHeight),
        topLeft: const Radius.circular(4),
        topRight: const Radius.circular(4),
      );
      canvas.drawRRect(rect, barPaint);

      final tp = TextPainter(
        text: TextSpan(
          text: labels[i].substring(labels[i].length > 5 ? 5 : 0),
          style: const TextStyle(fontSize: 9, color: Color(0xFF64748B), fontFamily: 'Cairo'),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(x + barWidth / 2 - tp.width / 2, chartHeight + 6));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class DualLineChartPainter extends CustomPainter {
  final List<double> blueValues;
  final List<double> greenValues;
  final List<String> labels;

  DualLineChartPainter(this.blueValues, this.greenValues, this.labels);

  @override
  void paint(Canvas canvas, Size size) {
    final double leftPadding = 35.0;
    final double bottomPadding = 25.0;
    final double chartWidth = size.width - leftPadding;
    final double chartHeight = size.height - bottomPadding;

    final gridPaint = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final blueLinePaint = Paint()
      ..color = const Color(0xFF3B82F6)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final greenLinePaint = Paint()
      ..color = const Color(0xFF10B981)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final blueDotPaint = Paint()
      ..color = const Color(0xFF3B82F6)
      ..style = PaintingStyle.fill;

    final greenDotPaint = Paint()
      ..color = const Color(0xFF10B981)
      ..style = PaintingStyle.fill;

    final whitePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final double maxVal = 8000.0;
    final int gridSteps = 4;

    for (int i = 0; i <= gridSteps; i++) {
      final val = (maxVal / gridSteps) * i;
      final y = chartHeight - (val / maxVal) * chartHeight;
      canvas.drawLine(Offset(leftPadding, y), Offset(size.width, y), gridPaint);

      final tp = TextPainter(
        text: TextSpan(
          text: val.toInt().toString(),
          style: const TextStyle(fontSize: 10, color: Color(0xFF64748B), fontFamily: 'Cairo'),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(leftPadding - tp.width - 6, y - tp.height / 2));
    }

    final double segmentWidth = chartWidth / (labels.length - 1);
    final List<Offset> bluePoints = [];
    final List<Offset> greenPoints = [];

    for (int i = 0; i < labels.length; i++) {
      final x = leftPadding + i * segmentWidth;
      
      final blueY = chartHeight - (blueValues[i] / maxVal) * chartHeight;
      bluePoints.add(Offset(x, blueY));

      final greenY = chartHeight - (greenValues[i] / maxVal) * chartHeight;
      greenPoints.add(Offset(x, greenY));

      final tp = TextPainter(
        text: TextSpan(
          text: labels[i].substring(labels[i].length > 5 ? 5 : 0),
          style: const TextStyle(fontSize: 9, color: Color(0xFF64748B), fontFamily: 'Cairo'),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(x - tp.width / 2, chartHeight + 6));
    }

    final bluePath = Path();
    bluePath.moveTo(bluePoints[0].dx, bluePoints[0].dy);
    for (int i = 0; i < bluePoints.length - 1; i++) {
      final p1 = bluePoints[i];
      final p2 = bluePoints[i + 1];
      final cp1 = Offset(p1.dx + (p2.dx - p1.dx) / 2, p1.dy);
      final cp2 = Offset(p1.dx + (p2.dx - p1.dx) / 2, p2.dy);
      bluePath.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, p2.dx, p2.dy);
    }
    canvas.drawPath(bluePath, blueLinePaint);

    final greenPath = Path();
    greenPath.moveTo(greenPoints[0].dx, greenPoints[0].dy);
    for (int i = 0; i < greenPoints.length - 1; i++) {
      final p1 = greenPoints[i];
      final p2 = greenPoints[i + 1];
      final cp1 = Offset(p1.dx + (p2.dx - p1.dx) / 2, p1.dy);
      final cp2 = Offset(p1.dx + (p2.dx - p1.dx) / 2, p2.dy);
      greenPath.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, p2.dx, p2.dy);
    }
    canvas.drawPath(greenPath, greenLinePaint);

    for (int i = 0; i < labels.length; i++) {
      canvas.drawCircle(bluePoints[i], 5.0, blueDotPaint);
      canvas.drawCircle(bluePoints[i], 3.0, whitePaint);

      canvas.drawCircle(greenPoints[i], 5.0, greenDotPaint);
      canvas.drawCircle(greenPoints[i], 3.0, whitePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
