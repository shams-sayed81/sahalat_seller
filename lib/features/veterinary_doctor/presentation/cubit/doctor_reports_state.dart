import 'package:sahalat/features/veterinary_doctor/domain/entities/doctor_report.dart';

class DoctorReportsState {
  final List<DoctorReport> allReports;
  final List<DoctorReport> filteredReports;
  final bool isLoading;
  final String searchQuery;
  final String? errorMessage;

  const DoctorReportsState({
    required this.allReports,
    required this.filteredReports,
    required this.isLoading,
    required this.searchQuery,
    this.errorMessage,
  });

  factory DoctorReportsState.initial() => const DoctorReportsState(
        allReports: [],
        filteredReports: [],
        isLoading: false,
        searchQuery: '',
      );

  DoctorReportsState copyWith({
    List<DoctorReport>? allReports,
    List<DoctorReport>? filteredReports,
    bool? isLoading,
    String? searchQuery,
    String? errorMessage,
  }) =>
      DoctorReportsState(
        allReports: allReports ?? this.allReports,
        filteredReports: filteredReports ?? this.filteredReports,
        isLoading: isLoading ?? this.isLoading,
        searchQuery: searchQuery ?? this.searchQuery,
        errorMessage: errorMessage,
      );
}
