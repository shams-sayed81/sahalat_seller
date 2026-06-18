import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/veterinary_clinic/domain/entities/vet_appointment.dart';
import 'vet_appointments_state.dart';

class VetAppointmentsCubit extends Cubit<VetAppointmentsState> {
  VetAppointmentsCubit() : super(VetAppointmentsState.initial()) {
    loadAppointments();
  }

  void loadAppointments() {
    emit(state.copyWith(isLoading: true));

    final baseDate = DateTime(2026, 6, 7);
    final mockAppointments = [
      VetAppointment(
        id: 'APT-001',
        time: '10:00',
        durationLabel: '60 دقيقة',
        patientName: 'شموخ',
        animalType: 'إبل',
        ownerName: 'سعد بن عبدالله المري',
        ownerPhone: '+966501111111',
        appointmentType: 'طوارئ',
        date: baseDate,
        doctorName: 'د. خالد الغامدي',
        notes: 'إصابة في الخف الأمامي الأيسر - يحتاج لعناية فورية',
        isEmergency: true,
        status: 'جاري الفحص',
      ),
      VetAppointment(
        id: 'APT-002',
        time: '11:30',
        durationLabel: '45 دقيقة',
        patientName: 'غزالة',
        animalType: 'إبل',
        ownerName: 'فهد بن محمد القحطاني',
        ownerPhone: '+966502222222',
        appointmentType: 'تطعيم',
        date: baseDate,
        doctorName: 'د. سارة العتيبي',
        notes: 'تطعيم ضد الجدري والفحص السنوي',
        isEmergency: false,
        status: 'مجدول',
      ),
      VetAppointment(
        id: 'APT-003',
        time: '14:00',
        durationLabel: '45 دقيقة',
        patientName: 'عاصف',
        animalType: 'إبل',
        ownerName: 'خالد بن سعد الدوسري',
        ownerPhone: '+966503333333',
        appointmentType: 'فحص عام',
        date: baseDate,
        doctorName: 'د. خالد الغامدي',
        notes: 'فحص عام دوري للاطمئنان على الصحة العامة',
        isEmergency: false,
        status: 'مجدول',
      ),
      VetAppointment(
        id: 'APT-004',
        time: '16:30',
        durationLabel: '45 دقيقة',
        patientName: 'سهيل',
        animalType: 'إبل',
        ownerName: 'ناصر بن محمد الشمري',
        ownerPhone: '+966505555555',
        appointmentType: 'فحص عام',
        date: baseDate,
        doctorName: 'د. سارة العتيبي',
        notes: 'فحص عام ومتابعة الحالة الصحية والمفاصل',
        isEmergency: false,
        status: 'مجدول',
      ),
    ];

    emit(state.copyWith(
      isLoading: false,
      allAppointments: mockAppointments,
      filteredAppointments: _applyFilters(mockAppointments, state.activeStatusFilter, state.selectedDate),
    ));
  }

  void setStatusFilter(String filter) {
    final updatedFiltered = _applyFilters(state.allAppointments, filter, state.selectedDate);
    emit(state.copyWith(
      activeStatusFilter: filter,
      filteredAppointments: updatedFiltered,
    ));
  }

  void selectDate(DateTime date) {
    final updatedFiltered = _applyFilters(state.allAppointments, state.activeStatusFilter, date);
    emit(state.copyWith(
      selectedDate: date,
      filteredAppointments: updatedFiltered,
    ));
  }

  void confirmAppointment(String id) {
    final updated = state.allAppointments.map((apt) {
      if (apt.id == id) {
        return apt.copyWith(status: 'مؤكد');
      }
      return apt;
    }).toList();

    emit(state.copyWith(
      allAppointments: updated,
      filteredAppointments: _applyFilters(updated, state.activeStatusFilter, state.selectedDate),
    ));
  }

  void startAppointment(String id) {
    final updated = state.allAppointments.map((apt) {
      if (apt.id == id) {
        return apt.copyWith(status: 'جاري الفحص');
      }
      return apt;
    }).toList();

    emit(state.copyWith(
      allAppointments: updated,
      filteredAppointments: _applyFilters(updated, state.activeStatusFilter, state.selectedDate),
    ));
  }

  void endAppointment(String id) {
    final updated = state.allAppointments.map((apt) {
      if (apt.id == id) {
        return apt.copyWith(status: 'مكتمل');
      }
      return apt;
    }).toList();

    emit(state.copyWith(
      allAppointments: updated,
      filteredAppointments: _applyFilters(updated, state.activeStatusFilter, state.selectedDate),
    ));
  }

  void addAppointment(VetAppointment appointment) {
    final updated = List<VetAppointment>.from(state.allAppointments)..add(appointment);
    emit(state.copyWith(
      allAppointments: updated,
      filteredAppointments: _applyFilters(updated, state.activeStatusFilter, state.selectedDate),
    ));
  }

  List<VetAppointment> _applyFilters(List<VetAppointment> list, String filter, DateTime date) {
    // Filter by date
    final dateFiltered = list.where((apt) =>
        apt.date.year == date.year &&
        apt.date.month == date.month &&
        apt.date.day == date.day).toList();

    if (filter == 'الكل') {
      return dateFiltered;
    }

    // Map filter strings to database statuses
    // 'مجدول', 'مؤكد', 'جاري', 'مكتمل'
    String statusQuery = filter;
    if (filter == 'جاري') {
      statusQuery = 'جاري الفحص';
    }

    return dateFiltered.where((apt) => apt.status == statusQuery).toList();
  }
}
