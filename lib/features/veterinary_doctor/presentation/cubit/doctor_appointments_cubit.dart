import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/veterinary_doctor/domain/entities/doctor_appointment.dart';
import 'doctor_appointments_state.dart';

class DoctorAppointmentsCubit extends Cubit<DoctorAppointmentsState> {
  DoctorAppointmentsCubit() : super(DoctorAppointmentsState.initial()) {
    _loadInitialAppointments();
  }

  void _loadInitialAppointments() {
    final today = DateTime(2026, 6, 8);
    final mockList = [
      DoctorAppointment(
        id: 'APP-2026-001',
        patientName: 'محمد أحمد السالم',
        patientPhone: '0501234567',
        date: today,
        time: '10:00 ص',
        status: 'مكتملة',
        caseType: 'عادية',
      ),
    ];
    emit(state.copyWith(
      appointments: mockList,
    ));
    _applyFilters(mockList, state.selectedDate, state.statusFilter, state.searchQuery);
  }

  void addAppointment(DoctorAppointment app) {
    final updatedList = List<DoctorAppointment>.from(state.appointments)..add(app);
    emit(state.copyWith(appointments: updatedList));
    _applyFilters(updatedList, state.selectedDate, state.statusFilter, state.searchQuery);
  }

  void selectDate(DateTime date) {
    emit(state.copyWith(selectedDate: date));
    _applyFilters(state.appointments, date, state.statusFilter, state.searchQuery);
  }

  void filterByStatus(String status) {
    emit(state.copyWith(statusFilter: status));
    _applyFilters(state.appointments, state.selectedDate, status, state.searchQuery);
  }

  void searchAppointments(String query) {
    emit(state.copyWith(searchQuery: query));
    _applyFilters(state.appointments, state.selectedDate, state.statusFilter, query);
  }

  void _applyFilters(List<DoctorAppointment> all, DateTime date, String status, String query) {
    var filtered = all.where((app) {
      final sameDate = app.date.year == date.year &&
          app.date.month == date.month &&
          app.date.day == date.day;
      return sameDate;
    }).toList();

    if (status != 'الكل') {
      filtered = filtered.where((app) => app.status == status).toList();
    }

    if (query.trim().isNotEmpty) {
      final q = query.trim().toLowerCase();
      filtered = filtered.where((app) {
        return app.patientName.toLowerCase().contains(q) ||
            app.patientPhone.toLowerCase().contains(q) ||
            app.id.toLowerCase().contains(q);
      }).toList();
    }

    emit(state.copyWith(filteredAppointments: filtered));
  }
}
