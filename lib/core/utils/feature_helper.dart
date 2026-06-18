import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/admin_dashboard/presentation/manager/cubit/admin_dashboard_cubit.dart';
import '../../features/admin_dashboard/presentation/manager/cubit/admin_dashboard_state.dart';

class FeatureHelper {
  /// Checks if a main module is enabled in the global AdminModulesCubit state.
  static bool isModuleEnabled(BuildContext context, String moduleId) {
    final state = context.watch<AdminModulesCubit>().state;
    if (state is AdminModulesLoaded) {
      for (final m in state.modules) {
        if (m.id == moduleId) {
          return m.isEnabled;
        }
      }
      return false; // not found, assume disabled
    }
    return true; // default to true if state not loaded yet
  }

  /// Checks if a specific submodule under a parent module is enabled.
  static bool isSubmoduleEnabled(BuildContext context, String moduleId, String submoduleId) {
    final state = context.watch<AdminModulesCubit>().state;
    if (state is AdminModulesLoaded) {
      for (final m in state.modules) {
        if (m.id == moduleId) {
          if (!m.isEnabled) return false;
          for (final s in m.subModules) {
            if (s.id == submoduleId) {
              return s.isEnabled;
            }
          }
          break;
        }
      }
    }
    return true; // default to true if state not loaded yet
  }

  /// Returns a beautiful full-screen placeholder when a module is disabled.
  static Widget buildDisabledPlaceholder(String moduleName) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.lock_outline_rounded,
                size: 52,
                color: Color(0xFF94A3B8),
              ),
            ),
            const SizedBox(height: 28),
            Text(
              'وحدة $moduleName غير مفعّلة',
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            const Text(
              'تم تعطيل هذه الوحدة من لوحة تحكم المدير.\nيمكنك تفعيلها من خلال الإعدادات لاستعادة الوصول.',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 14,
                color: Color(0xFF64748B),
                height: 1.7,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
