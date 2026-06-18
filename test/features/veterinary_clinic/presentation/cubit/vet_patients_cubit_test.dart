import 'package:flutter_test/flutter_test.dart';
import 'package:sahalat/features/veterinary_clinic/domain/entities/vet_patient.dart';
import 'package:sahalat/features/veterinary_clinic/presentation/cubit/vet_patients_cubit.dart';

void main() {
  group('VetPatientsCubit Tests', () {
    late VetPatientsCubit cubit;

    setUp(() {
      cubit = VetPatientsCubit();
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state has loaded mock patients', () {
      expect(cubit.state.isLoading, isFalse);
      expect(cubit.state.allPatients.length, 7);
      expect(cubit.state.filteredPatients.length, 7);
      expect(cubit.state.selectedPatient, isNotNull);
      expect(cubit.state.selectedPatient!.name, 'شموخ');
      expect(cubit.state.searchQuery, '');
    });

    test('selectPatient updates selectedPatient state', () {
      cubit.selectPatient('PT-003');
      expect(cubit.state.selectedPatient, isNotNull);
      expect(cubit.state.selectedPatient!.id, 'PT-003');
      expect(cubit.state.selectedPatient!.name, 'عاصف');
    });

    test('searchPatients filters correct matches by name', () {
      cubit.searchPatients('غزالة');
      expect(cubit.state.filteredPatients.length, 1);
      expect(cubit.state.filteredPatients[0].name, 'غزالة');
      expect(cubit.state.selectedPatient!.name, 'غزالة');
    });

    test('searchPatients filters correct matches by microchip', () {
      cubit.searchPatients('RC-2020-081234');
      expect(cubit.state.filteredPatients.length, 1);
      expect(cubit.state.filteredPatients[0].id, 'PT-001');
    });

    test('registerPatient adds a new patient record', () {
      const newPatient = VetPatient(
        id: 'PT-NEW',
        name: 'شهاب',
        type: 'خيول',
        breed: 'عربي أصيل',
        gender: 'ذكر',
        age: '4 سنة',
        ownerName: 'فيصل الشمري',
        ownerPhone: '+966508888888',
        ownerEmail: 'faisal@example.com',
        ownerAddress: 'حي الجنادرية، الرياض',
        weight: 350.0,
        color: 'أشقر',
        microchipNo: 'RC-2026-999999',
        registrationDate: '2026/06/07',
        allergies: 'لا يوجد',
        chronicConditions: 'لا يوجد',
        currentMedications: 'لا يوجد',
      );

      cubit.registerPatient(newPatient);
      expect(cubit.state.allPatients.length, 8);
      expect(cubit.state.allPatients.last.id, 'PT-NEW');
      expect(cubit.state.selectedPatient!.name, 'شهاب');
    });

    test('updatePatient modifies existing patient record', () {
      final initial = cubit.state.allPatients.firstWhere((p) => p.id == 'PT-001');
      final updated = initial.copyWith(weight: 480.0, age: '6 سنة');

      cubit.updatePatient(updated);
      final p = cubit.state.allPatients.firstWhere((item) => item.id == 'PT-001');
      expect(p.weight, 480.0);
      expect(p.age, '6 سنة');
      expect(cubit.state.selectedPatient!.weight, 480.0);
    });
  });
}
