import 'package:flutter_test/flutter_test.dart';
import 'package:sahalat/features/veterinary_doctor/domain/entities/doctor_patient.dart';
import 'package:sahalat/features/veterinary_doctor/presentation/cubit/doctor_patients_cubit.dart';

void main() {
  group('DoctorPatientsCubit Tests', () {
    late DoctorPatientsCubit cubit;

    setUp(() {
      cubit = DoctorPatientsCubit();
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state has loaded mock patients', () {
      expect(cubit.state.isLoading, isFalse);
      expect(cubit.state.patients.length, 3);
      expect(cubit.state.patients[0].name, 'محمد أحمد السالم');
      expect(cubit.state.patients[2].isInsured, isFalse);
    });

    test('addPatient inserts a new patient record', () {
      const newPatient = DoctorPatient(
        id: 'F-2025-099',
        name: 'أمل العتيبي',
        age: '28 سنة',
        gender: 'أنثى',
        nationalId: '1076543210',
        phone: '0571234567',
        email: 'amal@email.com',
        city: 'الرياض',
        address: 'حي الملك فهد',
        bloodType: 'AB+',
        isInsured: true,
        allergies: [],
        chronicDiseases: [],
        emergencyContactName: 'أحمد العتيبي',
        emergencyContactRelation: 'أخ',
        emergencyContactPhone: '0571112233',
      );

      cubit.addPatient(newPatient);
      expect(cubit.state.patients.length, 4);
      expect(cubit.state.patients.last.id, 'F-2025-099');
    });

    test('searchPatients searches by name or phone or nationalId', () {
      cubit.searchPatients('سارة');
      expect(cubit.state.filteredPatients.length, 1);
      expect(cubit.state.filteredPatients[0].name, 'سارة خالد المطيري');

      cubit.searchPatients('056');
      expect(cubit.state.filteredPatients.length, 1);
      expect(cubit.state.filteredPatients[0].name, 'عبدالله سعد القحطاني');

      cubit.searchPatients('1098765432');
      expect(cubit.state.filteredPatients.length, 1);
      expect(cubit.state.filteredPatients[0].name, 'محمد أحمد السالم');
    });

    test('filterPatients filters by insurance coverage', () {
      cubit.filterPatients('مؤمن');
      expect(cubit.state.filteredPatients.length, 2);
      expect(cubit.state.filteredPatients.any((p) => p.name == 'عبدالله سعد القحطاني'), isFalse);

      cubit.filterPatients('غير مؤمن');
      expect(cubit.state.filteredPatients.length, 1);
      expect(cubit.state.filteredPatients[0].name, 'عبدالله سعد القحطاني');

      cubit.filterPatients('الكل');
      expect(cubit.state.filteredPatients.length, 3);
    });
  });
}
