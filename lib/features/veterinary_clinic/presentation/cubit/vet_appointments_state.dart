import 'package:sahalat/features/veterinary_clinic/domain/entities/vet_appointment.dart';

class VetAppointmentsState {
  final bool isLoading;
  final List<VetAppointment> allAppointments;
  final List<VetAppointment> filteredAppointments;
  final String activeStatusFilter; // 'الكل', 'مجدول', 'مؤكد', 'جاري', 'مكتمل'
  final DateTime selectedDate;
  final String? errorMessage;

  const VetAppointmentsState({
    required this.isLoading,
    required this.allAppointments,
    required this.filteredAppointments,
    required this.activeStatusFilter,
    required this.selectedDate,
    this.errorMessage,
  });

  factory VetAppointmentsState.initial() {
    return VetAppointmentsState(
      isLoading: false,
      allAppointments: const [],
      filteredAppointments: const [],
      activeStatusFilter: 'الكل',
      selectedDate: DateTime(2026, 6, 7),
    );
  }

  VetAppointmentsState copyWith({
    bool? isLoading,
    List<VetAppointment>? allAppointments,
    List<VetAppointment>? filteredAppointments,
    String? activeStatusFilter,
    DateTime? selectedDate,
    String? errorMessage,
  }) {
    return VetAppointmentsState(
      isLoading: isLoading ?? this.isLoading,
      allAppointments: allAppointments ?? this.allAppointments,
      filteredAppointments: filteredAppointments ?? this.filteredAppointments,
      activeStatusFilter: activeStatusFilter ?? this.activeStatusFilter,
      selectedDate: selectedDate ?? this.selectedDate,
      errorMessage: errorMessage,
    );
  }
}
