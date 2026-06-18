import 'package:sahalat/core/settings/models/settings_models.dart';

class SharedSettingsState {
  final StoreSettings settings;
  final String activeTab;
  final bool isSaving;
  final bool savedSuccess;

  const SharedSettingsState({
    required this.settings,
    required this.activeTab,
    required this.isSaving,
    required this.savedSuccess,
  });

  factory SharedSettingsState.initial() => const SharedSettingsState(
        activeTab: 'profile',
        isSaving: false,
        savedSuccess: false,
        settings: StoreSettings(
          storeName: '',
          businessType: '',
          email: '',
          phone: '',
          address: '',
          city: '',
          district: '',
          sfdaLicense: '',
          pharmacistName: '',
          pharmacistLicense: '',
          commercialRegNo: '',
          vatNumber: '',
          workingHours: [],
          coverageAreas: [],
          paymentMethods: [],
          hyperPayEntityId: '',
          hyperPayToken: '',
        ),
      );

  SharedSettingsState copyWith({
    StoreSettings? settings,
    String? activeTab,
    bool? isSaving,
    bool? savedSuccess,
  }) =>
      SharedSettingsState(
        settings: settings ?? this.settings,
        activeTab: activeTab ?? this.activeTab,
        isSaving: isSaving ?? this.isSaving,
        savedSuccess: savedSuccess ?? this.savedSuccess,
      );
}
