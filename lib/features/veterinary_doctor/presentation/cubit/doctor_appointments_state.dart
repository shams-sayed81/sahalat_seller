import 'package:sahalat/features/veterinary_doctor/domain/entities/doctor_appointment.dart';

class DoctorAppointmentsState {
  final List<DoctorAppointment> appointments;
  final List<DoctorAppointment> filteredAppointments;
  final bool isLoading;
  final DateTime selectedDate;
  final String statusFilter; // 'الكل', 'اليوم', 'قادمة', 'مكتملة', 'ملغاة'
  final String searchQuery;

  const DoctorAppointmentsState({
    required this.appointments,
    required this.filteredAppointments,
    required this.isLoading,
    required this.selectedDate,
    required this.statusFilter,
    required this.searchQuery,
  });

  factory DoctorAppointmentsState.initial() {
    return DoctorAppointmentsState(
      appointments: [],
      filteredAppointments: [],
      isLoading: false,
      selectedDate: DateTime(2026, 6, 8), // Local system time: June 2026
      statusFilter: 'الكل',
      searchQuery: '',
    );
  }

  DoctorAppointmentsState copyWith({
    List<DoctorAppointment>? appointments,
    List<DoctorAppointment>? filteredAppointments,
    bool? isLoading,
    DateTime? selectedDate,
    String? statusFilter,
    String? searchQuery,
  }) {
    return DoctorAppointmentsState(
      appointments: appointments ?? this.appointments,
      filteredAppointments: filteredAppointments ?? this.filteredAppointments,
      isLoading: isLoading ?? this.isLoading,
      selectedDate: selectedDate ?? this.selectedDate,
      statusFilter: statusFilter ?? this.statusFilter,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}
