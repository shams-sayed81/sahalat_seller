import 'package:sahalat/features/veterinary_clinic/domain/entities/vet_patient.dart';

class VetPatientsState {
  final bool isLoading;
  final List<VetPatient> allPatients;
  final List<VetPatient> filteredPatients;
  final VetPatient? selectedPatient;
  final String searchQuery;
  final String? errorMessage;

  const VetPatientsState({
    required this.isLoading,
    required this.allPatients,
    required this.filteredPatients,
    this.selectedPatient,
    required this.searchQuery,
    this.errorMessage,
  });

  factory VetPatientsState.initial() {
    return const VetPatientsState(
      isLoading: false,
      allPatients: [],
      filteredPatients: [],
      selectedPatient: null,
      searchQuery: '',
    );
  }

  VetPatientsState copyWith({
    bool? isLoading,
    List<VetPatient>? allPatients,
    List<VetPatient>? filteredPatients,
    VetPatient? selectedPatient,
    String? searchQuery,
    String? errorMessage,
  }) {
    return VetPatientsState(
      isLoading: isLoading ?? this.isLoading,
      allPatients: allPatients ?? this.allPatients,
      filteredPatients: filteredPatients ?? this.filteredPatients,
      selectedPatient: selectedPatient ?? this.selectedPatient,
      searchQuery: searchQuery ?? this.searchQuery,
      errorMessage: errorMessage,
    );
  }
}
