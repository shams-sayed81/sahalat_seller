import 'package:sahalat/features/mobile_clinic/domain/entities/mobile_clinic_appointment.dart';

class ClinicAppointmentState {
  final List<MobileClinicAppointment> appointments;
  final List<MobileClinicAppointment> filteredAppointments;
  final String searchQuery;
  final String selectedStatusFilter; // الكل، في الطريق، مجدول، مؤكد، مكتمل
  final String selectedPriorityFilter; // الكل، عاجل، عادي، روتيني
  final bool isLoading;
  final String? errorMessage;

  const ClinicAppointmentState({
    required this.appointments,
    required this.filteredAppointments,
    required this.searchQuery,
    required this.selectedStatusFilter,
    required this.selectedPriorityFilter,
    required this.isLoading,
    this.errorMessage,
  });

  factory ClinicAppointmentState.initial() {
    return const ClinicAppointmentState(
      appointments: [],
      filteredAppointments: [],
      searchQuery: '',
      selectedStatusFilter: 'الكل',
      selectedPriorityFilter: 'الكل',
      isLoading: false,
    );
  }

  ClinicAppointmentState copyWith({
    List<MobileClinicAppointment>? appointments,
    List<MobileClinicAppointment>? filteredAppointments,
    String? searchQuery,
    String? selectedStatusFilter,
    String? selectedPriorityFilter,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ClinicAppointmentState(
      appointments: appointments ?? this.appointments,
      filteredAppointments: filteredAppointments ?? this.filteredAppointments,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedStatusFilter: selectedStatusFilter ?? this.selectedStatusFilter,
      selectedPriorityFilter: selectedPriorityFilter ?? this.selectedPriorityFilter,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
