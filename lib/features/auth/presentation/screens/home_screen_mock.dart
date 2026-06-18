import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_state.dart';
import 'package:sahalat/core/widgets/custom_drawer.dart';
import 'package:sahalat/core/widgets/static_app_bar.dart';
import 'package:sahalat/features/pharmacy/presentation/screens/pharmacy_dashboard.dart';
import 'package:sahalat/features/feed_company/presentation/screens/feed_company_dashboard.dart';
import 'package:sahalat/features/veterinary_clinic/presentation/screens/veterinary_clinic_dashboard.dart';
import 'package:sahalat/features/agricultural_tools/presentation/screens/agricultural_tools_dashboard.dart';
import 'package:sahalat/features/veterinary_doctor/presentation/screens/veterinary_doctor_dashboard.dart';
import 'package:sahalat/features/equipment_company/presentation/screens/equipment_company_dashboard.dart';
import 'package:sahalat/features/mobile_clinic/presentation/screens/mobile_clinic_dashboard.dart';

class HomeScreenMock extends StatelessWidget {
  const HomeScreenMock({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is Unauthenticated) {
          context.go('/login');
        }
      },
      builder: (context, state) {
        if (state is AuthLoading) {
          return const Scaffold(
            body: Center(
              child: AppLoader(),
            ),
          );
        }

        if (state is Authenticated) {
          final user = state.user;
          if (user.email == 'feed@sahalat.com') {
            return const FeedCompanyDashboard();
          }
          if (user.email == 'clinic@sahalat.com') {
            return const VeterinaryClinicDashboard();
          }
          if (user.email == 'doctor@sahalat.com') {
            return const VeterinaryDoctorDashboard();
          }
          if (user.email == 'agri@sahalat.com') {
            return const AgriculturalToolsDashboard();
          }
          if (user.email == 'equipment@sahalat.com') {
            return const EquipmentCompanyDashboard();
          }
          if (user.email == 'mobile_clinic@sahalat.com') {
            return const MobileClinicDashboard();
          }
          if (user.role == 'seller' || user.role == 'admin') {
            return const PharmacyDashboard();
          }
          return _UserHomeDashboard(user: user);
        }

        return Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('لم يتم تسجيل الدخول بعد.'),
                AppSpacing.v16,
                CustomButton(
                  text: 'الانتقال لصفحة الدخول',
                  onPressed: () => context.go('/login'),
                  width: 200,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _UserHomeDashboard extends StatefulWidget {
  final dynamic user;

  const _UserHomeDashboard({required this.user});

  @override
  State<_UserHomeDashboard> createState() => _UserHomeDashboardState();
}

class _UserHomeDashboardState extends State<_UserHomeDashboard> {
  String _selectedTab = 'الملف الشخصي';

  final List<DrawerMenuItem> _userMenuItems = const [
    DrawerMenuItem(id: 'الرئيسية', title: 'الرئيسية', icon: Icons.home_outlined, selectedIcon: Icons.home_rounded),
    DrawerMenuItem(id: 'سلة المشتريات', title: 'سلة المشتريات', icon: Icons.shopping_basket_outlined, selectedIcon: Icons.shopping_basket_rounded),
    DrawerMenuItem(id: 'طلباتي', title: 'طلباتي', icon: Icons.receipt_long_outlined, selectedIcon: Icons.receipt_long_rounded),
    DrawerMenuItem(id: 'الملف الشخصي', title: 'الملف الشخصي', icon: Icons.person_outline_rounded, selectedIcon: Icons.person_rounded),
    DrawerMenuItem(id: 'الإعدادات', title: 'الإعدادات', icon: Icons.settings_outlined, selectedIcon: Icons.settings_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = MediaQuery.of(context).size.width > 900;

    return Scaffold(
      appBar: StaticAppBar(
        user: widget.user,
        onLogout: () {
          context.read<AuthCubit>().logout();
        },
        isDesktop: isDesktop,
      ),
      drawer: isDesktop
          ? null
          : CustomDrawer(
              items: _userMenuItems,
              selectedItemId: _selectedTab,
              onItemSelect: (id) {
                setState(() {
                  _selectedTab = id;
                });
              },
              onLogout: () {
                context.read<AuthCubit>().logout();
              },
            ),
      body: Row(
        children: [
          // Sidebar for Desktop (aligned to the right in RTL)
          if (isDesktop)
            Container(
              width: 250,
              decoration: const BoxDecoration(
                border: Border(left: BorderSide(color: AppColors.border, width: 1)),
              ),
              child: CustomDrawer(
                items: _userMenuItems,
                selectedItemId: _selectedTab,
                onItemSelect: (id) {
                  setState(() {
                    _selectedTab = id;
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
              child: _selectedTab == 'الملف الشخصي'
                  ? _buildProfileContent()
                  : _buildUnderConstructionContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileContent() {
    final String name = widget.user.name ?? '';
    final String email = widget.user.email ?? '';
    final String role = widget.user.role ?? 'user';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(
            Icons.check_circle_outline,
            color: AppColors.accent,
            size: 80,
          ),
          AppSpacing.v24,
          Text(
            'تم تسجيل الدخول بنجاح!',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.accent,
                  fontFamily: 'Cairo',
                ),
          ),
          AppSpacing.v32,
          _buildInfoCard('الاسم', name),
          _buildInfoCard('البريد الإلكتروني', email),
          _buildInfoCard('نوع الحساب (الدور)', _getRoleNameArabic(role)),
          AppSpacing.v48,
          CustomButton(
            text: 'تسجيل الخروج',
            onPressed: () {
              context.read<AuthCubit>().logout();
            },
            isOutlined: true,
          ),
        ],
      ),
    );
  }

  Widget _buildUnderConstructionContent() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.construction_rounded, size: 64, color: Colors.grey),
            AppSpacing.v16,
            Text(
              'قسم "$_selectedTab" قيد الإنشاء حالياً',
              style: const TextStyle(fontSize: 16, fontFamily: 'Cairo', fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            AppSpacing.v8,
            const Text(
              'سيتوفر هذا القسم في التحديثات القادمة للتطبيق.',
              style: TextStyle(fontSize: 13, fontFamily: 'Cairo', color: Colors.black54),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textSecondary,
                  fontFamily: 'Cairo',
                ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  fontFamily: 'Cairo',
                ),
          ),
        ],
      ),
    );
  }

  String _getRoleNameArabic(String role) {
    switch (role) {
      case 'admin':
        return 'مدير النظام (Admin)';
      case 'seller':
        return 'تاجر / صاحب متجر (Seller)';
      case 'user':
        return 'مشتري / مستخدم (User)';
      default:
        return role;
    }
  }
}
