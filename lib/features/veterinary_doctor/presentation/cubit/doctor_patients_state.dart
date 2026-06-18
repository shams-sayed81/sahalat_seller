import 'package:sahalat/features/veterinary_doctor/domain/entities/doctor_patient.dart';

class DoctorPatientsState {
  final List<DoctorPatient> patients;
  final List<DoctorPatient> filteredPatients;
  final bool isLoading;
  final String searchQuery;
  final String filterType; // 'الكل', 'مؤمن', 'غير مؤمن'

  const DoctorPatientsState({
    required this.patients,
    required this.filteredPatients,
    required this.isLoading,
    required this.searchQuery,
    required this.filterType,
  });

  factory DoctorPatientsState.initial() {
    return DoctorPatientsState(
      patients: [],
      filteredPatients: [],
      isLoading: false,
      searchQuery: '',
      filterType: 'الكل',
    );
  }

  DoctorPatientsState copyWith({
    List<DoctorPatient>? patients,
    List<DoctorPatient>? filteredPatients,
    bool? isLoading,
    String? searchQuery,
    String? filterType,
  }) {
    return DoctorPatientsState(
      patients: patients ?? this.patients,
      filteredPatients: filteredPatients ?? this.filteredPatients,
      isLoading: isLoading ?? this.isLoading,
      searchQuery: searchQuery ?? this.searchQuery,
      filterType: filterType ?? this.filterType,
    );
  }
}
