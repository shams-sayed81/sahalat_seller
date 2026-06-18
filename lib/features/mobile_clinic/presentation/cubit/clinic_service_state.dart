import 'package:sahalat/features/mobile_clinic/domain/entities/mobile_clinic_service.dart';

class ClinicServiceState {
  final List<MobileClinicService> services;
  final List<MobileClinicService> filteredServices;
  final String searchQuery;
  final String selectedCategoryFilter; // الكل، تشخيص وعلاج، تحصينات، عمليات جراحية
  final bool isLoading;

  const ClinicServiceState({
    required this.services,
    required this.filteredServices,
    required this.searchQuery,
    required this.selectedCategoryFilter,
    required this.isLoading,
  });

  factory ClinicServiceState.initial() {
    return const ClinicServiceState(
      services: [],
      filteredServices: [],
      searchQuery: '',
      selectedCategoryFilter: 'الكل',
      isLoading: false,
    );
  }

  ClinicServiceState copyWith({
    List<MobileClinicService>? services,
    List<MobileClinicService>? filteredServices,
    String? searchQuery,
    String? selectedCategoryFilter,
    bool? isLoading,
  }) {
    return ClinicServiceState(
      services: services ?? this.services,
      filteredServices: filteredServices ?? this.filteredServices,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategoryFilter: selectedCategoryFilter ?? this.selectedCategoryFilter,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
