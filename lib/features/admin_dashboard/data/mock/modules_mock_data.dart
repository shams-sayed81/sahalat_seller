import 'package:flutter/material.dart';
import '../models/module_model.dart';
import '../models/sub_module_model.dart';

// Submodule IDs MUST match the DrawerMenuItem.id values used in each dashboard's FeatureHelper calls.
// pharmacy        → Arabic IDs: 'المخزون والمنتجات', 'الطلبات', 'المندوبين', 'التقارير المالية', 'الموظفين', 'التسويق والعروض', 'الإعدادات'
// feed_company    → Arabic IDs: same as pharmacy
// veterinary_clinic → Arabic IDs: 'المواعيد', 'المرضى', 'التقارير المالية', 'الموظفين', 'الإعدادات'
// agricultural_tools → English IDs: 'tools', 'orders', 'delivery', 'finance', 'employees', 'promotions', 'settings'
// equipment_company  → English IDs: 'catalog', 'maintenance', 'financial', 'employees', 'settings'
// mobile_clinic      → English IDs: 'schedule', 'locations', 'financial', 'employees', 'settings'
// veterinary_doctor  → English IDs: 'appointments', 'patients', 'financial_reports', 'employees', 'settings'

final List<ModuleModel> mockModules = [
  // ─── Pharmacy ────────────────────────────────────────────────────────────
  ModuleModel(
    id: 'pharmacy',
    title: 'الصيدلية',
    subtitle: 'إدارة المنتجات والطلبات والصرف الدوائي',
    icon: Icons.local_pharmacy_rounded,
    color: const Color(0xFF2563EB),
    isEnabled: true,
    subModules: const [
      SubModuleModel(
        id: 'المخزون والمنتجات',
        title: 'المخزون والمنتجات',
        description: 'إدارة الأدوية والمستلزمات الطبية وتتبع المخزون',
        icon: Icons.inventory_2_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'الطلبات',
        title: 'الطلبات',
        description: 'استقبال الطلبات ومعالجتها وإصدار الفواتير',
        icon: Icons.shopping_cart_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'المندوبين',
        title: 'المندوبين',
        description: 'إدارة مندوبي التوصيل وتتبع المسارات',
        icon: Icons.local_shipping_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'التقارير المالية',
        title: 'التقارير المالية',
        description: 'تقارير الإيرادات والمصروفات والأداء المالي',
        icon: Icons.analytics_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'الموظفين',
        title: 'الموظفين',
        description: 'إدارة بيانات الموظفين والصلاحيات',
        icon: Icons.people_alt_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'التسويق والعروض',
        title: 'التسويق والعروض',
        description: 'إنشاء العروض الترويجية وإدارة الخصومات',
        icon: Icons.local_offer_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'الإعدادات',
        title: 'الإعدادات',
        description: 'إعدادات الصيدلية وأوقات العمل وطرق الدفع',
        icon: Icons.settings_rounded,
        isEnabled: true,
      ),
    ],
  ),

  // ─── Agricultural Tools ──────────────────────────────────────────────────
  ModuleModel(
    id: 'agricultural_tools',
    title: 'الأدوات الزراعية',
    subtitle: 'بيع وتأجير الأدوات والمعدات الزراعية',
    icon: Icons.agriculture_rounded,
    color: const Color(0xFF16A34A),
    isEnabled: true,
    subModules: const [
      SubModuleModel(
        id: 'tools',
        title: 'الأدوات الزراعية',
        description: 'كتالوج الأدوات والمعدات الزراعية المتاحة',
        icon: Icons.agriculture_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'orders',
        title: 'الطلبات',
        description: 'إدارة طلبات شراء وتأجير الأدوات',
        icon: Icons.shopping_cart_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'delivery',
        title: 'المندوبين',
        description: 'إدارة فريق التوصيل وتتبع الشحنات',
        icon: Icons.local_shipping_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'finance',
        title: 'التقارير المالية',
        description: 'تحليل الإيرادات والمبيعات الشهرية',
        icon: Icons.analytics_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'employees',
        title: 'الموظفين',
        description: 'إدارة فريق العمل والصلاحيات',
        icon: Icons.people_alt_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'promotions',
        title: 'التسويق والعروض',
        description: 'العروض الموسمية والخصومات الترويجية',
        icon: Icons.local_offer_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'settings',
        title: 'الإعدادات',
        description: 'إعدادات الحساب وأوقات العمل',
        icon: Icons.settings_rounded,
        isEnabled: true,
      ),
    ],
  ),

  // ─── Feed Company ────────────────────────────────────────────────────────
  ModuleModel(
    id: 'feed_company',
    title: 'شركة الأعلاف',
    subtitle: 'توزيع وبيع الأعلاف الحيوانية والمكملات',
    icon: Icons.grass_rounded,
    color: const Color(0xFF65A30D),
    isEnabled: true,
    subModules: const [
      SubModuleModel(
        id: 'المخزون والمنتجات',
        title: 'المخزون والمنتجات',
        description: 'إدارة مخزون الأعلاف والمكملات الغذائية',
        icon: Icons.inventory_2_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'الطلبات',
        title: 'الطلبات',
        description: 'استقبال وتنفيذ طلبات الأعلاف',
        icon: Icons.shopping_cart_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'المندوبين',
        title: 'المندوبين',
        description: 'إدارة مندوبي التوصيل والمناطق',
        icon: Icons.local_shipping_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'التقارير المالية',
        title: 'التقارير المالية',
        description: 'تحليل المبيعات والإيرادات',
        icon: Icons.analytics_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'الموظفين',
        title: 'الموظفين',
        description: 'إدارة الكوادر البشرية',
        icon: Icons.people_alt_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'التسويق والعروض',
        title: 'التسويق والعروض',
        description: 'الحملات التسويقية وعروض الجملة',
        icon: Icons.local_offer_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'الإعدادات',
        title: 'الإعدادات',
        description: 'إعدادات الشركة وطرق الدفع',
        icon: Icons.settings_rounded,
        isEnabled: true,
      ),
    ],
  ),

  // ─── Mobile Clinic ───────────────────────────────────────────────────────
  ModuleModel(
    id: 'mobile_clinic',
    title: 'العيادة المتنقلة',
    subtitle: 'خدمات بيطرية ميدانية في مناطق متعددة',
    icon: Icons.local_hospital_rounded,
    color: const Color(0xFF0D9488),
    isEnabled: true,
    subModules: const [
      SubModuleModel(
        id: 'schedule',
        title: 'الجدول الزمني',
        description: 'جدولة الزيارات الميدانية والمواعيد',
        icon: Icons.calendar_today_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'locations',
        title: 'المواقع والمسارات',
        description: 'خرائط المناطق والمسارات اليومية للعيادة',
        icon: Icons.map_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'financial',
        title: 'التقارير المالية',
        description: 'تقارير الإيرادات لكل منطقة وزيارة',
        icon: Icons.analytics_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'employees',
        title: 'الموظفون',
        description: 'إدارة فريق الأطباء والمساعدين الميدانيين',
        icon: Icons.people_alt_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'settings',
        title: 'الإعدادات',
        description: 'إعدادات العيادة ومناطق التغطية',
        icon: Icons.settings_rounded,
        isEnabled: true,
      ),
    ],
  ),

  // ─── Veterinary Clinic ───────────────────────────────────────────────────
  ModuleModel(
    id: 'veterinary_clinic',
    title: 'العيادة البيطرية',
    subtitle: 'رعاية الحيوانات والعلاج البيطري',
    icon: Icons.pets_rounded,
    color: const Color(0xFF7C3AED),
    isEnabled: true,
    subModules: const [
      SubModuleModel(
        id: 'المواعيد',
        title: 'المواعيد',
        description: 'حجز وإدارة مواعيد المرضى',
        icon: Icons.calendar_month_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'المرضى',
        title: 'المرضى',
        description: 'ملفات الحيوانات والتاريخ الطبي',
        icon: Icons.pets_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'التقارير المالية',
        title: 'التقارير المالية',
        description: 'إيرادات العيادة وتحليل الخدمات',
        icon: Icons.analytics_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'الموظفين',
        title: 'الموظفين',
        description: 'إدارة فريق الأطباء والعاملين',
        icon: Icons.people_alt_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'الإعدادات',
        title: 'الإعدادات',
        description: 'إعدادات العيادة وأوقات الدوام',
        icon: Icons.settings_rounded,
        isEnabled: true,
      ),
    ],
  ),

  // ─── Veterinary Doctor ───────────────────────────────────────────────────
  ModuleModel(
    id: 'veterinary_doctor',
    title: 'الطبيب البيطري',
    subtitle: 'منظومة الطبيب البيطري الفردية',
    icon: Icons.medical_services_rounded,
    color: const Color(0xFFDB2777),
    isEnabled: true,
    subModules: const [
      SubModuleModel(
        id: 'appointments',
        title: 'المواعيد',
        description: 'جدولة ومتابعة مواعيد المرضى',
        icon: Icons.calendar_month_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'patients',
        title: 'المرضى',
        description: 'سجلات المرضى والتشخيصات الطبية',
        icon: Icons.pets_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'financial_reports',
        title: 'التقارير المالية',
        description: 'الإيرادات وتحليل أداء العيادة',
        icon: Icons.analytics_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'employees',
        title: 'الموظفين',
        description: 'إدارة المساعدين والفريق الطبي',
        icon: Icons.people_alt_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'settings',
        title: 'الإعدادات',
        description: 'إعدادات الحساب والخدمات المقدمة',
        icon: Icons.settings_rounded,
        isEnabled: true,
      ),
    ],
  ),

  // ─── Equipment Company ───────────────────────────────────────────────────
  ModuleModel(
    id: 'equipment_company',
    title: 'شركة المعدات',
    subtitle: 'معدات بيطرية وأجهزة طبية متخصصة',
    icon: Icons.precision_manufacturing_rounded,
    color: const Color(0xFFEA580C),
    isEnabled: true,
    subModules: const [
      SubModuleModel(
        id: 'catalog',
        title: 'كتالوج المعدات',
        description: 'عرض وإدارة المعدات والأجهزة الطبية',
        icon: Icons.precision_manufacturing_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'maintenance',
        title: 'الصيانة والدعم',
        description: 'طلبات الصيانة وجداول الخدمة الدورية',
        icon: Icons.build_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'financial',
        title: 'التقارير المالية',
        description: 'تحليل المبيعات والصيانة المالية',
        icon: Icons.analytics_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'employees',
        title: 'الموظفين',
        description: 'إدارة فريق المبيعات والتقنيين',
        icon: Icons.people_alt_rounded,
        isEnabled: true,
      ),
      SubModuleModel(
        id: 'settings',
        title: 'الإعدادات',
        description: 'إعدادات الشركة والضمانات',
        icon: Icons.settings_rounded,
        isEnabled: true,
      ),
    ],
  ),
];