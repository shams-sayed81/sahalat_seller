import 'package:flutter/material.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';

/// A static, unified global top AppBar component.
///
/// Provides a consistent branding header, user session information, and logout triggers
/// at the top of the viewport across all post-login screens.
class StaticAppBar extends StatelessWidget implements PreferredSizeWidget {
  final dynamic user;
  final VoidCallback onLogout;
  final bool isDesktop;

  const StaticAppBar({
    super.key,
    required this.user,
    required this.onLogout,
    required this.isDesktop,
  });

  @override
  Widget build(BuildContext context) {
    final String name = user?.name ?? 'مدير النظام';
    final String role = user?.role == 'admin'
        ? 'مدير النظام'
        : (user?.role == 'seller' ? 'صاحب المتجر' : 'عميل');

    final String storeName;
    if (user?.email == 'feed@sahalat.com') {
      storeName = 'شركة الأعلاف المتميزة';
    } else if (user?.email == 'clinic@sahalat.com') {
      storeName = 'عيادة الشفاء البيطرية';
    } else if (user?.email == 'mobile_clinic@sahalat.com') {
      storeName = 'العيادة المتنقلة للرعاية البيطرية';
    } else if (user?.email == 'equipment@sahalat.com') {
      storeName = 'شركة المعدات البيطرية المتقدمة';
    } else if (user?.email == 'agri@sahalat.com') {
      storeName = 'شركة نماء للأدوات الزراعية';
    } else if (user?.email == 'doctor@sahalat.com') {
      storeName = 'عيادة د. محمد البيطرية';
    } else if (user?.email == 'other@sahalat.com') {
      storeName = 'مؤسسة الخدمات العامة';
    } else {
      storeName = 'صيدلية الشفاء الطبية';
    }

    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      automaticallyImplyLeading: !isDesktop,
      leading: isDesktop
          ? null
          : Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu, color: Colors.black87),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
      titleSpacing: isDesktop ? 24.0 : 0.0,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.storefront_rounded, color: Colors.white, size: 20),
          ),
          AppSpacing.h12,
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  storeName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Colors.black87,
                    fontFamily: 'Cairo',
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const Text(
                  'منصة سهالات',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 11,
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        // User Profile tag: Hidden on extra-small mobile screens to avoid AppBar overflow
        if (isDesktop || MediaQuery.of(context).size.width > 600) ...[
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'مرحباً، $name (تجريبي)',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: Colors.black87,
                  fontFamily: 'Cairo',
                ),
              ),
              Text(
                role,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 10,
                  fontFamily: 'Cairo',
                ),
              ),
            ],
          ),
          AppSpacing.h12,
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.accent.withValues(alpha: 0.1),
            child: Text(
              name.isNotEmpty ? name[0] : 'م',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.accent,
                fontSize: 14,
              ),
            ),
          ),
          AppSpacing.h16,
        ],
        // Quick exit/logout button
        IconButton(
          icon: const Icon(Icons.logout_rounded, color: Colors.redAccent, size: 20),
          tooltip: 'تسجيل الخروج',
          onPressed: onLogout,
        ),
        AppSpacing.h12,
      ],
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Divider(height: 1, color: AppColors.border),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(70);
}
