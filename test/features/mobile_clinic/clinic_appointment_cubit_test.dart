import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sahalat/features/mobile_clinic/presentation/cubit/clinic_appointment_cubit.dart';
import 'package:sahalat/features/mobile_clinic/presentation/cubit/clinic_appointment_state.dart';
import 'package:sahalat/features/mobile_clinic/domain/entities/mobile_clinic_appointment.dart';

void main() {
  group('ClinicAppointmentCubit', () {
    late ClinicAppointmentCubit cubit;

    setUp(() {
      cubit = ClinicAppointmentCubit();
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state contains default Arabic mock appointments', () {
      expect(cubit.state.appointments, isNotEmpty);
      expect(cubit.state.filteredAppointments, isNotEmpty);
      expect(cubit.state.searchQuery, '');
      expect(cubit.state.selectedStatusFilter, 'الكل');
      expect(cubit.state.selectedPriorityFilter, 'الكل');
    });

    blocTest<ClinicAppointmentCubit, ClinicAppointmentState>(
      'filterByStatus updates status filter and filters results',
      build: () => ClinicAppointmentCubit(),
      act: (c) => c.filterByStatus('في الطريق'),
      verify: (c) {
        expect(c.state.selectedStatusFilter, 'في الطريق');
        expect(c.state.filteredAppointments.every((a) => a.status == 'في الطريق'), true);
      },
    );

    blocTest<ClinicAppointmentCubit, ClinicAppointmentState>(
      'filterByPriority updates priority filter and filters results',
      build: () => ClinicAppointmentCubit(),
      act: (c) => c.filterByPriority('عاجل'),
      verify: (c) {
        expect(c.state.selectedPriorityFilter, 'عاجل');
        expect(c.state.filteredAppointments.every((a) => a.priority == 'عاجل'), true);
      },
    );

    blocTest<ClinicAppointmentCubit, ClinicAppointmentState>(
      'searchAppointments matches client or farm name',
      build: () => ClinicAppointmentCubit(),
      act: (c) => c.searchAppointments('سعد المري'),
      verify: (c) {
        expect(c.state.searchQuery, 'سعد المري');
        expect(c.state.filteredAppointments.length, 1);
        expect(c.state.filteredAppointments.first.clientName, 'سعد المري');
      },
    );

    blocTest<ClinicAppointmentCubit, ClinicAppointmentState>(
      'confirmVisit changes status to مؤكد',
      build: () => ClinicAppointmentCubit(),
      act: (c) => c.confirmVisit('PC-2024-002'),
      verify: (c) {
        final visit = c.state.appointments.firstWhere((a) => a.id == 'PC-2024-002');
        expect(visit.status, 'مؤكد');
      },
    );

    blocTest<ClinicAppointmentCubit, ClinicAppointmentState>(
      'startRouting changes status to في الطريق',
      build: () => ClinicAppointmentCubit(),
      act: (c) => c.startRouting('PC-2024-008'),
      verify: (c) {
        final visit = c.state.appointments.firstWhere((a) => a.id == 'PC-2024-008');
        expect(visit.status, 'في الطريق');
      },
    );

    blocTest<ClinicAppointmentCubit, ClinicAppointmentState>(
      'startExam changes status to مكتمل',
      build: () => ClinicAppointmentCubit(),
      act: (c) => c.startExam('PC-2024-001'),
      verify: (c) {
        final visit = c.state.appointments.firstWhere((a) => a.id == 'PC-2024-001');
        expect(visit.status, 'مكتمل');
      },
    );

    blocTest<ClinicAppointmentCubit, ClinicAppointmentState>(
      'addAppointment appends new appointment to the list',
      build: () => ClinicAppointmentCubit(),
      act: (c) => c.addAppointment(
        const MobileClinicAppointment(
          id: 'PC-TEST',
          clientName: 'اختبار العميل',
          farmName: 'مزرعة اختبار',
          time: '12:00',
          durationMinutes: 60,
          distanceKm: 30.0,
          animalCount: 5,
          price: 500.0,
          locationArea: 'الدرعية',
          locationAddress: 'العنوان',
          services: [],
          notes: '',
          priority: 'عادي',
          status: 'مجدول',
        ),
      ),
      verify: (c) {
        expect(c.state.appointments.any((a) => a.id == 'PC-TEST'), true);
      },
    );
  });
}
