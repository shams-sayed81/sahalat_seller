import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/core/utils/feature_helper.dart';
import 'package:sahalat/core/widgets/custom_drawer.dart';
import 'package:sahalat/core/widgets/static_app_bar.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_state.dart';
import 'package:sahalat/features/pharmacy/domain/entities/pharmacy_product.dart';
import 'package:sahalat/features/pharmacy/presentation/cubit/pharmacy_cubit.dart';
import 'package:sahalat/features/pharmacy/presentation/cubit/pharmacy_state.dart';
import 'package:sahalat/features/pharmacy/presentation/widgets/product_card.dart';
import 'package:sahalat/features/pharmacy/presentation/widgets/product_form_dialog.dart';
import 'package:sahalat/features/pharmacy/presentation/cubit/orders_cubit.dart';
import 'package:sahalat/features/pharmacy/presentation/cubit/orders_state.dart';
import 'package:sahalat/features/pharmacy/presentation/widgets/order_card.dart';
import 'package:sahalat/features/pharmacy/presentation/widgets/invoice_dialog.dart';
import 'package:sahalat/features/pharmacy/presentation/widgets/prescription_dialog.dart';
import 'package:sahalat/features/pharmacy/presentation/cubit/delivery_cubit.dart';
import 'package:sahalat/features/pharmacy/presentation/cubit/delivery_state.dart';
import 'package:sahalat/features/pharmacy/presentation/widgets/live_tracking_view.dart';
import 'package:sahalat/features/pharmacy/presentation/widgets/delivery_orders_view.dart';
import 'package:sahalat/features/pharmacy/presentation/widgets/promotions_view.dart';
import 'package:sahalat/features/pharmacy/presentation/cubit/promotion_cubit.dart';

// Shared
import 'package:sahalat/core/settings/models/settings_models.dart';
import 'package:sahalat/features/shared/domain/entities/shared_employee.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_employee_cubit.dart';
import 'package:sahalat/features/shared/presentation/widgets/shared_employee_management_view.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_settings_cubit.dart';
import 'package:sahalat/features/shared/presentation/widgets/shared_settings_view.dart';
import 'package:sahalat/features/shared/domain/entities/shared_financial.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_financial_cubit.dart';
import 'package:sahalat/features/shared/presentation/widgets/shared_financial_reports_view.dart';


class PharmacyDashboard extends StatefulWidget {
  const PharmacyDashboard({super.key});

  @override
  State<PharmacyDashboard> createState() => _PharmacyDashboardState();
}

class _PharmacyDashboardState extends State<PharmacyDashboard> {
  String _selectedMenu = 'لوحة التحكم';

  final List<DrawerMenuItem> _menuItems = const [
    DrawerMenuItem(id: 'لوحة التحكم', title: 'لوحة التحكم', icon: Icons.dashboard_outlined, selectedIcon: Icons.dashboard_rounded),
    DrawerMenuItem(id: 'المخزون والمنتجات', title: 'المخزون والمنتجات', icon: Icons.inventory_2_outlined, selectedIcon: Icons.inventory_2_rounded),
    DrawerMenuItem(id: 'الطلبات', title: 'الطلبات', icon: Icons.shopping_cart_outlined, selectedIcon: Icons.shopping_cart_rounded),
    DrawerMenuItem(id: 'المندوبين', title: 'المندوبين', icon: Icons.local_shipping_outlined, selectedIcon: Icons.local_shipping_rounded),
    DrawerMenuItem(id: 'التقارير المالية', title: 'التقارير المالية', icon: Icons.analytics_outlined, selectedIcon: Icons.analytics_rounded),
    DrawerMenuItem(id: 'الموظفين', title: 'الموظفين', icon: Icons.people_alt_outlined, selectedIcon: Icons.people_alt_rounded),
    DrawerMenuItem(id: 'التسويق والعروض', title: 'التسويق والعروض', icon: Icons.local_offer_outlined, selectedIcon: Icons.local_offer_rounded),
    DrawerMenuItem(id: 'الإعدادات', title: 'الإعدادات', icon: Icons.settings_outlined, selectedIcon: Icons.settings_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthCubit>().state;
    final user = authState is Authenticated ? authState.user : null;

    return MultiBlocProvider(
      providers: [
        BlocProvider<PharmacyCubit>(create: (context) => PharmacyCubit()),
        BlocProvider<OrdersCubit>(create: (context) => OrdersCubit()),
        BlocProvider<DeliveryCubit>(create: (context) => DeliveryCubit()),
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
            SharedProductPerformance(rank: 1, productName: 'أموكسيسيلين 500 مجم', unitsSold: 156, revenue: 11700),
            SharedProductPerformance(rank: 2, productName: 'فيتامينات متعددة للماشية', unitsSold: 142, revenue: 17040),
            SharedProductPerformance(rank: 3, productName: 'أعلاف مركزة للأبقار - 50 كجم', unitsSold: 98, revenue: 18130),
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
              permissions: ['إدارة المنتجات والمخزون', 'إضافة وتعديل المنتجات', 'إدارة المخزون', 'تنبهمات نفاذ المخزون'],
            ),
            SharedEmployeeRole(
              id: 'ordersOfficer',
              name: 'موظف الطلبات',
              icon: Icons.shopping_cart_outlined,
              color: Color(0xFF059669),
              permissions: ['معالجة الطلبات والتواصل مع العملاء', 'عرض الطلبات', 'قبول/رفض الطلبات', 'تحديث حالة الطلب', 'التواصل مع المندوبين'],
            ),
            SharedEmployeeRole(
              id: 'accountant',
              name: 'محاسب',
              icon: Icons.receipt_long_outlined,
              color: Color(0xFFD97706),
              permissions: ['عرض التقارير المالية فقط', 'عرض التقارير المالية', 'طباعة الفواتير', 'متابعة المدفوعات'],
            ),
            SharedEmployeeRole(
              id: 'marketingManager',
              name: 'مشرف التسويق',
              icon: Icons.campaign_outlined,
              color: Color(0xFFDB2777),
              permissions: ['إدارة العروض والحملات التسويقية', 'إنشاء العروض', 'إدارة الكوبونات', 'إنشاء الحملات', 'قراءة التقارير'],
            ),
          ],
          initialEmployees: [
            SharedEmployee(
              id: '1',
              name: 'عبدالرحمن أحمد',
              roleId: 'systemAdmin',
              email: 'admin@vetcare.sa',
              phone: '+966501234567',
              addedDate: DateTime(2024, 2, 15),
              lastLogin: DateTime.now().subtract(const Duration(hours: 2)),
              isActive: false,
            ),
            SharedEmployee(
              id: '2',
              name: 'فاطمة علي',
              roleId: 'ordersOfficer',
              email: 'orders@vetcare.sa',
              phone: '+966503456789',
              addedDate: DateTime(2024, 2, 15),
              lastLogin: DateTime.now().subtract(const Duration(minutes: 5)),
              isActive: true,
            ),
            SharedEmployee(
              id: '3',
              name: 'يوسف خالد',
              roleId: 'accountant',
              email: 'accounting@vetcare.sa',
              phone: '+966504567890',
              addedDate: DateTime(2024, 3, 8),
              lastLogin: DateTime.now().subtract(const Duration(hours: 3)),
              isActive: true,
            ),
          ],
        )),
        BlocProvider<PromotionCubit>(create: (context) => PromotionCubit()),
        BlocProvider<SharedSettingsCubit>(create: (context) => SharedSettingsCubit(
          initialSettings: const StoreSettings(
            storeName: 'صيدلية الشفاء الطبية',
            businessType: 'صيدلية',
            email: 'info@shifa-pharmacy.sa',
            phone: '+966501111111',
            address: 'شارع الملك عبدالعزيز حي السليمانية',
            city: 'الرياض',
            district: 'السليمانية',
            sfdaLicense: 'SFDA-2024-PH-12345',
            pharmacistName: 'د. خالد أحمد الغامدي',
            pharmacistLicense: 'PH-54321',
            commercialRegNo: '1010111111',
            vatNumber: 'VAT-111111',
            workingHours: [
              WorkingHours(day: 'الأحد', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الاثنين', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الثلاثاء', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الأربعاء', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الخميس', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'الجمعة', openTime: '03:00 PM', closeTime: '10:00 PM', isOpen: true),
              WorkingHours(day: 'السبت', openTime: '08:00 AM', closeTime: '10:00 PM', isOpen: true),
            ],
            coverageAreas: ['السليمانية', 'العليا', 'الملز'],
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
          final isPharmacyEnabled = FeatureHelper.isModuleEnabled(context, "pharmacy");

          if (!isPharmacyEnabled) {
            return Scaffold(
              appBar: StaticAppBar(
                user: user,
                onLogout: () {
                  context.read<AuthCubit>().logout();
                },
                isDesktop: isDesktop,
              ),
              body: FeatureHelper.buildDisabledPlaceholder('الصيدلية'),
            );
          }

          final filteredItems = _menuItems.where((item) {
            if (item.id == 'لوحة التحكم') return true;
            return FeatureHelper.isSubmoduleEnabled(context, "pharmacy", item.id);
          }).toList();

          final activeMenu = (filteredItems.any((item) => item.id == _selectedMenu))
              ? _selectedMenu
              : 'لوحة التحكم';

          return Scaffold(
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
                    child: _buildMainContent(context, activeMenu),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMainContent(BuildContext context, String activeMenu) {
    switch (activeMenu) {
      case 'لوحة التحكم':
        return _buildDashboardContent();
      case 'المخزون والمنتجات':
        return _buildInventoryContent(context);
      case 'الطلبات':
        return _buildOrdersContent(context);
      case 'المندوبين':
        return _buildDeliveryContent(context);
      case 'التقارير المالية':
        return const SharedFinancialReportsView();
      case 'الموظفين':
        return const SharedEmployeeManagementView();
      case 'التسويق والعروض':
        return const PromotionsView();
      case 'الإعدادات':
        return const SharedSettingsView(
          hasPharmacistFields: true,
          licenseLabel: 'رقم ترخيص هيئة الغذاء والدواء (SFDA)',
        );
      default:
        return _buildUnderConstructionContent();
    }
  }

  Widget _buildDashboardContent() {
    final showInventory = FeatureHelper.isSubmoduleEnabled(context, "pharmacy", "المخزون والمنتجات");

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Welcome Header Row
          _buildWelcomeHeader(),
          AppSpacing.v24,
          // Low inventory / Urgent orders alerts
          _buildAlertsRow(),
          AppSpacing.v24,
          // 4 Stats Grid
          _buildStatsGrid(),
          AppSpacing.v24,
          // Custom Charts Section
          _buildChartsSection(),
          if (showInventory) ...[
            AppSpacing.v24,
            // Low inventory item list card
            _buildLowStockAlertCard(),
            AppSpacing.v24,
            // Category product counts
            _buildCategoriesGrid(),
          ],
        ],
      ),
    );
  }

  Widget _buildWelcomeHeader() {
    final authState = context.read<AuthCubit>().state;
    final user = authState is Authenticated ? authState.user : null;
    final String storeName;
    if (user?.email == 'clinic@sahalat.com') {
      storeName = 'عيادة الشفاء البيطرية';
    } else if (user?.email == 'mobile_clinic@sahalat.com') {
      storeName = 'العيادة البيطرية المتنقلة السريعة';
    } else if (user?.email == 'equipment@sahalat.com') {
      storeName = 'شركة الوفاق للمعدات';
    } else if (user?.email == 'agri@sahalat.com') {
      storeName = 'شركة نماء للأدوات الزراعية';
    } else if (user?.email == 'doctor@sahalat.com') {
      storeName = 'عيادة د. محمد البيطرية';
    } else if (user?.email == 'other@sahalat.com') {
      storeName = 'مؤسسة الخدمات العامة';
    } else {
      storeName = 'صيدلية الشفاء الطبية';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'لوحة تحكم الصيدلية',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, fontFamily: 'Cairo'),
        ),
        AppSpacing.v4,
        Text(
          '$storeName - نظرة عامة على الأداء اليومي',
          style: TextStyle(color: Colors.grey[600], fontSize: 14, fontFamily: 'Cairo'),
        ),
      ],
    );
  }

  Widget _buildAlertsRow() {
    final showInventory = FeatureHelper.isSubmoduleEnabled(context, "pharmacy", "المخزون والمنتجات");
    final showOrders = FeatureHelper.isSubmoduleEnabled(context, "pharmacy", "الطلبات");

    final List<Widget> items = [];
    if (showInventory) {
      items.add(_buildAlertCard(
        title: 'مخزون منخفض',
        text: '1 منتج أقل من الحد الأدنى',
        btnText: 'عرض المنتجات',
        color: const Color(0xFFFEF3C7),
        borderColor: const Color(0xFFF59E0B),
        icon: Icons.inventory_2_outlined,
        iconColor: const Color(0xFFD97706),
        onPressed: () {
          setState(() {
            _selectedMenu = 'المخزون والمنتجات';
          });
        },
      ));
    }
    if (showOrders) {
      items.add(_buildAlertCard(
        title: 'طلبات عاجلة',
        text: '2 طلب عاجل يحتاج معالجة فورية',
        btnText: 'عرض الطلبات',
        color: const Color(0xFFFFEDD5),
        borderColor: const Color(0xFFF97316),
        icon: Icons.error_outline_rounded,
        iconColor: const Color(0xFFEA580C),
        onPressed: () {
          setState(() {
            _selectedMenu = 'الطلبات';
          });
        },
      ));
    }

    if (items.isEmpty) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool useVertical = constraints.maxWidth < 600;

        if (useVertical || items.length == 1) {
          return Column(
            children: List.generate(items.length, (index) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index == items.length - 1 ? 0 : 12,
                ),
                child: items[index],
              );
            }),
          );
        }

        return Row(
          children: [
            Expanded(child: items[0]),
            AppSpacing.h16,
            Expanded(child: items[1]),
          ],
        );
      },
    );
  }

  Widget _buildAlertCard({
    required String title,
    required String text,
    required String btnText,
    required Color color,
    required Color borderColor,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onPressed,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: borderColor.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 24),
          AppSpacing.h12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: iconColor, fontFamily: 'Cairo'),
                ),
                AppSpacing.v4,
                Text(
                  text,
                  style: TextStyle(fontSize: 13, color: iconColor.withValues(alpha: 0.8), fontFamily: 'Cairo'),
                ),
                AppSpacing.v12,
                ElevatedButton(
                  onPressed: onPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: iconColor,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    elevation: 0,
                    side: BorderSide(color: borderColor.withValues(alpha: 0.5)),
                  ),
                  child: Text(btnText, style: const TextStyle(fontSize: 12, fontFamily: 'Cairo')),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    final showFinancial = FeatureHelper.isSubmoduleEnabled(context, "pharmacy", "التقارير المالية");
    final showOrders = FeatureHelper.isSubmoduleEnabled(context, "pharmacy", "الطلبات");
    final showInventory = FeatureHelper.isSubmoduleEnabled(context, "pharmacy", "المخزون والمنتجات");

    final List<Widget> cards = [];
    if (showFinancial) {
      cards.add(_buildStatCard('المبيعات اليوم', '687.23 ريال', '5 طلب اليوم', Icons.monetization_on_rounded, Colors.green));
    }
    if (showOrders) {
      cards.add(_buildStatCard('الطلبات المعلقة', '2', '2 عاجل', Icons.shopping_cart_rounded, Colors.blue));
    }
    if (showInventory) {
      cards.add(_buildStatCard('إجمالي المخزون', '3,060', '10 منتج مختلف', Icons.inventory_rounded, Colors.purple));
    }
    if (showOrders) {
      cards.add(_buildStatCard('الأدوية المطلوبة بوصفة', '4', 'تحتاج وصفة طبية', Icons.description_rounded, Colors.red));
    }

    if (cards.isEmpty) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool useVertical = constraints.maxWidth < 750;

        if (useVertical) {
          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: cards.length == 1 ? 1 : 2,
              childAspectRatio: cards.length == 1 ? 2.5 : 1.4,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
            ),
            itemCount: cards.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => cards[index],
          );
        }

        return Row(
          children: List.generate(cards.length, (index) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  left: index == cards.length - 1 ? 0 : 16,
                ),
                child: cards[index],
              ),
            );
          }),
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
                Text(label, style: const TextStyle(color: Colors.black54, fontSize: 12, fontFamily: 'Cairo')),
                AppSpacing.v4,
                Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, fontFamily: 'Cairo')),
                AppSpacing.v4,
                Text(
                  sub,
                  style: TextStyle(
                    color: color == Colors.red || sub.contains('عاجل') ? Colors.red : Colors.black45,
                    fontSize: 11,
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
    final showOrders = FeatureHelper.isSubmoduleEnabled(context, "pharmacy", "الطلبات");
    final showFinancial = FeatureHelper.isSubmoduleEnabled(context, "pharmacy", "التقارير المالية");

    final List<Widget> items = [];
    if (showOrders) {
      items.add(_buildBarChartCard());
    }
    if (showFinancial) {
      items.add(_buildLineChartCard());
    }

    if (items.isEmpty) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool useVertical = constraints.maxWidth < 800;

        if (useVertical || items.length == 1) {
          return Column(
            children: List.generate(items.length, (index) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index == items.length - 1 ? 0 : 24,
                ),
                child: items[index],
              );
            }),
          );
        }

        return Row(
          children: [
            Expanded(child: items[0]),
            AppSpacing.h16,
            Expanded(child: items[1]),
          ],
        );
      },
    );
  }

  Widget _buildBarChartCard() {
    final List<double> weeklyOrders = [12.0, 15.0, 14.0, 16.0, 15.0, 13.0, 5.0];
    final List<String> weekDays = ['السبت', 'الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'اليوم'];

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
          const Text('عدد الطلبات الأسبوعية', style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Cairo', fontSize: 14)),
          AppSpacing.v24,
          SizedBox(
            height: 150,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(weeklyOrders.length, (index) {
                final val = weeklyOrders[index];
                final maxVal = 20.0;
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

  Widget _buildLineChartCard() {
    final List<double> weeklySales = [2700, 3100, 2900, 3400, 3200, 3000, 800];
    final List<String> weekDays = ['السبت', 'الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'اليوم'];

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
          const Text('المبيعات الأسبوعية', style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Cairo', fontSize: 14)),
          AppSpacing.v24,
          SizedBox(
            height: 150,
            child: Column(
              children: [
                Expanded(
                  child: CustomPaint(
                    size: Size.infinite,
                    painter: LineChartPainter(weeklySales),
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

  Widget _buildLowStockAlertCard() {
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
          const Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Color(0xFFF59E0B), size: 20),
              SizedBox(width: 8),
              Text('منتجات بمخزون منخفض', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, fontFamily: 'Cairo')),
            ],
          ),
          AppSpacing.v16,
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFBEB),
              border: Border.all(color: const Color(0xFFFDE68A)),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'ميترونيدازول بيطري',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, fontFamily: 'Cairo', color: Colors.black87),
                      ),
                      AppSpacing.v4,
                      Text(
                        'SKU: VET-MET-250 • الحد الأدنى: 25',
                        style: TextStyle(fontSize: 11, color: Colors.grey[600], fontFamily: 'Cairo'),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDE68A),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    '15 وحدة',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, fontFamily: 'Cairo', color: Color(0xFFB45309)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesGrid() {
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
          const Row(
            children: [
              Icon(Icons.category_outlined, color: AppColors.accent, size: 20),
              SizedBox(width: 8),
              Text('تصنيف المنتجات', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, fontFamily: 'Cairo')),
            ],
          ),
          AppSpacing.v16,
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFECFDF5),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('أدوية بيطرية', style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF047857))),
                      Column(
                        children: [
                          Text('8', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF047857))),
                          Text('منتج', style: TextStyle(fontSize: 10, color: Color(0xFF047857), fontFamily: 'Cairo')),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              AppSpacing.h16,
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3E8FF),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('مستلزمات طبية', style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF7C3AED))),
                      Column(
                        children: [
                          Text('2', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF7C3AED))),
                          Text('منتج', style: TextStyle(fontSize: 10, color: Color(0xFF7C3AED), fontFamily: 'Cairo')),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInventoryContent(BuildContext context) {
    return BlocBuilder<PharmacyCubit, PharmacyState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: AppLoader());
        }

        final allCount = state.allProducts.length;
        final vetCount = state.allProducts.where((p) => p.classification == 'أدوية بيطرية').length;
        final medCount = state.allProducts.where((p) => p.classification == 'مستلزمات طبية').length;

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
              _buildInventoryFilterTabs(context, state.activeTab, allCount, vetCount, medCount),
              AppSpacing.v24,
              state.filteredProducts.isEmpty
                  ? _buildEmptySearchState()
                  : _buildProductGrid(context, state.filteredProducts),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInventoryHeader(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isNarrow = constraints.maxWidth < 500;
        if (isNarrow) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'إدارة المخزون الدوائي',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, fontFamily: 'Cairo'),
              ),
              AppSpacing.v4,
              Text(
                'إدارة الأدوية والمنتجات الطبية',
                style: TextStyle(color: Colors.grey[600], fontSize: 13, fontFamily: 'Cairo'),
              ),
              AppSpacing.v12,
              ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (dialogCtx) => ProductFormDialog(
                      onSave: (newProduct) {
                        context.read<PharmacyCubit>().addProduct(newProduct);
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
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ),
            ],
          );
        }
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'إدارة المخزون الدوائي',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, fontFamily: 'Cairo'),
                  ),
                  AppSpacing.v4,
                  Text(
                    'إدارة الأدوية والمنتجات الطبية',
                    style: TextStyle(color: Colors.grey[600], fontSize: 14, fontFamily: 'Cairo'),
                  ),
                ],
              ),
            ),
            AppSpacing.h16,
            ElevatedButton.icon(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (dialogCtx) => ProductFormDialog(
                    onSave: (newProduct) {
                      context.read<PharmacyCubit>().addProduct(newProduct);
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
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ),
          ],
        );
      },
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
                context.read<PharmacyCubit>().setSearchQuery(val);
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
    int medCount,
  ) {
    final List<Map<String, dynamic>> tabs = [
      {
        'key': 'الكل',
        'title': 'الكل ($allCount)',
        'icon': Icons.widgets_outlined,
      },
      {
        'key': 'أدوية بيطرية',
        'title': 'أدوية بيطرية ($vetCount)',
        'icon': Icons.pets_outlined,
      },
      {
        'key': 'مستلزمات طبية',
        'title': 'مستلزمات طبية ($medCount)',
        'icon': Icons.health_and_safety_outlined,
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
                context.read<PharmacyCubit>().setActiveTab(tab['key'] as String);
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

  Widget _buildEmptySearchState() {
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
                context.read<PharmacyCubit>().setSearchQuery('');
                context.read<PharmacyCubit>().setActiveTab('الكل');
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

  Widget _buildProductGrid(BuildContext context, List<PharmacyProduct> products) {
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
            return ProductCard(
              product: product,
              onEdit: () {
                showDialog(
                  context: context,
                  builder: (dialogCtx) => ProductFormDialog(
                    product: product,
                    onSave: (updatedProduct) {
                      context.read<PharmacyCubit>().updateProduct(updatedProduct);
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
    return BlocBuilder<OrdersCubit, OrdersState>(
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

              // Priority filter bar (Screenshot 2)
              _buildPriorityFilterRow(context, state.activePriorityFilter, allCount, urgentCount, normalCount),
              AppSpacing.v16,

              // Status filter row (Screenshot 2)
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
                  ? _buildEmptyOrdersState()
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.filteredOrders.length,
                      itemBuilder: (context, index) {
                        final order = state.filteredOrders[index];
                        return OrderCard(
                          order: order,
                          onAccept: () => context.read<OrdersCubit>().acceptOrder(order.id),
                          onReject: () => context.read<OrdersCubit>().rejectOrder(order.id),
                          onPrepare: () => context.read<OrdersCubit>().prepareOrder(order.id),
                          onReady: () => context.read<OrdersCubit>().markAsReady(order.id),
                          onDeliver: () => context.read<OrdersCubit>().markAsDelivered(order.id),
                          onViewPrescription: () {
                            showDialog(
                              context: context,
                              builder: (dialogCtx) => PrescriptionDialog(
                                orderId: order.id,
                                customerName: order.customerName,
                              ),
                            );
                          },
                          onViewInvoice: () {
                            showDialog(
                              context: context,
                              builder: (dialogCtx) => InvoiceDialog(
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
                    onTap: () => context.read<OrdersCubit>().setPriorityFilter(f['key'] as String),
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
                context.read<OrdersCubit>().setStatusFilter(tab['key'] as String);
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

  Widget _buildEmptyOrdersState() {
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
                context.read<OrdersCubit>().setPriorityFilter('الكل');
                context.read<OrdersCubit>().setStatusFilter('الكل');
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
    return BlocBuilder<DeliveryCubit, DeliveryState>(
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

              // Segmented Tab Bar (scrollable tabbar)
              _buildDeliveryTabs(context, state.activeTab),
              AppSpacing.v24,

              // View switcher
              state.activeTab == 'live_tracking'
                  ? LiveTrackingView(agents: state.agents)
                  : DeliveryOrdersView(orders: state.orders),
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
                context.read<DeliveryCubit>().setTab(tab['key'] as String);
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
