import 'package:flutter/material.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';

/// Model representing a single item/tab inside the [CustomDrawer].
class DrawerMenuItem {
  final String id;
  final String title;
  final IconData icon;
  final IconData selectedIcon;

  const DrawerMenuItem({
    required this.id,
    required this.title,
    required this.icon,
    required this.selectedIcon,
  });
}

/// A highly reusable, configurable, and fully vertical Drawer/Sidebar widget.
///
/// Designed to support role-based styling, dynamic menu items, and responsive layouts.
class CustomDrawer extends StatelessWidget {
  final List<DrawerMenuItem> items;
  final String selectedItemId;
  final ValueChanged<String> onItemSelect;
  final bool isDesktop;
  final Widget? header;
  final Widget? footer;
  final String? logoutLabel;
  final VoidCallback? onLogout;

  const CustomDrawer({
    super.key,
    required this.items,
    required this.selectedItemId,
    required this.onItemSelect,
    this.isDesktop = false,
    this.header,
    this.footer,
    this.logoutLabel,
    this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Dynamic Header
          if (header != null) ...[
            header!,
          ] else ...[
            // Default spacing if no header provided
            AppSpacing.v24,
          ],

          const Divider(height: 1, color: AppColors.border),

          // Scrollable Menu List (fully optimized for vertical layout)
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final isSelected = selectedItemId == item.id;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 3.0),
                  child: InkWell(
                    onTap: () {
                      onItemSelect(item.id);
                      if (!isDesktop) {
                        Navigator.pop(context);
                      }
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFFEFF6FF) : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isSelected ? item.selectedIcon : item.icon,
                            color: isSelected ? AppColors.accent : Colors.black54,
                            size: 20,
                          ),
                          AppSpacing.h16,
                          Text(
                            item.title,
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              color: isSelected ? AppColors.accent : Colors.black87,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Dynamic Footer
          if (footer != null) ...[
            const Divider(height: 1, color: AppColors.border),
            footer!,
          ],

          // Optional standard Logout button
          if (onLogout != null) ...[
            if (footer == null) const Divider(height: 1, color: AppColors.border),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: OutlinedButton.icon(
                onPressed: onLogout,
                icon: const Icon(Icons.logout_rounded, size: 18),
                label: Text(
                  logoutLabel ?? 'تسجيل الخروج',
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red[700],
                  side: BorderSide(color: Colors.red[100]!),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
