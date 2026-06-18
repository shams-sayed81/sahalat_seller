import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/settings/models/settings_models.dart';
import 'shared_settings_state.dart';

class SharedSettingsCubit extends Cubit<SharedSettingsState> {
  SharedSettingsCubit({
    required StoreSettings initialSettings,
    String initialTab = 'profile',
  }) : super(SharedSettingsState(
          settings: initialSettings,
          activeTab: initialTab,
          isSaving: false,
          savedSuccess: false,
        ));

  void setTab(String tab) {
    emit(state.copyWith(activeTab: tab));
  }

  void updateProfile({
    required String storeName,
    required String email,
    required String phone,
    required String address,
    required String city,
    required String district,
  }) {
    final updated = state.settings.copyWith(
      storeName: storeName,
      email: email,
      phone: phone,
      address: address,
      city: city,
      district: district,
    );
    emit(state.copyWith(settings: updated));
  }

  void updateBusinessInfo({
    required String sfdaLicense,
    required String pharmacistName,
    required String pharmacistLicense,
    required String commercialRegNo,
    required String vatNumber,
  }) {
    final updated = state.settings.copyWith(
      sfdaLicense: sfdaLicense,
      pharmacistName: pharmacistName,
      pharmacistLicense: pharmacistLicense,
      commercialRegNo: commercialRegNo,
      vatNumber: vatNumber,
    );
    emit(state.copyWith(settings: updated));
  }

  void updateWorkingHours(int index, WorkingHours hours) {
    final list = List<WorkingHours>.from(state.settings.workingHours);
    list[index] = hours;
    final updated = state.settings.copyWith(workingHours: list);
    emit(state.copyWith(settings: updated));
  }

  void addCoverageArea(String area) {
    if (area.isEmpty || state.settings.coverageAreas.contains(area)) return;
    final list = List<String>.from(state.settings.coverageAreas)..add(area);
    final updated = state.settings.copyWith(coverageAreas: list);
    emit(state.copyWith(settings: updated));
  }

  void removeCoverageArea(String area) {
    final list = List<String>.from(state.settings.coverageAreas)..remove(area);
    final updated = state.settings.copyWith(coverageAreas: list);
    emit(state.copyWith(settings: updated));
  }

  void togglePaymentMethod(String id) {
    final list = state.settings.paymentMethods.map((m) {
      if (m.id == id) {
        return m.copyWith(isEnabled: !m.isEnabled);
      }
      return m;
    }).toList();
    final updated = state.settings.copyWith(paymentMethods: list);
    emit(state.copyWith(settings: updated));
  }

  Future<void> saveChanges() async {
    emit(state.copyWith(isSaving: true, savedSuccess: false));
    await Future.delayed(const Duration(milliseconds: 600));
    emit(state.copyWith(isSaving: false, savedSuccess: true));
    await Future.delayed(const Duration(seconds: 2));
    emit(state.copyWith(savedSuccess: false));
  }
}
