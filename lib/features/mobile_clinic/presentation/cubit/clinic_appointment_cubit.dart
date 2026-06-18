import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/mobile_clinic/domain/entities/mobile_clinic_appointment.dart';
import 'package:sahalat/features/mobile_clinic/presentation/cubit/clinic_appointment_state.dart';

class ClinicAppointmentCubit extends Cubit<ClinicAppointmentState> {
  ClinicAppointmentCubit() : super(ClinicAppointmentState.initial()) {
    loadAppointments();
  }

  void loadAppointments() {
    emit(state.copyWith(isLoading: true));

    final mockAppointments = [
      const MobileClinicAppointment(
        id: 'PC-2024-001',
        clientName: 'سعد المري',
        farmName: 'مزرعة الإبل الملكية',
        time: '09:00',
        durationMinutes: 180,
        distanceKm: 85.0,
        animalCount: 8,
        price: 2750.0,
        locationArea: 'الخرج',
        locationAddress: 'طريق الخرج، مزرعة النخيل',
        services: ['علاج طارئ', 'فحص سريري', 'مساعدة ولادة'],
        notes: 'ناقة حامل تعاني من صعوبة في الولادة - طلب عاجل',
        priority: 'عاجل',
        status: 'في الطريق',
      ),
      const MobileClinicAppointment(
        id: 'PC-2024-002',
        clientName: 'فهد القحطاني',
        farmName: 'مربي الإبل',
        time: '14:00',
        durationMinutes: 120,
        distanceKm: 12.0,
        animalCount: 15,
        price: 1950.0,
        locationArea: 'شمال الرياض',
        locationAddress: 'شمال الرياض، حي العارض',
        services: ['تطعيم الجدري', 'تطعيم الحمى القلاعية', 'فحص عام'],
        notes: '',
        priority: 'روتيني',
        status: 'مجدول',
      ),
      const MobileClinicAppointment(
        id: 'PC-2024-008',
        clientName: 'راشد الحربي',
        farmName: 'مزرعة النور للإبل',
        time: '16:00',
        durationMinutes: 120,
        distanceKm: 78.0,
        animalCount: 6,
        price: 1400.0,
        locationArea: 'الخرج',
        locationAddress: 'الخرج، طريق الهياثم',
        services: ['متابعة علاج', 'فحص تعافي'],
        notes: 'متابعة حالات إصابة طفيليات',
        priority: 'عادي',
        status: 'مؤكد',
      ),
      const MobileClinicAppointment(
        id: 'PC-2024-004',
        clientName: 'عبد الله السديري',
        farmName: 'مزرعة السديري النموذجية',
        time: '18:30',
        durationMinutes: 90,
        distanceKm: 45.0,
        animalCount: 12,
        price: 1800.0,
        locationArea: 'المزاحمية',
        locationAddress: 'طريق المزاحمية، قرب المخطط الجديد',
        services: ['فحص سونار للماشية', 'علاج عرج'],
        notes: 'فحص دوري لحالات الحمل بالسونار',
        priority: 'عادي',
        status: 'مجدول',
      ),
      const MobileClinicAppointment(
        id: 'PC-2024-005',
        clientName: 'خالد الدوسري',
        farmName: 'مزرعة الوادي للخيول',
        time: '08:00',
        durationMinutes: 150,
        distanceKm: 60.0,
        animalCount: 4,
        price: 3200.0,
        locationArea: 'الدرعية',
        locationAddress: 'الدرعية القديمة، وادي حنيفة',
        services: ['علاج أسنان خيل', 'تطعيمات سنوية'],
        notes: 'حصان عربي أصيل يعاني من مشكلة في المضغ',
        priority: 'عاجل',
        status: 'مكتمل',
      ),
    ];

    emit(state.copyWith(
      appointments: mockAppointments,
      isLoading: false,
      filteredAppointments: mockAppointments,
    ));
    _applyFiltersAndSearch();
  }

  void searchAppointments(String query) {
    emit(state.copyWith(searchQuery: query));
    _applyFiltersAndSearch();
  }

  void filterByStatus(String status) {
    emit(state.copyWith(selectedStatusFilter: status));
    _applyFiltersAndSearch();
  }

  void filterByPriority(String priority) {
    emit(state.copyWith(selectedPriorityFilter: priority));
    _applyFiltersAndSearch();
  }

  void addAppointment(MobileClinicAppointment appointment) {
    final updatedList = List<MobileClinicAppointment>.from(state.appointments)..add(appointment);
    emit(state.copyWith(appointments: updatedList));
    _applyFiltersAndSearch();
  }

  void updateAppointmentStatus(String id, String status) {
    final updatedList = state.appointments.map((appt) {
      if (appt.id == id) {
        return appt.copyWith(status: status);
      }
      return appt;
    }).toList();
    emit(state.copyWith(appointments: updatedList));
    _applyFiltersAndSearch();
  }

  void confirmVisit(String id) {
    updateAppointmentStatus(id, 'مؤكد');
  }

  void startRouting(String id) {
    updateAppointmentStatus(id, 'في الطريق');
  }

  void startExam(String id) {
    updateAppointmentStatus(id, 'مكتمل');
  }

  void _applyFiltersAndSearch() {
    var list = state.appointments;

    // Apply Search
    if (state.searchQuery.isNotEmpty) {
      final query = state.searchQuery.toLowerCase();
      list = list.where((appt) {
        return appt.clientName.toLowerCase().contains(query) ||
            appt.farmName.toLowerCase().contains(query) ||
            appt.id.toLowerCase().contains(query) ||
            appt.locationArea.toLowerCase().contains(query) ||
            appt.locationAddress.toLowerCase().contains(query);
      }).toList();
    }

    // Apply Status Filter
    if (state.selectedStatusFilter != 'الكل') {
      list = list.where((appt) => appt.status == state.selectedStatusFilter).toList();
    }

    // Apply Priority Filter
    if (state.selectedPriorityFilter != 'الكل') {
      list = list.where((appt) => appt.priority == state.selectedPriorityFilter).toList();
    }

    emit(state.copyWith(filteredAppointments: list));
  }
}
