
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/mock/modules_mock_data.dart';
import '../../../data/models/module_model.dart';
import 'admin_dashboard_state.dart';

class AdminModulesCubit extends Cubit<AdminModulesState> {
  AdminModulesCubit() : super(AdminModulesInitial());

  String? currentAccount;

  final Map<String, List<ModuleModel>> _accounts = {
    "admin": mockModules,
    "pharmacy": mockModules,
  };

  void loadAccount(String accountId) {
    currentAccount = accountId;

    emit(AdminModulesLoaded(_accounts[accountId] ?? []));
  }

  void toggleModule(String moduleId) {
    if (currentAccount == null) return;

    final updated = (_accounts[currentAccount!] ?? []).map((m) {
      if (m.id != moduleId) return m;

      final nextEnabled = !m.isEnabled;
      // When a module is disabled, all its submodules become disabled
      final updatedSubs = m.subModules.map((s) {
        return s.copyWith(isEnabled: nextEnabled);
      }).toList();

      return m.copyWith(
        isEnabled: nextEnabled,
        subModules: updatedSubs,
      );
    }).toList();

    _accounts[currentAccount!] = updated;

    emit(AdminModulesLoaded(updated));
  }

  void toggleExpand(String moduleId) {
    if (currentAccount == null) return;

    final updated = (_accounts[currentAccount!] ?? []).map((m) {
      if (m.id != moduleId) return m;
      return m.copyWith(isExpanded: !m.isExpanded);
    }).toList();

    _accounts[currentAccount!] = updated;

    emit(AdminModulesLoaded(updated));
  }

  void toggleSubModule(String moduleId, String subId) {
    if (currentAccount == null) return;

    final updated = (_accounts[currentAccount!] ?? []).map((m) {
      if (m.id != moduleId) return m;
      if (!m.isEnabled) return m; // Cannot toggle submodule of a disabled module

      final updatedSubs = m.subModules.map((s) {
        if (s.id == subId) {
          return s.copyWith(isEnabled: !s.isEnabled);
        }
        return s;
      }).toList();

      return m.copyWith(subModules: updatedSubs);
    }).toList();

    _accounts[currentAccount!] = updated;

    emit(AdminModulesLoaded(updated));
  }
}