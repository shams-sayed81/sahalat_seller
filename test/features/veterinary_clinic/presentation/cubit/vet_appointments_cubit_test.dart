import 'package:flutter_test/flutter_test.dart';
import 'package:sahalat/features/veterinary_clinic/domain/entities/vet_appointment.dart';
import 'package:sahalat/features/veterinary_clinic/presentation/cubit/vet_appointments_cubit.dart';

void main() {
  group('VetAppointmentsCubit Tests', () {
    late VetAppointmentsCubit cubit;

    setUp(() {
      cubit = VetAppointmentsCubit();
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state has loaded mock appointments', () {
      expect(cubit.state.isLoading, isFalse);
      expect(cubit.state.allAppointments.length, 4);
      expect(cubit.state.filteredAppointments.length, 4);
      expect(cubit.state.activeStatusFilter, 'الكل');
      expect(cubit.state.selectedDate, DateTime(2026, 6, 7));
    });

    test('confirmAppointment updates status to مؤكد', () {
      cubit.confirmAppointment('APT-002');
      final apt = cubit.state.allAppointments.firstWhere((a) => a.id == 'APT-002');
      expect(apt.status, 'مؤكد');
    });

    test('startAppointment updates status to جاري الفحص', () {
      cubit.startAppointment('APT-002');
      final apt = cubit.state.allAppointments.firstWhere((a) => a.id == 'APT-002');
      expect(apt.status, 'جاري الفحص');
    });

    test('endAppointment updates status to مكتمل', () {
      cubit.endAppointment('APT-001');
      final apt = cubit.state.allAppointments.firstWhere((a) => a.id == 'APT-001');
      expect(apt.status, 'مكتمل');
    });

    test('setStatusFilter filters correctly', () {
      // Filter by 'جاري' (which maps to status 'جاري الفحص')
      cubit.setStatusFilter('جاري');
      expect(cubit.state.activeStatusFilter, 'جاري');
      expect(cubit.state.filteredAppointments.length, 1);
      expect(cubit.state.filteredAppointments[0].id, 'APT-001');

      // Filter by 'الكل'
      cubit.setStatusFilter('الكل');
      expect(cubit.state.filteredAppointments.length, 4);
    });

    test('selectDate filters correctly', () {
      // Select another date where there are no appointments
      cubit.selectDate(DateTime(2026, 6, 8));
      expect(cubit.state.selectedDate, DateTime(2026, 6, 8));
      expect(cubit.state.filteredAppointments.length, 0);
    });

    test('addAppointment inserts new appointment', () {
      final newApt = VetAppointment(
        id: 'APT-TEST',
        time: '18:00',
        durationLabel: '45 دقيقة',
        patientName: 'شهباء',
        animalType: 'إبل',
        ownerName: 'ماجد العتيبي',
        ownerPhone: '+966506666666',
        appointmentType: 'فحص عام',
        date: DateTime(2026, 6, 7),
        doctorName: 'د. سارة العتيبي',
        notes: 'مراجعة دورية',
        isEmergency: false,
        status: 'مجدول',
      );

      cubit.addAppointment(newApt);
      expect(cubit.state.allAppointments.length, 5);
      expect(cubit.state.allAppointments.last.id, 'APT-TEST');
      expect(cubit.state.filteredAppointments.length, 5);
    });
  });
}
