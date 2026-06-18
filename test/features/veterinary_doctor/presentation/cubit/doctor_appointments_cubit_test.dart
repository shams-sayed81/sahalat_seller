import 'package:flutter_test/flutter_test.dart';
import 'package:sahalat/features/veterinary_doctor/domain/entities/doctor_appointment.dart';
import 'package:sahalat/features/veterinary_doctor/presentation/cubit/doctor_appointments_cubit.dart';

void main() {
  group('DoctorAppointmentsCubit Tests', () {
    late DoctorAppointmentsCubit cubit;

    setUp(() {
      cubit = DoctorAppointmentsCubit();
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state has loaded mock appointments', () {
      expect(cubit.state.isLoading, isFalse);
      expect(cubit.state.appointments.length, 1);
      expect(cubit.state.appointments[0].patientName, 'محمد أحمد السالم');
    });

    test('addAppointment inserts a new appointment', () {
      final newApp = DoctorAppointment(
        id: 'APP-NEW',
        patientName: 'سارة خالد',
        patientPhone: '0555555555',
        date: DateTime(2026, 6, 8),
        time: '12:00 م',
        status: 'قادمة',
        caseType: 'عادية',
      );

      cubit.addAppointment(newApp);
      expect(cubit.state.appointments.length, 2);
      expect(cubit.state.appointments.last.id, 'APP-NEW');
    });

    test('selectDate filters appointments by date', () {
      final today = DateTime(2026, 6, 8);
      final tomorrow = DateTime(2026, 6, 9);
      final newApp = DoctorAppointment(
        id: 'APP-NEW',
        patientName: 'سارة خالد',
        patientPhone: '0555555555',
        date: tomorrow,
        time: '12:00 م',
        status: 'قادمة',
        caseType: 'عادية',
      );

      cubit.addAppointment(newApp);
      cubit.selectDate(today);
      expect(cubit.state.filteredAppointments.length, 1);
      expect(cubit.state.filteredAppointments[0].patientName, 'محمد أحمد السالم');

      cubit.selectDate(tomorrow);
      expect(cubit.state.filteredAppointments.length, 1);
      expect(cubit.state.filteredAppointments[0].patientName, 'سارة خالد');
    });

    test('filterByStatus filters appointments by status', () {
      final today = DateTime(2026, 6, 8);
      final newApp = DoctorAppointment(
        id: 'APP-NEW',
        patientName: 'سارة خالد',
        patientPhone: '0555555555',
        date: today,
        time: '12:00 م',
        status: 'قادمة',
        caseType: 'عادية',
      );

      cubit.addAppointment(newApp);
      expect(cubit.state.filteredAppointments.length, 2);

      cubit.filterByStatus('مكتملة');
      expect(cubit.state.filteredAppointments.length, 1);
      expect(cubit.state.filteredAppointments[0].patientName, 'محمد أحمد السالم');

      cubit.filterByStatus('قادمة');
      expect(cubit.state.filteredAppointments.length, 1);
      expect(cubit.state.filteredAppointments[0].patientName, 'سارة خالد');
    });

    test('searchAppointments searches by name or phone', () {
      cubit.searchAppointments('محمد');
      expect(cubit.state.filteredAppointments.length, 1);
      expect(cubit.state.filteredAppointments[0].patientName, 'محمد أحمد السالم');

      cubit.searchAppointments('050');
      expect(cubit.state.filteredAppointments.length, 1);
      expect(cubit.state.filteredAppointments[0].patientName, 'محمد أحمد السالم');

      cubit.searchAppointments('غير موجود');
      expect(cubit.state.filteredAppointments.isEmpty, isTrue);
    });
  });
}
